<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta HTTP-EQUIV="Pragma" CONTENT="no-cache"/>
<meta HTTP-EQUIV="Expires" CONTENT="-1"/>
<link rel="shortcut icon" href="images/favicon.png"/>
<link rel="icon" href="images/favicon.png"/>
<title>软件中心 - PS Portal 串流码率增强</title>
<link rel="stylesheet" type="text/css" href="/index_style.css"/>
<link rel="stylesheet" type="text/css" href="/form_style.css"/>
<link rel="stylesheet" type="text/css" href="/res/softcenter.css"/>
<script type="text/javascript" src="/js/jquery.js"></script>
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/help.js"></script>
<script type="text/javascript" src="/validator.js"></script>
<script type="text/javascript" src="/general.js"></script>
<script type="text/javascript" src="/res/softcenter.js"></script>
<style>
input[type=button]:focus, button:focus { outline: none; }
.pb-wrap {
    max-width: 960px;
    margin: 0 auto;
    padding: 14px 24px 20px;
    box-sizing: border-box;
}
.pb-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 10px;
    border-bottom: 1px solid rgba(255,255,255,0.12);
    margin-bottom: 10px;
}
.pb-title {
    font-size: 16px;
    font-weight: bold;
    color: #f0f4f8;
}
.pb-ver {
    font-size: 12px;
    font-weight: normal;
    opacity: 0.72;
    margin-left: 6px;
}
.pb-desc {
    font-size: 12px;
    line-height: 1.55;
    color: #b8c7d4;
    margin-bottom: 10px;
}
.pb-status-box {
    margin: 8px 0 10px;
    padding: 9px 12px;
    border: 1px solid rgba(255,255,255,0.14);
    border-radius: 4px;
    background: rgba(0,0,0,0.2);
    line-height: 1.65;
    font-size: 12px;
}
.pb-badge {
    display: inline-block;
    padding: 1px 8px;
    border-radius: 3px;
    font-weight: bold;
    font-size: 11px;
    margin-right: 8px;
    color: #fff;
    background: #5c6b73;
}
.pb-badge-watch { background: #1f7a8c; }
.pb-badge-probe { background: #b5830a; }
.pb-badge-burst { background: #c96408; }
.pb-badge-stream { background: #2d8a4e; }
.pb-badge-err { background: #b83232; }
.pb-warn-banner {
    display: none;
    margin: 8px 0;
    padding: 7px 12px;
    border-left: 3px solid #f0ad4e;
    background: rgba(240,173,78,0.14);
    color: #ffd599;
    font-size: 12px;
    line-height: 1.5;
}
.pb-table {
    width: 100% !important;
    margin: 10px 0 0 0 !important;
    border-collapse: collapse !important;
}
.pb-table thead td {
    padding: 7px 14px !important;
    font-size: 13px !important;
    height: auto !important;
}
.pb-table th {
    width: 175px !important;
    min-width: 150px !important;
    padding: 7px 14px !important;
    font-size: 12px !important;
    line-height: 1.4 !important;
    text-align: left !important;
    font-weight: normal !important;
    white-space: nowrap;
}
.pb-table td {
    padding: 7px 14px !important;
    font-size: 12px !important;
    line-height: 1.4 !important;
}
.pb-table .pb-input {
    height: 28px !important;
    padding: 2px 8px !important;
    font-size: 12px !important;
    box-sizing: border-box !important;
    vertical-align: middle !important;
}
.pb-table .pb-input-ip { width: 148px !important; }
.pb-table .pb-input-mac { width: 205px !important; }
.pb-table .pb-input-iface { width: 96px !important; }
.pb-table select.pb-select {
    height: 28px !important;
    padding: 2px 24px 2px 8px !important;
    font-size: 12px !important;
    vertical-align: middle !important;
    max-width: 320px !important;
}
.pb-field-row {
    display: inline-flex;
    flex-wrap: wrap;
    gap: 6px;
    align-items: center;
    max-width: 100%;
}
.pb-actions {
    margin: 12px 0 10px;
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    align-items: center;
}
.pb-btn {
    display: inline-flex !important;
    align-items: center;
    justify-content: center;
    height: 30px !important;
    padding: 0 14px !important;
    font-size: 12px !important;
    line-height: 1 !important;
    border-radius: 4px !important;
    border: 1px solid rgba(255,255,255,0.22) !important;
    background: rgba(255,255,255,0.08) !important;
    color: #e6edf3 !important;
    cursor: pointer !important;
    width: auto !important;
    min-width: 0 !important;
    box-sizing: border-box !important;
}
.pb-btn:hover {
    background: rgba(255,255,255,0.16) !important;
    border-color: rgba(255,255,255,0.38) !important;
}
.pb-btn-primary {
    background: #1b6f8a !important;
    border-color: #2992b3 !important;
    color: #fff !important;
}
.pb-btn-primary:hover {
    background: #2383a1 !important;
}
#app[skin=ROG] .pb-btn-primary {
    background: #9e1b24 !important;
    border-color: #cf2a36 !important;
}
#app[skin=ROG] .pb-btn-primary:hover {
    background: #b9202b !important;
}
#app[skin=TS] .pb-btn-primary {
    background: #158f80 !important;
    border-color: #2ed9c3 !important;
}
#app[skin=TS] .pb-btn-primary:hover {
    background: #1ba897 !important;
}
#app[skin=TUF] .pb-btn-primary {
    background: #a87616 !important;
    border-color: #d0982c !important;
}
#app[skin=TUF] .pb-btn-primary:hover {
    background: #be861b !important;
}
#app[skin=ROG] .pb-status-box { border-color: rgba(207,10,44,0.35); }
#app[skin=TS] .pb-status-box { border-color: rgba(46,217,195,0.35); }
#app[skin=TUF] .pb-status-box { border-color: rgba(208,152,44,0.35); }
.pb-msg {
    margin-left: 6px;
    font-size: 12px;
    color: #ffd599;
}
.pb-log-wrap {
    margin-top: 8px;
}
#pb_log_area {
    width: 100%;
    box-sizing: border-box;
    min-height: 170px;
    height: 190px;
    background: #14191d;
    color: #c9d6df;
    border: 1px solid rgba(255,255,255,0.14);
    border-radius: 4px;
    padding: 8px 10px;
    font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
    font-size: 12px;
    line-height: 1.5;
    resize: vertical;
}
.pb-hint {
    color: #9fb3c8;
    font-size: 11px;
    margin-top: 3px;
}
.pb-footer {
    margin-top: 10px;
    font-size: 11px;
    color: #8b9bad;
    text-align: right;
}
.pb-footer a {
    color: #b8c7d4;
}
</style>
<script>
var pbPollTimer = null;
var pbBusy = false;
var pbIsRunning = false;
var pbLastDevices = [];
var pbNextReqId = Math.floor(Math.random() * 80000000) + 10000000;

function set_skin() {
    var skn = '<% nvram_get("sc_skin"); %>'.trim().toUpperCase();
    if (skn === "TX") {
        skn = "TS";
    }
    if (["ASUSWRT", "ROG", "TS", "TUF"].indexOf(skn) !== -1) {
        $("#app").attr("skin", skn);
    } else {
        $("#app").attr("skin", "ASUSWRT");
    }
}

function menu_hook(title, tab) {
    tabtitle[tabtitle.length - 1] = new Array("", "软件中心", "PS Portal 串流码率增强");
    tablink[tablink.length - 1] = new Array("", "Module_Softcenter.asp", "Module_portalbitrate.asp");
}

function reload_Soft_Center() {
    location.href = "/Module_Softcenter.asp";
}

function isValidIPv4(ip) {
    if (!ip) return false;
    var parts = ip.trim().split(".");
    if (parts.length !== 4) return false;
    for (var i = 0; i < 4; i++) {
        if (!/^\d+$/.test(parts[i])) return false;
        var n = parseInt(parts[i], 10);
        if (n < 0 || n > 255) return false;
    }
    var a = parseInt(parts[0], 10);
    var b = parseInt(parts[1], 10);
    if (a === 0 || a === 127 || a >= 224) return false;
    if (a === 169 && b === 254) return false;
    return true;
}

function isValidMac(mac) {
    if (!mac) return true;
    return /^([0-9a-fA-F]{2}[:-]){5}[0-9a-fA-F]{2}$/.test(mac.trim());
}

function callApi(method, params, fields, onSuccess, onError) {
    pbNextReqId += 1;
    if (pbNextReqId > 99999999) {
        pbNextReqId = 10000000;
    }
    var id = pbNextReqId;
    $.ajax({
        type: "POST",
        url: "/_api/",
        contentType: "application/json",
        dataType: "json",
        timeout: 15000,
        data: JSON.stringify({
            id: id,
            method: method,
            params: params || [],
            fields: fields || {}
        }),
        success: function(resp) {
            if (onSuccess) onSuccess(resp);
        },
        error: function(xhr, st, err) {
            if (onError) onError(err || st || "请求失败");
        }
    });
}

function setMsg(text, isErr) {
    var el = $("#pb_action_msg");
    el.css("color", isErr ? "#ff7b7b" : "#8be28b");
    el.text(text || "");
}

function fillFormFromDb(db) {
    if (!db) return;
    $("#portalbitrate_enable").prop("checked", db.portalbitrate_enable === "1");
    $("#portalbitrate_ps5_ip").val(db.portalbitrate_ps5_ip || "");
    $("#portalbitrate_ps5_mac").val(db.portalbitrate_ps5_mac || "");
    $("#portalbitrate_portal_ip").val(db.portalbitrate_portal_ip || "");
    $("#portalbitrate_portal_mac").val(db.portalbitrate_portal_mac || "");
    $("#portalbitrate_bitrate").val(db.portalbitrate_bitrate || "100M");
    $("#portalbitrate_iface").val(db.portalbitrate_iface || "br0");
    $("#portalbitrate_debug").prop("checked", db.portalbitrate_debug === "1");
}

function loadConfig(cb) {
    $.ajax({
        type: "GET",
        url: "/_api/portalbitrate",
        dataType: "json",
        cache: false,
        success: function(resp) {
            var db = (resp && resp.result && resp.result[0]) ? resp.result[0] : {};
            fillFormFromDb(db);
            if (cb) cb();
        },
        error: function() {
            if (cb) cb();
        }
    });
}

function renderStatus(data) {
    if (!data) return;
    if (data.version) {
        $("#pb_version").text("v" + data.version);
    }

    var eng = data.engine || {};
    var running = !!data.running;
    pbIsRunning = running;
    var state = running ? (eng.state || "watching") : (eng.state === "error" || eng.state === "out_of_lan" ? eng.state : "stopped");

    var badgeMap = {
        "stopped": { text: "未运行", cls: "" },
        "starting": { text: "启动中", cls: "pb-badge-probe" },
        "watching": { text: "自动待命中", cls: "pb-badge-watch" },
        "listening": { text: "手动监听中", cls: "pb-badge-watch" },
        "preflight": { text: "探测设备中", cls: "pb-badge-probe" },
        "bursting": { text: "高码率协商中", cls: "pb-badge-burst" },
        "streaming": { text: "高码率串流中", cls: "pb-badge-stream" },
        "out_of_lan": { text: "路由不在同一二层", cls: "pb-badge-err" },
        "error": { text: "运行异常", cls: "pb-badge-err" }
    };
    var b = badgeMap[state] || { text: state, cls: "" };
    $("#pb_state_badge").attr("class", "pb-badge " + b.cls).text(b.text);

    var detail = eng.detail || (running ? "等待 PS Portal 连接 PS5" : "点击下方“保存并应用”启动引擎");
    $("#pb_state_detail").text(detail);

    var metaParts = [];
    if (running && data.alive_pid > 0) metaParts.push("PID " + data.alive_pid);
    if (eng.iface) metaParts.push("接口 " + eng.iface);
    if (eng.bitrate) metaParts.push(eng.bitrate + " Mbps");
    if (eng.guard && eng.guard !== "none") metaParts.push("护栏: " + eng.guard);
    $("#pb_meta_line").text(metaParts.length ? metaParts.join(" · ") : "尚未启动");

    var ps5MacTxt = eng.ps5_mac || (data.config && data.config.ps5_mac) || "待探测";
    var portalMacTxt = eng.portal_mac || (data.config && data.config.portal_mac) || "待探测";
    $("#pb_mac_line").text("PS5 MAC: " + ps5MacTxt + "  |  Portal MAC: " + portalMacTxt);

    if (data.bridge_nf_iptables === 1) {
        $("#pb_bridge_warn").show();
    } else {
        $("#pb_bridge_warn").hide();
    }
    if (data.ap_isolate === 1) {
        $("#pb_apiso_warn").show();
    } else {
        $("#pb_apiso_warn").hide();
    }

    var area = document.getElementById("pb_log_area");
    if (area && typeof data.log === "string") {
        var atBottom = (area.scrollHeight - area.scrollTop - area.clientHeight) < 32;
        var nextText = data.log || "暂无运行日志";
        if (area.value !== nextText) {
            area.value = nextText;
            if (atBottom) {
                area.scrollTop = area.scrollHeight;
            }
        }
    }
}

function schedulePoll() {
    if (pbPollTimer) {
        clearTimeout(pbPollTimer);
        pbPollTimer = null;
    }
    var delay = pbIsRunning ? 2500 : 6000;
    pbPollTimer = setTimeout(function() {
        if (!document.hidden && !pbBusy) {
            refreshStatus();
        } else {
            schedulePoll();
        }
    }, delay);
}

function refreshStatus() {
    if (pbPollTimer) {
        clearTimeout(pbPollTimer);
        pbPollTimer = null;
    }
    callApi("portalbitrate_status.sh", ["status"], {}, function(resp) {
        if (!resp || resp.result !== "ok") {
            schedulePoll();
            return;
        }
        $.ajax({
            type: "GET",
            url: "/_temp/portalbitrate_status.json?_t=" + Date.now(),
            dataType: "json",
            cache: false,
            success: function(data) {
                renderStatus(data);
            },
            complete: function() {
                schedulePoll();
            }
        });
    }, function() {
        schedulePoll();
    });
}

function populateDevices(data) {
    if (!data) return;
    var ifaces = data.interfaces || [];
    var curIface = $("#portalbitrate_iface").val() || "br0";
    var ifSel = $("#portalbitrate_iface_select").empty();
    var hasCur = false;
    for (var i = 0; i < ifaces.length; i++) {
        var it = ifaces[i];
        if (it.name === curIface) hasCur = true;
        ifSel.append($("<option></option>").val(it.name).text(it.name + " (" + it.cidr + ")"));
    }
    if (!hasCur && curIface) {
        ifSel.append($("<option></option>").val(curIface).text(curIface));
    }
    ifSel.val(curIface);

    var devs = data.devices || [];
    devs.sort(function(a, b) {
        var oa = (a.online === false) ? 1 : 0;
        var ob = (b.online === false) ? 1 : 0;
        if (oa !== ob) return oa - ob;
        var rank = { "portal": 0, "sie": 1, "sony": 2, "": 3 };
        var ra = rank[a.hint || ""] !== undefined ? rank[a.hint || ""] : 3;
        var rb = rank[b.hint || ""] !== undefined ? rank[b.hint || ""] : 3;
        if (ra !== rb) return ra - rb;
        return (a.ip || "").localeCompare(b.ip || "");
    });
    pbLastDevices = devs;

    var ps5Sel = $("#ps5_device_select").empty().append('<option value="">-- 从在线设备选择 --</option>');
    var portSel = $("#portal_device_select").empty().append('<option value="">-- 从在线设备选择 --</option>');

    for (var j = 0; j < devs.length; j++) {
        var d = devs[j];
        var tag = "";
        if (d.hint === "portal") tag = "[PS Portal] ";
        else if (d.hint === "sie") tag = "[PlayStation] ";
        else if (d.hint === "sony") tag = "[Sony] ";
        if (d.online === false) tag += "[休眠/租约] ";
        var namePart = d.name ? (" " + d.name) : "";
        var label = tag + d.ip + namePart + " (" + d.mac + ")";
        ps5Sel.append($("<option></option>").val(d.ip).text(label));
        portSel.append($("<option></option>").val(d.ip).text(label));
    }
}

function refreshDevices(showTip) {
    callApi("portalbitrate_status.sh", ["devices"], {}, function(resp) {
        if (!resp || resp.result !== "ok") return;
        $.ajax({
            type: "GET",
            url: "/_temp/portalbitrate_devices.json?_t=" + Date.now(),
            dataType: "json",
            cache: false,
            success: function(data) {
                populateDevices(data);
                if (showTip) setMsg("已刷新局域网设备列表（共 " + (data.devices ? data.devices.length : 0) + " 台）", false);
            },
            error: function() {
                if (showTip) setMsg("读取设备列表失败", true);
            }
        });
    }, function(err) {
        if (showTip) setMsg("刷新设备失败: " + err, true);
    });
}

function onSelectDevice(role) {
    var selId = (role === "ps5") ? "#ps5_device_select" : "#portal_device_select";
    var ipId = (role === "ps5") ? "#portalbitrate_ps5_ip" : "#portalbitrate_portal_ip";
    var macId = (role === "ps5") ? "#portalbitrate_ps5_mac" : "#portalbitrate_portal_mac";
    var ip = $(selId).val();
    if (!ip) return;
    $(ipId).val(ip);
    for (var i = 0; i < pbLastDevices.length; i++) {
        if (pbLastDevices[i].ip === ip) {
            $(macId).val(pbLastDevices[i].mac || "");
            break;
        }
    }
}

function applyConfig() {
    if (pbBusy) return;
    var enable = $("#portalbitrate_enable").is(":checked") ? "1" : "0";
    var ps5Ip = $("#portalbitrate_ps5_ip").val().trim();
    var ps5Mac = $("#portalbitrate_ps5_mac").val().trim().replace(/-/g, ":").toLowerCase();
    var portalIp = $("#portalbitrate_portal_ip").val().trim();
    var portalMac = $("#portalbitrate_portal_mac").val().trim().replace(/-/g, ":").toLowerCase();
    var bitrate = $("#portalbitrate_bitrate").val();
    var iface = $("#portalbitrate_iface").val().trim() || "br0";
    var debug = $("#portalbitrate_debug").is(":checked") ? "1" : "0";

    if (!/^[a-zA-Z0-9._-]{1,15}$/.test(iface)) {
        setMsg("网桥/接口名称格式无效", true);
        return;
    }
    if (enable === "1") {
        if (!isValidIPv4(ps5Ip) || !isValidIPv4(portalIp)) {
            setMsg("请填写有效的 PS5 与 PS Portal 单播 IPv4 地址", true);
            return;
        }
        if (ps5Ip === portalIp) {
            setMsg("PS5 与 PS Portal 的 IP 地址不能相同", true);
            return;
        }
    }
    if (!isValidMac(ps5Mac) || !isValidMac(portalMac)) {
        setMsg("MAC 地址格式无效（示例: aa:bb:cc:dd:ee:ff）", true);
        return;
    }

    pbBusy = true;
    setMsg("正在保存并应用配置...", false);
    var fields = {
        "portalbitrate_enable": enable,
        "portalbitrate_ps5_ip": ps5Ip,
        "portalbitrate_ps5_mac": ps5Mac,
        "portalbitrate_portal_ip": portalIp,
        "portalbitrate_portal_mac": portalMac,
        "portalbitrate_bitrate": bitrate,
        "portalbitrate_iface": iface,
        "portalbitrate_debug": debug
    };
    callApi("portalbitrate_config.sh", ["apply"], fields, function(resp) {
        pbBusy = false;
        var r = resp ? resp.result : "";
        if (r === "ok") {
            setMsg(enable === "1" ? "配置已保存，引擎正在自动待命" : "配置已保存，引擎已停止", false);
        } else if (r === "invalid_ip" || r === "same_ip") {
            setMsg("IP 参数校验失败，请检查地址配置", true);
        } else if (r === "invalid_iface") {
            setMsg("指定的网桥/接口不存在: " + iface, true);
        } else {
            setMsg("启动失败 (" + (r || "未知错误") + ")，请查看下方日志", true);
        }
        refreshStatus();
    }, function(err) {
        pbBusy = false;
        setMsg("请求超时或失败: " + err, true);
    });
}

function restoreDirect() {
    if (pbBusy) return;
    pbBusy = true;
    setMsg("正在停止引擎并发送 ARP 恢复帧...", false);
    callApi("portalbitrate_config.sh", ["restore"], {}, function(resp) {
        pbBusy = false;
        $("#portalbitrate_enable").prop("checked", false);
        setMsg("已恢复网络直连", false);
        refreshStatus();
    }, function(err) {
        pbBusy = false;
        setMsg("恢复直连请求失败: " + err, true);
    });
}

function clearLog() {
    callApi("portalbitrate_config.sh", ["clear_log"], {}, function() {
        setMsg("日志已清空", false);
        refreshStatus();
    });
}

function pad2(n) {
    return n < 10 ? "0" + n : "" + n;
}

function exportDiag() {
    if (pbBusy) return;
    pbBusy = true;
    setMsg("正在采集 ASUSWRT 环境与运行日志...", false);
    callApi("portalbitrate_config.sh", ["diag_export"], {}, function(resp) {
        if (!resp || resp.result !== "ok") {
            pbBusy = false;
            setMsg("导出调试报告失败: " + ((resp && resp.result) || "未知错误"), true);
            return;
        }
        var diagUrl = "/_temp/portalbitrate_diag.txt?_t=" + Date.now();
        $.ajax({
            type: "GET",
            url: diagUrl,
            dataType: "text",
            cache: false,
            success: function(text) {
                pbBusy = false;
                var d = new Date();
                var fname = "portalbitrate-diag-" +
                    d.getFullYear() + pad2(d.getMonth() + 1) + pad2(d.getDate()) + "-" +
                    pad2(d.getHours()) + pad2(d.getMinutes()) + pad2(d.getSeconds()) + ".txt";
                if (typeof Blob !== "undefined" && window.URL && window.URL.createObjectURL) {
                    var blob = new Blob([text || ""], { type: "text/plain;charset=utf-8" });
                    var url = window.URL.createObjectURL(blob);
                    var a = document.createElement("a");
                    a.style.display = "none";
                    a.href = url;
                    a.download = fname;
                    document.body.appendChild(a);
                    a.click();
                    setTimeout(function() {
                        document.body.removeChild(a);
                        window.URL.revokeObjectURL(url);
                    }, 1000);
                } else {
                    window.open(diagUrl, "_blank");
                }
                setMsg("调试报告已导出: " + fname, false);
            },
            error: function(xhr, st, err) {
                pbBusy = false;
                setMsg("读取调试报告失败: " + (err || st || "未知错误"), true);
            }
        });
    }, function(err) {
        pbBusy = false;
        setMsg("生成调试报告请求失败: " + err, true);
    });
}

function init() {
    show_menu(menu_hook);
    set_skin();
    $("#portalbitrate_iface_select").on("change", function() {
        var v = $(this).val();
        if (v) $("#portalbitrate_iface").val(v);
    });
    $("#ps5_device_select").on("change", function() { onSelectDevice("ps5"); });
    $("#portal_device_select").on("change", function() { onSelectDevice("portal"); });

    loadConfig(function() {
        refreshDevices(false);
        refreshStatus();
    });

    if (document.addEventListener) {
        document.addEventListener("visibilitychange", function() {
            if (!document.hidden && !pbBusy) {
                refreshStatus();
            }
        });
    }
}
</script>
</head>
<body id="app" skin="ASUSWRT" onload="init();">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<table class="content" align="center" cellpadding="0" cellspacing="0">
<tr>
    <td width="17">&nbsp;</td>
    <td valign="top" width="202">
        <div id="mainMenu"></div>
        <div id="subMenu"></div>
    </td>
    <td valign="top">
        <div id="tabMenu" class="submenuBlock"></div>
        <table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
        <tr>
            <td align="left" valign="top">
                <table width="760px" border="0" cellpadding="5" cellspacing="0" bordercolor="#6b8fa3" class="FormTitle" id="FormTitle">
                <tr>
                    <td bgcolor="#4D595D" colspan="3" valign="top">
                        <div class="pb-wrap">
                            <div class="pb-header">
                                <div class="pb-title">PS Portal 串流码率增强 <span id="pb_version" class="pb-ver"></span></div>
                                <button type="button" class="pb-btn" onclick="reload_Soft_Center();">返回软件中心</button>
                            </div>
                            <div class="pb-desc">
                                <div>· 在路由器主网桥本地接管 PS Portal 与 PS5 握手报文，解除局域网串流约 15 Mbps 码率上限（支持 65 / 100 / 200 Mbps）。</div>
                                <div>· 默认直连模式仅在握手瞬间介入，串流全程走交换机与 Wi-Fi 硬件直达，不占用路由器 CPU。</div>
                            </div>

                            <div class="pb-status-box">
                                <div>
                                    <span id="pb_state_badge" class="pb-badge">读取中</span>
                                    <span id="pb_state_detail">正在读取引擎状态...</span>
                                </div>
                                <div id="pb_meta_line" style="color:#b8c7d4;margin-top:3px;"></div>
                                <div id="pb_mac_line" style="color:#9fb3c8;margin-top:2px;"></div>
                            </div>

                            <div id="pb_bridge_warn" class="pb-warn-banner">
                                检测到内核开启了 <code>bridge-nf-call-iptables=1</code>，网桥二层帧会经过 iptables 过滤链，可能影响握手拦截或直连转发，请留意下方运行日志。
                            </div>
                            <div id="pb_apiso_warn" class="pb-warn-banner">
                                检测到路由器无线开启了 AP 隔离（<code>ap_isolate=1</code>），局域网无线设备之间二层互访将被阻断，可能导致 PS Portal 无法发现或连接 PS5，建议在“无线网络 → 专业设置”中关闭对应频段的 AP 隔离。
                            </div>

                            <table border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable pb-table">
                                <thead>
                                    <tr><td colspan="2">基础配置</td></tr>
                                </thead>
                                <tr>
                                    <th>启用增强服务</th>
                                    <td>
                                        <label style="cursor:pointer;">
                                            <input type="checkbox" id="portalbitrate_enable" style="vertical-align:middle;" />
                                            <span style="vertical-align:middle;margin-left:4px;">开机自启并保持自动待命监听</span>
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>PS5 IP 地址</th>
                                    <td>
                                        <div class="pb-field-row">
                                            <input type="text" id="portalbitrate_ps5_ip" class="input_ss_table pb-input pb-input-ip" maxlength="15" placeholder="例如 192.168.50.100" />
                                            <select id="ps5_device_select" class="input_option pb-select"></select>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th>PS5 MAC 地址（可选）</th>
                                    <td>
                                        <input type="text" id="portalbitrate_ps5_mac" class="input_ss_table pb-input pb-input-mac" maxlength="17" placeholder="留空自动 ARP 解析" />
                                        <div class="pb-hint">填写后固定绑定该 MAC；若 PS5 换网口或更换设备请清空或更新。</div>
                                    </td>
                                </tr>
                                <tr>
                                    <th>PS Portal IP 地址</th>
                                    <td>
                                        <div class="pb-field-row">
                                            <input type="text" id="portalbitrate_portal_ip" class="input_ss_table pb-input pb-input-ip" maxlength="15" placeholder="例如 192.168.50.101" />
                                            <select id="portal_device_select" class="input_option pb-select"></select>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th>PS Portal MAC 地址（可选）</th>
                                    <td>
                                        <input type="text" id="portalbitrate_portal_mac" class="input_ss_table pb-input pb-input-mac" maxlength="17" placeholder="留空则唤醒连接时自动补全" />
                                    </td>
                                </tr>
                                <tr>
                                    <th>目标串流码率</th>
                                    <td>
                                        <select id="portalbitrate_bitrate" class="input_option pb-select">
                                            <option value="65M">65 Mbps（稳定优先）</option>
                                            <option value="100M">100 Mbps（推荐均衡）</option>
                                            <option value="200M">200 Mbps（最高画质）</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>监听网桥 / 接口</th>
                                    <td>
                                        <div class="pb-field-row">
                                            <select id="portalbitrate_iface_select" class="input_option pb-select" style="min-width:140px;"></select>
                                            <input type="text" id="portalbitrate_iface" class="input_ss_table pb-input pb-input-iface" maxlength="15" value="br0" />
                                        </div>
                                        <div class="pb-hint">华硕主局域网默认网桥为 <code>br0</code>；若设备接在访客网络请切换至对应网桥且关闭 AP 隔离。</div>
                                    </td>
                                </tr>
                                <tr>
                                    <th>调试日志</th>
                                    <td>
                                        <label style="cursor:pointer;">
                                            <input type="checkbox" id="portalbitrate_debug" style="vertical-align:middle;" />
                                            <span style="vertical-align:middle;margin-left:4px;">输出详细抓包与 ASUSWRT 环境诊断日志（排错时开启，可点击下方“导出调试报告”）</span>
                                        </label>
                                    </td>
                                </tr>
                            </table>

                            <div class="pb-actions">
                                <button type="button" class="pb-btn pb-btn-primary" onclick="applyConfig();">保存并应用</button>
                                <button type="button" class="pb-btn" onclick="refreshDevices(true);">刷新局域网设备</button>
                                <button type="button" class="pb-btn" onclick="restoreDirect();">恢复网络直连</button>
                                <button type="button" class="pb-btn" onclick="clearLog();">清空日志</button>
                                <button type="button" class="pb-btn" onclick="exportDiag();">导出调试报告</button>
                                <span id="pb_action_msg" class="pb-msg"></span>
                            </div>

                            <div class="pb-log-wrap">
                                <textarea id="pb_log_area" readonly="readonly" wrap="off" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false">暂无运行日志</textarea>
                            </div>

                            <div class="pb-footer">
                                项目仓库: <a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO" target="_blank">Rabbit-Spec/Portal-High-Bitrate-ASUSGO</a>
                            </div>
                        </div>
                    </td>
                </tr>
                </table>
            </td>
            <td width="10" align="center" valign="top"></td>
        </tr>
        </table>
    </td>
</tr>
</table>
<div id="footer"></div>
</body>
</html>
