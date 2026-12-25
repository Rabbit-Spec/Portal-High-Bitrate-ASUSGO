#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(CDPATH='' cd "$(dirname "$0")/.." && pwd)"
REMOTE_HOST="${BUILD_HOST:-}"
REMOTE_DIR="/tmp/portalbitrate-build"

ARM64_MUSL_GCC="${ARM64_MUSL_GCC:-/opt/musl-cross/aarch64-linux-musl-cross/bin/aarch64-linux-musl-gcc}"
ARM32_MUSL_GCC="${ARM32_MUSL_GCC:-/opt/musl-cross/arm-linux-musleabi-cross/bin/arm-linux-musleabi-gcc}"

mkdir -p "${ROOT_DIR}/portalbitrate/bin"

if [ -n "${REMOTE_HOST}" ]; then
    echo "[1/3] Syncing src/ to ${REMOTE_HOST}:${REMOTE_DIR}/src ..."
    ssh -o BatchMode=yes "${REMOTE_HOST}" "mkdir -p '${REMOTE_DIR}/src' '${REMOTE_DIR}/out'"
    COPYFILE_DISABLE=1 tar -C "${ROOT_DIR}" --exclude='.DS_Store' --exclude='._*' -cf - src | \
        ssh -o BatchMode=yes "${REMOTE_HOST}" "tar -xf - -C '${REMOTE_DIR}'"

    echo "[2/3] Cross-compiling musl static binaries on ${REMOTE_HOST} ..."
    ssh -o BatchMode=yes "${REMOTE_HOST}" "set -euo pipefail
cd '${REMOTE_DIR}'
'${ARM64_MUSL_GCC}' -static -Os -s -std=gnu11 -Wall -Wextra -DPORTAL_ROLE_GATEWAY -DPORTAL_ENABLE_NFQUEUE src/portal_engine.c -o out/portal_engine_arm64
'${ARM32_MUSL_GCC}' -static -march=armv7-a -mfloat-abi=soft -Os -s -std=gnu11 -Wall -Wextra -DPORTAL_ROLE_GATEWAY -DPORTAL_ENABLE_NFQUEUE src/portal_engine.c -o out/portal_engine_arm
chmod 0755 out/portal_engine_arm64 out/portal_engine_arm
if command -v file >/dev/null 2>&1; then file out/portal_engine_arm64 out/portal_engine_arm; fi
ls -lh out/portal_engine_arm64 out/portal_engine_arm
"
    scp -o BatchMode=yes -q \
        "${REMOTE_HOST}:${REMOTE_DIR}/out/portal_engine_arm64" \
        "${REMOTE_HOST}:${REMOTE_DIR}/out/portal_engine_arm" \
        "${ROOT_DIR}/portalbitrate/bin/"
else
    command -v aarch64-linux-musl-gcc >/dev/null 2>&1 && ARM64_MUSL_GCC="$(command -v aarch64-linux-musl-gcc)"
    command -v arm-linux-musleabi-gcc >/dev/null 2>&1 && ARM32_MUSL_GCC="$(command -v arm-linux-musleabi-gcc)"
    [ -x "${ARM64_MUSL_GCC}" ] || { echo "Missing ${ARM64_MUSL_GCC} (set ARM64_MUSL_GCC or BUILD_HOST)"; exit 1; }
    [ -x "${ARM32_MUSL_GCC}" ] || { echo "Missing ${ARM32_MUSL_GCC} (set ARM32_MUSL_GCC or BUILD_HOST)"; exit 1; }

    echo "[1/3] Cross-compiling musl static binaries locally ..."
    "${ARM64_MUSL_GCC}" -static -Os -s -std=gnu11 -Wall -Wextra -DPORTAL_ROLE_GATEWAY -DPORTAL_ENABLE_NFQUEUE "${ROOT_DIR}/src/portal_engine.c" -o "${ROOT_DIR}/portalbitrate/bin/portal_engine_arm64"
    "${ARM32_MUSL_GCC}" -static -march=armv7-a -mfloat-abi=soft -Os -s -std=gnu11 -Wall -Wextra -DPORTAL_ROLE_GATEWAY -DPORTAL_ENABLE_NFQUEUE "${ROOT_DIR}/src/portal_engine.c" -o "${ROOT_DIR}/portalbitrate/bin/portal_engine_arm"
fi

echo "[3/3] Checking permissions, shell syntax, and packaging with build.py ..."
chmod 0755 \
    "${ROOT_DIR}/portalbitrate/bin/portal_engine_arm64" \
    "${ROOT_DIR}/portalbitrate/bin/portal_engine_arm" \
    "${ROOT_DIR}/portalbitrate/install.sh" \
    "${ROOT_DIR}/portalbitrate/uninstall.sh" \
    "${ROOT_DIR}/portalbitrate/init.d/"*.sh \
    "${ROOT_DIR}/portalbitrate/scripts/"*.sh

for f in "${ROOT_DIR}"/portalbitrate/install.sh "${ROOT_DIR}"/portalbitrate/uninstall.sh "${ROOT_DIR}"/portalbitrate/init.d/*.sh "${ROOT_DIR}"/portalbitrate/scripts/*.sh; do
    sh -n "$f"
done

if grep -Eq 'detect_package|ks_tar_install' "${ROOT_DIR}/portalbitrate/install.sh"; then
    echo "ERROR: forbidden string found in install.sh"
    exit 1
fi

cd "${ROOT_DIR}"
python3 build.py
pkg_ver="$(tr -d ' \r\n' < "${ROOT_DIR}/portalbitrate/version")"
if [ -n "${pkg_ver}" ]; then
    cp -f "${ROOT_DIR}/portalbitrate.tar.gz" "${ROOT_DIR}/portalbitrate_${pkg_ver}.tar.gz"
    echo "Versioned package: portalbitrate_${pkg_ver}.tar.gz"
fi
