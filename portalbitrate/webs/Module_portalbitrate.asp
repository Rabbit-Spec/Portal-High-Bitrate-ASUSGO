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
body.pb-embedded {
    margin: 0 !important;
    padding: 0 !important;
    overflow-x: hidden;
}
body.pb-embedded #TopBanner,
body.pb-embedded #footer {
    display: none !important;
    height: 0 !important;
    margin: 0 !important;
    padding: 0 !important;
}
body.pb-embedded table.content {
    width: 100% !important;
    margin: 0 auto !important;
    padding: 0 !important;
}
body.pb-embedded table.content > tbody > tr > td[width="17"],
body.pb-embedded table.content > tbody > tr > td[width="202"],
body.pb-embedded table.content table[width="98%"] > tbody > tr > td[width="10"] {
    display: none !important;
}
body.pb-embedded table.content table[width="98%"] {
    width: 100% !important;
    float: none !important;
    margin: 0 auto !important;
}
body.pb-embedded #FormTitle {
    width: 100% !important;
    height: auto !important;
    min-height: 0 !important;
    margin: 0 auto !important;
}
body.pb-embedded #FormTitle > tbody > tr > td {
    padding: 0 !important;
}
.pb-wrap {
    max-width: 960px;
    margin: 0 auto;
    padding: 12px 16px 18px;
    box-sizing: border-box;
}
.pb-wrap.pb-embedded { padding: 12px 16px 12px; }
.pb-wrap.pb-embedded .pb-header { padding-bottom: 6px; margin-bottom: 6px; }
.pb-wrap.pb-embedded .pb-header .pb-btn { display: none; }
.pb-wrap.pb-embedded .pb-desc { margin-bottom: 6px; }
.pb-wrap.pb-embedded .pb-status-box { margin: 4px 0 8px; }
.pb-wrap.pb-embedded .pb-footer { margin-top: 6px; }
body.pb-embedded #pb_log_area { min-height: 96px; }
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
.pb-meta-line {
    color: #b8c7d4;
    margin-top: 3px;
}
.pb-mac-line {
    color: #9fb3c8;
    margin-top: 2px;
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
    margin-left: 0 !important;
    padding: 2px 8px !important;
    font-size: 12px !important;
    box-sizing: border-box !important;
    vertical-align: middle !important;
}
.pb-table .pb-input::placeholder {
    color: rgba(255,255,255,0.55);
}
.pb-wrap.pb-light .pb-table .pb-input::placeholder {
    color: rgba(15,23,42,0.48);
}
.pb-table td .pb-check-label {
    color: inherit !important;
    background-color: transparent !important;
    vertical-align: middle;
    margin-left: 4px;
}
.pb-table .pb-input-ip { width: 168px !important; }
.pb-table select.pb-select {
    height: 28px !important;
    padding: 2px 24px 2px 8px !important;
    font-size: 12px !important;
    vertical-align: middle !important;
    max-width: 300px !important;
}
.pb-table #portalbitrate_iface_select {
    flex: 0 0 auto;
    width: auto !important;
    min-width: 168px !important;
}
.pb-table #portalbitrate_bitrate {
    width: auto !important;
    min-width: 168px !important;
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
    display: inline-flex;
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
.pb-hidden {
    display: none !important;
}
.pb-btn:hover {
    background: rgba(255,255,255,0.16) !important;
    border-color: rgba(255,255,255,0.38) !important;
}
.pb-btn:disabled {
    opacity: 0.42 !important;
    cursor: not-allowed !important;
    pointer-events: none !important;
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
#app[skin=TS] .pb-btn-primary,
#app[skin=TX] .pb-btn-primary {
    background: #158f80 !important;
    border-color: #2ed9c3 !important;
}
#app[skin=TS] .pb-btn-primary:hover,
#app[skin=TX] .pb-btn-primary:hover {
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
#app[skin=TS] .pb-status-box,
#app[skin=TX] .pb-status-box { border-color: rgba(46,217,195,0.35); }
#app[skin=TUF] .pb-status-box { border-color: rgba(208,152,44,0.35); }
#app[skin=ROG] #pb_log_area { border-color: rgba(207,10,44,0.42); }
#app[skin=TS] #pb_log_area,
#app[skin=TX] #pb_log_area { border-color: rgba(46,217,195,0.38); }
#app[skin=TUF] #pb_log_area { border-color: rgba(208,152,44,0.38); }
.pb-wrap.pb-light .pb-header { border-bottom-color: rgba(15,23,42,0.14); }
.pb-wrap.pb-light .pb-title { color: #0f172a; }
.pb-wrap.pb-light .pb-desc { color: #334155; }
.pb-wrap.pb-light .pb-status-box {
    background: rgba(15,23,42,0.04);
    border-color: rgba(15,23,42,0.16);
    color: #1e293b;
}
.pb-wrap.pb-light .pb-meta-line { color: #334155; }
.pb-wrap.pb-light .pb-mac-line { color: #475569; }
.pb-wrap.pb-light .pb-warn-banner {
    background: rgba(217,119,6,0.12);
    border-left-color: #d97706;
    color: #7c2d12;
}
.pb-wrap.pb-light .pb-btn {
    background: rgba(15,23,42,0.06) !important;
    border-color: rgba(15,23,42,0.22) !important;
    color: #0f172a !important;
}
.pb-wrap.pb-light .pb-btn:hover {
    background: rgba(15,23,42,0.12) !important;
    border-color: rgba(15,23,42,0.36) !important;
}
.pb-wrap.pb-light .pb-btn-primary,
.pb-wrap.pb-light .pb-btn-primary:hover {
    color: #fff !important;
}
.pb-wrap.pb-light .pb-msg { color: #b45309; }
.pb-wrap.pb-light .pb-hint { color: #475569; }
.pb-wrap.pb-light .pb-verified-tag { color: #475569; }
.pb-wrap.pb-light .pb-verified-change { color: #0f766e; }
.pb-wrap.pb-light .pb-verified-cancel { color: #0f766e; }
.pb-wrap.pb-light .pb-footer { color: #64748b; }
.pb-wrap.pb-light .pb-footer a { color: #0f766e; }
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
    min-height: 110px;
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
.pb-verified-tag {
    color: #9fb3c8;
    font-size: 12px;
    opacity: .85;
    align-self: center;
    margin-left: 8px;
}
.pb-verified-change {
    color: inherit;
    text-decoration: underline;
    cursor: pointer;
}
.pb-verified-cancel {
    color: #9fb3c8;
    font-size: 12px;
    opacity: .85;
    text-decoration: underline;
    cursor: pointer;
    margin-left: 4px;
    align-self: center;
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
var pbBurstDeadlineMs = 0;
var pbBurstTimer = null;
var pbBusy = false;
var pbIsRunning = false;
var pbIsLight = false;
var pbLang = "zh";
var pbSavedConfig = null;
var pbSavedMac = { ps5: "", portal: "" };
var pbHintMac = { ps5: null, portal: null };
var pbVerified = { ps5: null, portal: null };
var pbPickerOpen = { ps5: false, portal: false };
var pbLastDevices = [];
var pbLastDevicesData = null;
var pbLastStatusData = null;
var pbLastWarnSig = "";
var pbTopResizeWin = null;
var pbNextReqId = Math.floor(Math.random() * 80000000) + 10000000;

var PB_I18N = {
    zh: {
        page_title: "软件中心 - PS Portal 串流码率增强",
        menu_sc: "软件中心",
        title: "PS Portal 串流码率增强",
        btn_back_sc: "返回软件中心",
        desc_1: "· 在路由器主网桥本地接管 PS Portal 与 PS5 握手报文，解除局域网串流约 25 Mbps 码率上限（支持 65 / 100 / 200 Mbps）。",
        desc_2: "· 默认直连模式仅在握手瞬间介入，串流全程走交换机与 Wi-Fi 硬件直达，不占用路由器 CPU。",
        badge_loading: "读取中",
        detail_loading: "正在读取引擎状态...",
        meta_not_started: "尚未启动",
        warn_bridge: "检测到内核开启了 <code>bridge-nf-call-iptables=1</code>，网桥二层帧会经过 iptables 过滤链，可能影响握手拦截或直连转发，请留意下方运行日志。",
        warn_apiso: "检测到路由器无线开启了 AP 隔离（<code>ap_isolate=1</code>），局域网无线设备之间二层互访将被阻断，可能导致 PS Portal 无法发现或连接 PS5，建议在“无线网络 → 专业设置”中关闭对应频段的 AP 隔离。",
        warn_arp_blocked: "疑似跨 AP 或交换机拦截了 ARP 引导（Portal 在线但握手流量未到达本路由器）。请将 PS Portal 连接到安装插件的同一台路由器，或关闭副路由器的 ARP 代理 / 无线隔离。",
        warn_ipv6_detected: "检测到 IPv6 串流流量，当前高码率增强仅支持 IPv4。请在路由器关闭 LAN IPv6 或在 PS5 网络设置中关闭 IPv6 后重连。",
        warn_udp_offload: "检测到 UDP/9296 握手包可能被路由器硬件加速提前卸载，建议在路由器中关闭硬件加速（Flow Cache / NSS / HWNAT）后重试。",
        tbl_header: "基础配置",
        th_ps5_ip: "PS5 IP 地址",
        ph_ps5_ip: "例如 192.168.50.100",
        th_portal_ip: "PS Portal IP 地址",
        ph_portal_ip: "例如 192.168.50.101",
        th_bitrate: "目标串流码率",
        br_65: "65 Mbps（稳定优先）",
        br_100: "100 Mbps（推荐均衡）",
        br_200: "200 Mbps（最高画质）",
        th_iface: "监听网桥 / 接口",
        hint_iface: "华硕主局域网默认网桥为 <code>br0</code>；若设备接在访客网络请切换至对应网桥且关闭 AP 隔离。",
        th_debug: "调试日志",
        label_debug: "输出详细抓包与 ASUSWRT 环境诊断日志（排错时开启，可点击下方“导出调试报告”）",
        btn_save_start: "保存并启动",
        btn_save_apply: "保存并应用",
        btn_saved: "配置已保存",
        btn_start: "启动服务",
        btn_stop: "停止服务",
        btn_refresh: "刷新局域网设备",
        btn_clear: "清空日志",
        btn_diag: "导出调试报告",
        btn_lang_switch: "EN",
        log_empty: "暂无运行日志",
        footer_repo: "项目仓库:",
        sel_device_default: "-- 从在线设备选择 --",
        verified_tag: "已确认（串流成功）",
        verified_change: "更换",
        verified_cancel: "取消",
        tag_sleep: "[休眠/租约] ",
        mac_pending: "待探测",
        mac_line_l3: "三层转发模式（跨网段，无需 ARP/MAC 绑定）",
        iface_prefix: "接口 ",
        guard_ok: "握手防护: 正常",
        guard_warn: "握手防护: 异常",
        badge_stopped: "未运行",
        badge_starting: "启动中",
        badge_watching: "自动待命中",
        badge_listening: "手动监听中",
        badge_preflight: "探测设备中",
        badge_bursting: "高码率协商中",
        badge_streaming: "高码率串流中",
        badge_out_of_lan: "路由不在同一二层",
        badge_error: "运行异常",
        detail_wait_conn: "等待 PS Portal 连接 PS5",
        detail_click_start: "点击下方“启动服务”启动引擎",
        detail_fill_ip: "填写设备 IP 后点击“保存并启动”",
        detail_bursting_countdown: "正在协商高码率 (剩余 {s}s)",
        msg_devices_ok: "已刷新局域网设备列表（共 {n} 台）",
        msg_devices_fail: "读取设备列表失败",
        msg_devices_err: "刷新设备失败: ",
        msg_invalid_iface: "网桥/接口名称格式无效",
        msg_invalid_ip: "请填写有效的 PS5 与 PS Portal 单播 IPv4 地址",
        msg_same_ip: "PS5 与 PS Portal 的 IP 地址不能相同",
        msg_restarting: "正在保存配置并重启引擎...",
        msg_starting: "正在保存配置并启动引擎...",
        msg_updated: "配置已更新，引擎已重新加载",
        msg_started: "已保存并启动，引擎正在自动待命",
        msg_err_ip: "IP 参数校验失败，请检查地址配置",
        msg_err_iface: "指定的网桥/接口不存在: ",
        msg_err_start: "启动失败 ({r})，请查看下方日志",
        msg_err_req: "请求超时或失败: ",
        msg_stopping: "正在停止服务并恢复网络直连...",
        msg_stopped: "服务已停止并恢复网络直连",
        msg_stop_fail: "停止服务失败 ({r})",
        msg_stop_req_fail: "停止服务请求失败: ",
        msg_log_cleared: "日志已清空",
        msg_diag_gen: "正在采集 ASUSWRT 环境与运行日志...",
        msg_diag_fail: "导出调试报告失败: ",
        msg_diag_ok: "调试报告已导出: ",
        msg_diag_read_fail: "读取调试报告失败: ",
        msg_diag_req_fail: "生成调试报告请求失败: ",
        msg_unknown: "未知错误",
        msg_req_fail: "请求失败"
    },
    en: {
        page_title: "SoftCenter - PS Portal Bitrate Boost",
        menu_sc: "SoftCenter",
        title: "PS Portal Bitrate Boost",
        btn_back_sc: "Back to SoftCenter",
        desc_1: "· Intercepts PS Portal ↔ PS5 handshake frames on the router bridge to lift the ~25 Mbps LAN streaming cap (65 / 100 / 200 Mbps).",
        desc_2: "· Direct Mode intervenes only during handshake; streaming traffic passes straight through switch and Wi-Fi hardware with zero ongoing router CPU load.",
        badge_loading: "Loading",
        detail_loading: "Reading engine status...",
        meta_not_started: "Not started",
        warn_bridge: "Detected <code>bridge-nf-call-iptables=1</code>. Bridge L2 frames pass through iptables chains, which may affect handshake capture or direct forwarding. Check the log below.",
        warn_apiso: "Detected wireless AP Isolation (<code>ap_isolate=1</code>), which blocks Layer-2 traffic between wireless clients. PS Portal may fail to reach PS5. Disable AP Isolation under Wireless → Professional.",
        warn_arp_blocked: "ARP steering may be blocked across APs/switches (Portal is online, but handshake packets never reached this router). Connect PS Portal to this router directly or disable Proxy ARP / client isolation on secondary APs.",
        warn_ipv6_detected: "IPv6 streaming traffic detected; bitrate boost only supports IPv4. Disable LAN IPv6 on the router or IPv6 on PS5 and reconnect.",
        warn_udp_offload: "UDP/9296 handshake packets may have been bypassed by router hardware offload. Try disabling hardware acceleration (Flow Cache / NSS / HWNAT) and retry.",
        tbl_header: "Basic Settings",
        th_ps5_ip: "PS5 IP Address",
        ph_ps5_ip: "e.g. 192.168.50.100",
        th_portal_ip: "PS Portal IP Address",
        ph_portal_ip: "e.g. 192.168.50.101",
        th_bitrate: "Target Bitrate",
        br_65: "65 Mbps (Stability First)",
        br_100: "100 Mbps (Recommended)",
        br_200: "200 Mbps (Max Quality)",
        th_iface: "Bridge / Interface",
        hint_iface: "Default ASUS LAN bridge is <code>br0</code>. Switch to the guest bridge and disable AP Isolation if using a guest network.",
        th_debug: "Debug Logging",
        label_debug: "Output verbose packet capture & ASUSWRT environment diagnostics (enable for troubleshooting, then click Export Diag Report)",
        btn_save_start: "Save & Start",
        btn_save_apply: "Save & Apply",
        btn_saved: "Saved",
        btn_start: "Start Service",
        btn_stop: "Stop Service",
        btn_refresh: "Refresh Devices",
        btn_clear: "Clear Log",
        btn_diag: "Export Diag Report",
        btn_lang_switch: "中文",
        log_empty: "No runtime logs yet",
        footer_repo: "Repository:",
        sel_device_default: "-- Select Online Device --",
        verified_tag: "Verified (streamed)",
        verified_change: "Change",
        verified_cancel: "Cancel",
        tag_sleep: "[Sleep/Lease] ",
        mac_pending: "Pending",
        mac_line_l3: "L3 Forwarding Mode (Cross-subnet, no ARP/MAC binding needed)",
        iface_prefix: "Iface ",
        guard_ok: "Handshake Guard: Active",
        guard_warn: "Handshake Guard: Warning",
        badge_stopped: "Stopped",
        badge_starting: "Starting",
        badge_watching: "Auto Standby",
        badge_listening: "Listening",
        badge_preflight: "Probing",
        badge_bursting: "Negotiating",
        badge_streaming: "High-Bitrate Active",
        badge_out_of_lan: "Not Same L2 Subnet",
        badge_error: "Error",
        detail_wait_conn: "Waiting for PS Portal to connect to PS5",
        detail_click_start: "Click 'Start Service' below to launch engine",
        detail_fill_ip: "Enter device IPs and click 'Save & Start'",
        detail_bursting_countdown: "Negotiating high bitrate ({s}s left)",
        msg_devices_ok: "LAN devices refreshed ({n} found)",
        msg_devices_fail: "Failed to read device list",
        msg_devices_err: "Failed to refresh devices: ",
        msg_invalid_iface: "Invalid bridge/interface name",
        msg_invalid_ip: "Enter valid unicast IPv4 addresses for PS5 and PS Portal",
        msg_same_ip: "PS5 and PS Portal IP addresses cannot be identical",
        msg_restarting: "Saving configuration and reloading engine...",
        msg_starting: "Saving configuration and starting engine...",
        msg_updated: "Configuration updated; engine reloaded",
        msg_started: "Saved and started; engine in Auto Standby",
        msg_err_ip: "IP validation failed; check address settings",
        msg_err_iface: "Bridge/interface not found: ",
        msg_err_start: "Start failed ({r}); check logs below",
        msg_err_req: "Request timed out or failed: ",
        msg_stopping: "Stopping service and restoring direct network...",
        msg_stopped: "Service stopped and direct network restored",
        msg_stop_fail: "Failed to stop service ({r})",
        msg_stop_req_fail: "Stop request failed: ",
        msg_log_cleared: "Log cleared",
        msg_diag_gen: "Collecting ASUSWRT diagnostics & logs...",
        msg_diag_fail: "Failed to export diagnostics: ",
        msg_diag_ok: "Diagnostics exported: ",
        msg_diag_read_fail: "Failed to read diagnostic report: ",
        msg_diag_req_fail: "Diagnostic request failed: ",
        msg_unknown: "Unknown error",
        msg_req_fail: "Request failed"
    }
};

function t(key) {
    var dict = PB_I18N[pbLang] || PB_I18N.zh;
    return (dict[key] !== undefined) ? dict[key] : ((PB_I18N.zh[key] !== undefined) ? PB_I18N.zh[key] : key);
}

function detectDefaultLang() {
    try {
        var saved = window.localStorage ? window.localStorage.getItem("portalbitrate_lang") : "";
        if (saved === "en" || saved === "zh") return saved;
    } catch (e) {}
    var pref = '<% nvram_get("preferred_lang"); %>'.trim().toUpperCase();
    if (pref && pref !== "CN" && pref !== "TW") {
        return "en";
    }
    return "zh";
}

function translateEngineText(text) {
    if (!text || pbLang !== "en") return text;
    var s = String(text);
    var rules = [
        [/\[待命\] PS5 未响应在线探测，返回自动待命/g, "[Standby] PS5 did not respond to probe; returning to Auto Standby"],
        [/\[待命\] 检测到串流已在运行，进入短暂冷却/g, "[Standby] Active stream detected; entering brief cooldown"],
        [/\[待命\] 握手等待超时，已退回自动待命/g, "[Standby] Handshake wait timed out; returning to Auto Standby"],
        [/\[待命\] 串流已结束，返回自动待命/g, "[Standby] Stream ended; returning to Auto Standby"],
        [/\[待命\] 已自动启用三层转发模式 \(NFQUEUE\)，等待跨网段 PS Portal 连接 PS5/g, "[Standby] L3 NFQUEUE mode auto-enabled; waiting for cross-subnet PS Portal connection to PS5"],
        [/三层转发待命中 \(NFQUEUE\)/g, "L3 forwarding standby (NFQUEUE)"],
        [/\[待命\] 等待 PS Portal 连接 PS5/g, "[Standby] Waiting for PS Portal to connect to PS5"],
        [/等待 PS Portal 连接 PS5/g, "Waiting for PS Portal to connect to PS5"],
        [/\[握手\] 检测到设备唤醒，正在协商高码率/g, "[Handshake] Wakeup detected; negotiating high bitrate"],
        [/正在协商高码率 \(120s\)/g, "Negotiating high bitrate (120s)"],
        [/\[生效\] 高码率串流已生效: /g, "[Active] High-bitrate stream active: "],
        [/已生效 · /g, "Active · "],
        [/\[监听\] 手动模式等待握手/g, "[Listen] Waiting for handshake (manual mode)"],
        [/手动模式监听中/g, "Listening (manual mode)"],
        [/\[异常\] 目标设备路由不在当前网桥子网内/g, "[Error] Target devices are not in the current bridge subnet"],
        [/目标设备路由不在当前网桥子网内/g, "Target devices are not in the current bridge subnet"],
        [/\[探测\] 检测到 Portal 唤醒信号，正在探测 PS5/g, "[Probe] Portal wakeup detected; probing PS5"],
        [/正在探测 PS5 与 Portal 在线状态/g, "Probing PS5 and Portal online status"],
        [/\[注入\] 已修改 LaunchSpec 握手码率为 (\S+) Mbps/g, "[Inject] Rewrote LaunchSpec handshake bitrate to $1 Mbps"],
        [/\[设备\] 已识别 (PS5|Portal) MAC: /g, "[Device] Resolved $1 MAC: "],
        [/\[设备\] (PS5|Portal) IP 已更新: /g, "[Device] $1 IP updated: "],
        [/\[警告\] IP 冲突: (PS5|Portal) \(([^)]+)\) 当前 MAC ([^，]+)，另一设备 ([0-9a-f:]+)(（随机 MAC）)?也在使用该 IP(?:，近 10 分钟 (\d+) 次)?；建议在路由器为 (?:PS5|Portal) 绑定静态 DHCP/g,
            function(_, role, ip, mac, other, randTag, cnt) {
                var randTxt = randTag ? " (random MAC)" : "";
                var cntTxt = cnt ? (", " + cnt + " times in 10 min") : "";
                return "[Warn] IP conflict: " + role + " (" + ip + ") current MAC " + mac +
                    ", another device " + other + randTxt + " also uses this IP" + cntTxt +
                    "; bind a static DHCP lease for " + role + " on the router";
            }
        ],
        [/\[警告\] (PS5|Portal) \(([^)]+)\) MAC 发生变更: /g, "[Warn] $1 ($2) MAC changed: "],
        [/\[警告\] 检测到索尼固件握手结构变更，已保留原包直连/g, "[Warn] Sony handshake layout change detected; passing original packets through"],
        [/检测到索尼固件握手结构变更，已放行直连/g, "Sony handshake layout change detected; passing original packets through"],
        [/\[警告\] 系统缺少可用的 iptables\/nftables 防旁路规则工具/g, "[Warn] Missing iptables/nftables bypass-guard tools"],
        [/\[警告\] 兼容模式端口池不足，已回退为直连模式/g, "[Warn] Compat port pool exhausted; fell back to Direct mode"],
        [/\[警告\] 疑似跨 AP 或交换机拦截了 ARP 引导，请将 PS Portal 连接至本路由器或关闭副路由 ARP 代理\/隔离/g, "[Warn] ARP steering may be blocked across APs/switches; connect PS Portal to this router or disable Proxy ARP / isolation on secondary APs"],
        [/\[警告\] 检测到 UDP\/9296 可能被路由器硬件加速提前卸载，建议关闭硬件加速后重试/g, "[Warn] UDP/9296 may have been bypassed by router hardware offload; try disabling hardware acceleration"],
        [/\[网络\] 检测到网桥 ([^ ]+) IP 变更: ([^ ]+) -> ([^，]+)，已自动刷新监听/g, "[Net] Bridge $1 IP changed: $2 -> $3; listener refreshed"],
        [/\[提示\] 检测到 IPv6 串流流量/g, "[Info] IPv6 streaming traffic detected"],
        [/\[错误\] 检测到设备 MAC 冲突，已中止/g, "[Error] Device MAC conflict detected; aborted"],
        [/检测到设备 MAC 地址冲突/g, "Device MAC conflict detected"],
        [/\[错误\] 无法打开 AF_PACKET 原始套接字/g, "[Error] Failed to open AF_PACKET raw socket"],
        [/无法打开二层原始套接字 \(需 root 权限\)/g, "Failed to open L2 raw socket (root required)"],
        [/\[错误\] 引擎运行发生异常/g, "[Error] Engine runtime error"],
        [/引擎运行错误 \(/g, "Engine runtime error ("],
        [/\[停止\] 引擎已停止并恢复网络直连/g, "[Stop] Engine stopped and direct network restored"],
        [/^已停止$/gm, "Stopped"],
        [/无效的 PS5 IPv4 地址: /g, "Invalid PS5 IPv4 address: "],
        [/无效的 PS Portal IPv4 地址: /g, "Invalid PS Portal IPv4 address: "],
        [/无效或不可用的网卡名称: /g, "Invalid or unavailable interface: "],
        [/请提供两个不同的有效局域网单播 IPv4 地址/g, "Provide two distinct valid LAN unicast IPv4 addresses"],
        [/无法获取网卡 ([^ ]+) 的 IPv4 地址/g, "Failed to get IPv4 address on interface $1"],
        [/检测到上次异常退出残留状态文件，正在自动恢复网络/g, "Stale exit state detected; restoring network automatically"],
        [/\[护栏\] 检测到系统防火墙重载，已自动补全防旁路规则/g, "[Guard] Firewall reload detected; bypass guard rules restored"],
        [/\[护栏\] 检测到系统防火墙重载，已自动补全三层转发规则/g, "[Guard] Firewall reload detected; L3 forwarding rules restored"],
        [/\[警告\] 防火墙重载后重装防旁路规则失败/g, "[Warn] Failed to reinstall bypass guard after firewall reload"],
        [/主进程 \(PID (\d+)\) 已退出，正在退出引擎/g, "Parent process (PID $1) exited; stopping engine"],
        [/引擎初始化完成: /g, "Engine initialized: "],
        [/([^ ]+) \(([^)]+)\) 三层路由经过 ([^，]+)，已使用网卡 ([^ ]+) 二层直连/g, "$1 ($2) L3 route via $3, using L2 direct on $4"],
        [/([^ ]+) \(([^)]+)\) 系统路由出口为 ([^，]+)，与所选网卡 ([^ ]+) 不一致/g, "$1 ($2) system route egress is $3, differs from selected $4"],
        [/([^ ]+) \(([^)]+)\) 不在网卡 ([^ ]+) 所属二层子网内/g, "$1 ($2) is outside $3 L2 subnet"],
        [/兼容模式常驻监听 \(watch\/compat\)/g, "Compat standby listener (watch/compat)"],
        [/直连模式常驻监听 \(watch\/direct\)/g, "Direct standby listener (watch/direct)"],
        [/兼容模式手动增强 \(compat\)/g, "Compat manual boost (compat)"],
        [/直连模式手动增强 \(direct\)/g, "Direct manual boost (direct)"],
        [/双向确认验证 \(twoway\)/g, "Two-way verification (twoway)"],
        [/兼容模式端口池已就绪: (\d+) 对 TCP\/UDP 端口/g, "Compat port pool ready: $1 TCP/UDP port pairs"],
        [/ARP 直连同步恢复完成/g, "ARP direct sync restore complete"],
        [/ARP 直连首阶段恢复已发送/g, "ARP direct phase-1 restore sent"],
        [/进入 WATCH_IDLE 异步补发/g, "entering WATCH_IDLE async heal"],
        [/WATCH_IDLE 异步补发 ARP 直连恢复 \(剩余 (\d+) 轮\)/g, "WATCH_IDLE async ARP direct heal ($1 rounds left)"],
        [/已重组分片并将 LaunchSpec 目标码率改为 (\S+) Mbps/g, "Reassembled fragments and rewrote LaunchSpec bitrate to $1 Mbps"],
        [/已改写 LaunchSpec 目标码率为 (\S+) Mbps/g, "Rewrote LaunchSpec bitrate to $1 Mbps"],
        [/UDP\/9296 #(\d+) 未命中 LaunchSpec/g, "UDP/9296 #$1 missed LaunchSpec"],
        [/WATCH_PREFLIGHT 超时\(([^)]+)\): ([^->]+) -> 退回 WATCH_IDLE\(3s冷却\)/g, "WATCH_PREFLIGHT timeout($1): $2 -> back to WATCH_IDLE(3s cooldown)"],
        [/WATCH_PREFLIGHT 探测发送: /g, "WATCH_PREFLIGHT probes sent: "],
        [/ACTIVE_BURST 快退\(already_streaming\): /g, "ACTIVE_BURST fast backoff(already_streaming): "],
        [/BURST 超时统计: /g, "BURST timeout stats: "],
        [/BURST 周期统计\(([^)]+)\): /g, "BURST interval stats($1): "],
        [/STREAMING 周期统计\(([^)]+)\): /g, "STREAMING interval stats($1): "],
        [/WATCH_STREAMING 结束\(([^)]+)\) -> WATCH_IDLE/g, "WATCH_STREAMING ended($1) -> WATCH_IDLE"],
        [/检测到直连模式仅收到 (\d+) 包 UDP\/9296 初始握手后归零而 TCP\/9295 持续活跃 \((\d+) 包\)，路由器可能对单向 UDP 触发了硬件流卸载\/快转，请切换至兼容模式或关闭路由器硬件加速/g, "Direct mode saw only $1 initial UDP/9296 packets while TCP/9295 stayed active ($2 pkts); hardware offload may have bypassed UDP, try disabling hardware offload"],
        [/ACTIVE_BURST 广播 ARP 探测 (PS5|Portal) MAC/g, "ACTIVE_BURST broadcast ARP probing $1 MAC"],
        [/双方 MAC 已就绪，已启动/g, "Both MACs ready; started "],
        [/ \(防护: /g, " (guard: "],
        [/周期发送 ARP 引导 \(tick=(\d+) /g, "Periodic ARP steer (tick=$1 "],
        [/检测到 802\.1Q VLAN 标签帧 \(0x8100\)/g, "Detected 802.1Q VLAN tagged frame (0x8100)"],
        [/目标 IP ([^ ]+) 的 MAC \(([^)]+)\) 与已绑定 (PS5|Portal) 不一致/g, "Target IP $1 MAC ($2) mismatches pinned $3"],
        [/已从 ARP 捕获 (PS5|Portal) MAC: /g, "Captured $1 MAC from ARP: "],
        [/从 ARP 探测捕获 Portal MAC: /g, "Captured Portal MAC from ARP probe: "],
        [/从 IPv4 流量捕获 (PS5|Portal) MAC: /g, "Captured $1 MAC from IPv4 traffic: "],
        [/从 DHCP 请求捕获 Portal MAC: /g, "Captured Portal MAC from DHCP request: "],
        [/检测到 (PS5|Portal) IP 变更为 ([^ ]+) \(原 ([^)]+)\)/g, "Detected $1 IP changed to $2 (was $3)"],
        [/从 IPv4 检测到 Portal IP 变更为 ([^ ]+) \(原 ([^)]+)\)/g, "Detected Portal IP changed to $1 (was $2) via IPv4"],
        [/ARP 触发 WATCH_PREFLIGHT /g, "ARP triggered WATCH_PREFLIGHT "],
        [/ARP 抢占应答 Portal \(来源 Portal Who-Has PS5, GARP\+Reply\)/g, "ARP preempt reply to Portal (from Portal Who-Has PS5, GARP+Reply)"],
        [/ARP 抢占维持 Portal \(来源 PS5 op=(\d+), GARP\+Reply\)/g, "ARP preempt sustain to Portal (from PS5 op=$1, GARP+Reply)"],
        [/检测到 IPv6 Remote Play 报文 /g, "Detected IPv6 Remote Play packet "],
        [/透明放行非 Portal -> PS5 流量 /g, "Passthrough non-Portal -> PS5 traffic "],
        [/WATCH_IDLE 无损直转残留发往本机 MAC 的 Portal->PS5 包 \(([^)]+)\)，已补发 GARP\+Reply/g, "WATCH_IDLE rescued stray Portal->PS5 packet ($1), resent GARP+Reply"],
        [/UDP\/(\d+) 触发 WATCH_PREFLIGHT /g, "UDP/$1 triggered WATCH_PREFLIGHT "],
        [/TCP\/9295 触发 WATCH_PREFLIGHT /g, "TCP/9295 triggered WATCH_PREFLIGHT "],
        [/WATCH_IDLE 忽略非新建 TCP\/9295 报文 /g, "WATCH_IDLE ignored non-SYN TCP/9295 packet "],
        [/检测到分片 UDP\/9296 握手包，已启用 IP 分片重组/g, "Detected fragmented UDP/9296 handshake; IP fragment reassembly enabled"],
        [/WATCH_STREAMING 捕获新建 TCP\/9295 SYN，无缝重入 WATCH_ACTIVE_BURST/g, "WATCH_STREAMING captured new TCP/9295 SYN; re-entering WATCH_ACTIVE_BURST"],
        [/WATCH_STREAMING 捕获 (Portal->PS5|PS5->Portal) TCP\/9295 断开标志 \(flags=([^)]+)\)/g, "WATCH_STREAMING captured $1 TCP/9295 disconnect flag (flags=$2)"],
        [/已转发 Portal -> PS5 首包 \(([^)]+)\)/g, "Forwarded initial Portal -> PS5 packet ($1)"],
        [/已回转 PS5 -> Portal 首包 \(([^)]+)\)/g, "Relayed initial PS5 -> Portal packet ($1)"],
        [/转发写入失败 \(([^)]+)\)/g, "Forward write failed ($1)"],
        [/\[诊断\] /g, "[Diag] "],
        [/机型=/g, "model="],
        [/固件=/g, "fw="],
        [/架构=/g, "arch="],
        [/内核=/g, "kernel="],
        [/网桥=/g, "bridge="],
        [/成员=/g, "members="],
        [/加速\(/g, "offload("],
        [/代理\(/g, "proxy("],
        [/兼容模式/g, "Compat"],
        [/直连模式/g, "Direct"],
        [/三层模式/g, "L3 Mode"],
        [/轮 GARP\+Reply/g, " rounds GARP+Reply"],
        [/(\d+) 字节/g, "$1 bytes"]
    ];
    for (var i = 0; i < rules.length; i++) {
        s = s.replace(rules[i][0], rules[i][1]);
    }
    return s;
}

function applyI18n() {
    document.title = t("page_title");
    $("[data-i18n]").each(function() {
        var key = $(this).attr("data-i18n");
        if (key) $(this).text(t(key));
    });
    $("[data-i18n-html]").each(function() {
        var key = $(this).attr("data-i18n-html");
        if (key) $(this).html(t(key));
    });
    $("[data-i18n-ph]").each(function() {
        var key = $(this).attr("data-i18n-ph");
        if (key) $(this).attr("placeholder", t(key));
    });
    $("#pb_btn_lang").text(t("btn_lang_switch"));
    updateActionButtons();
    if (pbLastDevicesData) {
        populateDevices(pbLastDevicesData);
    } else {
        $("#ps5_device_select option[value=''], #portal_device_select option[value='']").text(t("sel_device_default"));
    }
    if (pbLastStatusData) {
        renderStatus(pbLastStatusData);
    } else {
        $("#pb_log_area").val(t("log_empty"));
    }
    syncLogHeight();
}

function toggleLang() {
    pbLang = (pbLang === "zh") ? "en" : "zh";
    try {
        if (window.localStorage) window.localStorage.setItem("portalbitrate_lang", pbLang);
    } catch (e) {}
    $("#pb_action_msg").text("");
    applyI18n();
    callApi("portalbitrate_config.sh", ["set_lang"], { "portalbitrate_lang": pbLang }, function() {}, function() {});
}

function getBgLuminance(el) {
    if (!el || !window.getComputedStyle) return null;
    var bg = window.getComputedStyle(el).backgroundColor || "";
    var m = bg.match(/rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([\d.]+))?\s*\)/i);
    if (!m) return null;
    if (m[4] !== undefined && parseFloat(m[4]) === 0) return null;
    return 0.299 * parseInt(m[1], 10) + 0.587 * parseInt(m[2], 10) + 0.114 * parseInt(m[3], 10);
}

function applyThemeContrast() {
    var els = [
        $("#FormTitle td")[0],
        document.getElementById("FormTitle"),
        document.body
    ];
    var lum = null;
    for (var i = 0; i < els.length; i++) {
        lum = getBgLuminance(els[i]);
        if (lum !== null) break;
    }
    pbIsLight = (lum !== null && lum > 155);
    $(".pb-wrap").toggleClass("pb-light", pbIsLight);
}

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
    applyThemeContrast();
}

function menu_hook(title, tab) {
    tabtitle[tabtitle.length - 1] = new Array("", t("title"));
    tablink[tablink.length - 1] = new Array("", "Module_portalbitrate.asp");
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
            if (onError) onError(err || st || t("msg_req_fail"));
        }
    });
}

function setMsg(text, isErr) {
    var el = $("#pb_action_msg");
    var color = isErr ? (pbIsLight ? "#b91c1c" : "#ff7b7b") : (pbIsLight ? "#15803d" : "#8be28b");
    el.css("color", color);
    el.text(text || "");
}

function readCurrentForm() {
    return {
        ps5_ip: ($("#portalbitrate_ps5_ip").val() || "").trim(),
        portal_ip: ($("#portalbitrate_portal_ip").val() || "").trim(),
        bitrate: $("#portalbitrate_bitrate").val() || "100M",
        iface: ($("#portalbitrate_iface").val() || "").trim() || "br0",
        debug: $("#portalbitrate_debug").is(":checked") ? "1" : "0"
    };
}

function isFormDirty() {
    if (!pbSavedConfig) return false;
    var cur = readCurrentForm();
    var keys = ["ps5_ip", "portal_ip", "bitrate", "iface", "debug"];
    for (var i = 0; i < keys.length; i++) {
        var k = keys[i];
        if (cur[k] !== pbSavedConfig[k]) return true;
    }
    return false;
}

function hasValidIpPair(cfg) {
    return !!(cfg && isValidIPv4(cfg.ps5_ip) && isValidIPv4(cfg.portal_ip) && cfg.ps5_ip.trim() !== cfg.portal_ip.trim());
}

function updateActionButtons() {
    var saveBtn = $("#pb_btn_save");
    var toggleBtn = $("#pb_btn_toggle");
    var cur = readCurrentForm();
    var dirty = isFormDirty();

    if (pbIsRunning) {
        if (dirty) {
            saveBtn.text(t("btn_save_apply")).prop("disabled", false).addClass("pb-btn-primary");
        } else {
            saveBtn.text(t("btn_saved")).prop("disabled", true).removeClass("pb-btn-primary");
        }
        toggleBtn.text(t("btn_stop")).removeClass("pb-btn-primary pb-hidden").show();
    } else if (!dirty && hasValidIpPair(pbSavedConfig)) {
        saveBtn.text(t("btn_saved")).prop("disabled", true).removeClass("pb-btn-primary");
        toggleBtn.text(t("btn_start")).addClass("pb-btn-primary").removeClass("pb-hidden").show();
    } else {
        var canStart = hasValidIpPair(cur);
        saveBtn.text(t("btn_save_start")).prop("disabled", !canStart).toggleClass("pb-btn-primary", canStart);
        toggleBtn.addClass("pb-hidden").hide().removeClass("pb-btn-primary");
    }
}

function toggleService() {
    if (pbIsRunning) {
        stopService();
    } else {
        applyConfig();
    }
}

function parseVerified(s) {
    var str = (s || "").trim();
    if (!str) return null;
    var parts = str.split("|");
    if (!parts[0]) return null;
    return {
        ip: parts[0].trim(),
        mac: (parts[1] || "").trim().replace(/-/g, ":").toLowerCase()
    };
}

function isRoleVerified(role) {
    var ver = pbVerified[role];
    if (!ver || !ver.ip) return false;
    var ipId = (role === "ps5") ? "#portalbitrate_ps5_ip" : "#portalbitrate_portal_ip";
    var curIp = ($(ipId).val() || "").trim();
    if (!curIp || curIp !== ver.ip) return false;
    if (!pbSavedConfig || pbSavedConfig[role + "_ip"] !== curIp) return false;
    if (ver.mac) {
        for (var i = 0; i < pbLastDevices.length; i++) {
            var d = pbLastDevices[i];
            if (!d || d.ip !== curIp || d.online === false) continue;
            var dmac = (d.mac || "").trim().replace(/-/g, ":").toLowerCase();
            if (dmac && dmac !== ver.mac) return false;
        }
    }
    return true;
}

function updatePickerVisibility() {
    var roles = ["ps5", "portal"];
    for (var i = 0; i < roles.length; i++) {
        var role = roles[i];
        var verified = isRoleVerified(role);
        if (!verified) {
            pbPickerOpen[role] = false;
        }
        var hide = verified && !pbPickerOpen[role];
        var selEl = (role === "ps5") ? $("#ps5_device_select") : $("#portal_device_select");
        var tagEl = (role === "ps5") ? $("#ps5_verified_tag") : $("#portal_verified_tag");
        var cancelEl = (role === "ps5") ? $("#ps5_picker_cancel") : $("#portal_picker_cancel");
        selEl.toggleClass("pb-hidden", hide);
        tagEl.toggleClass("pb-hidden", !hide);
        cancelEl.toggleClass("pb-hidden", !(verified && pbPickerOpen[role]));
    }
}

function fillFormFromDb(db) {
    if (!db) return;
    $("#portalbitrate_ps5_ip").val(db.portalbitrate_ps5_ip || "");
    $("#portalbitrate_portal_ip").val(db.portalbitrate_portal_ip || "");
    $("#portalbitrate_bitrate").val(db.portalbitrate_bitrate || "100M");
    var savedIface = db.portalbitrate_iface || "br0";
    $("#portalbitrate_iface").val(savedIface);
    if (!pbLastDevicesData) {
        var ifSel = $("#portalbitrate_iface_select").empty();
        ifSel.append($("<option></option>").val(savedIface).text(savedIface));
        ifSel.val(savedIface);
    }
    $("#portalbitrate_debug").prop("checked", db.portalbitrate_debug === "1");
    pbSavedMac.ps5 = (db.portalbitrate_ps5_mac || "").trim().replace(/-/g, ":").toLowerCase();
    pbSavedMac.portal = (db.portalbitrate_portal_mac || "").trim().replace(/-/g, ":").toLowerCase();
    pbHintMac.ps5 = null;
    pbHintMac.portal = null;
    pbVerified.ps5 = parseVerified(db.portalbitrate_verified_ps5);
    pbVerified.portal = parseVerified(db.portalbitrate_verified_portal);
    pbSavedConfig = readCurrentForm();
    if (db.portalbitrate_lang === "en" || db.portalbitrate_lang === "zh") {
        pbLang = db.portalbitrate_lang;
        try {
            if (window.localStorage) window.localStorage.setItem("portalbitrate_lang", pbLang);
        } catch (e) {}
        applyI18n();
    } else {
        updateActionButtons();
    }
    updatePickerVisibility();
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

function stopBurstCountdown() {
    if (pbBurstTimer) {
        clearInterval(pbBurstTimer);
        pbBurstTimer = null;
    }
    pbBurstDeadlineMs = 0;
}

function renderBurstDetail() {
    if (!pbBurstDeadlineMs) return;
    var rem = Math.max(0, Math.ceil((pbBurstDeadlineMs - Date.now()) / 1000));
    $("#pb_state_detail").text(t("detail_bursting_countdown").replace("{s}", rem));
}

function syncBurstCountdown(state, eng, serverTime) {
    if (state !== "bursting") {
        stopBurstCountdown();
        return false;
    }
    if (!pbBurstDeadlineMs) {
        var remSec = 120;
        if (serverTime > 0 && eng && eng.updated > 0 && serverTime >= eng.updated) {
            var elapsed = serverTime - eng.updated;
            remSec = (elapsed < 120) ? (120 - elapsed) : 0;
        }
        pbBurstDeadlineMs = Date.now() + remSec * 1000;
    }
    renderBurstDetail();
    if (!pbBurstTimer) {
        pbBurstTimer = setInterval(renderBurstDetail, 1000);
    }
    return true;
}

function renderStatus(data) {
    if (!data) return;
    pbLastStatusData = data;
    if (data.version) {
        $("#pb_version").text("v" + data.version);
    }

    if (data.config) {
        pbVerified.ps5 = parseVerified(data.config.verified_ps5);
        pbVerified.portal = parseVerified(data.config.verified_portal);
    }

    if (!isFormDirty() && data.config) {
        var cfgChanged = false;
        var nextPs5Ip = (data.config.ps5_ip || "").trim();
        var nextPortalIp = (data.config.portal_ip || "").trim();
        if (nextPs5Ip && isValidIPv4(nextPs5Ip) && (!pbSavedConfig || nextPs5Ip !== pbSavedConfig.ps5_ip)) {
            $("#portalbitrate_ps5_ip").val(nextPs5Ip);
            cfgChanged = true;
        }
        if (nextPortalIp && isValidIPv4(nextPortalIp) && (!pbSavedConfig || nextPortalIp !== pbSavedConfig.portal_ip)) {
            $("#portalbitrate_portal_ip").val(nextPortalIp);
            cfgChanged = true;
        }
        pbSavedMac.ps5 = (data.config.ps5_mac || "").trim().replace(/-/g, ":").toLowerCase();
        pbSavedMac.portal = (data.config.portal_mac || "").trim().replace(/-/g, ":").toLowerCase();
        if (cfgChanged) {
            pbSavedConfig = readCurrentForm();
        }
    }
    updatePickerVisibility();

    var eng = data.engine || {};
    var running = !!data.running;
    pbIsRunning = running;
    updateActionButtons();
    var state = running ? (eng.state || "watching") : (eng.state === "error" || eng.state === "out_of_lan" ? eng.state : "stopped");

    var badgeMap = {
        "stopped": { text: t("badge_stopped"), cls: "" },
        "starting": { text: t("badge_starting"), cls: "pb-badge-probe" },
        "watching": { text: t("badge_watching"), cls: "pb-badge-watch" },
        "listening": { text: t("badge_listening"), cls: "pb-badge-watch" },
        "preflight": { text: t("badge_preflight"), cls: "pb-badge-probe" },
        "bursting": { text: t("badge_bursting"), cls: "pb-badge-burst" },
        "streaming": { text: t("badge_streaming"), cls: "pb-badge-stream" },
        "out_of_lan": { text: t("badge_out_of_lan"), cls: "pb-badge-err" },
        "error": { text: t("badge_error"), cls: "pb-badge-err" }
    };
    var b = badgeMap[state] || { text: state, cls: "" };
    $("#pb_state_badge").attr("class", "pb-badge " + b.cls).text(b.text);

    if (!syncBurstCountdown(state, eng, Number(data.server_time) || 0)) {
        var detail = eng.detail ? translateEngineText(eng.detail) : "";
        if (!detail) {
            if (running) {
                detail = t("detail_wait_conn");
            } else if (hasValidIpPair(pbSavedConfig)) {
                detail = t("detail_click_start");
            } else {
                detail = t("detail_fill_ip");
            }
        }
        $("#pb_state_detail").text(detail);
    }

    var metaParts = [];
    if (running && data.alive_pid > 0) metaParts.push("PID " + data.alive_pid);
    if (eng.iface) metaParts.push(t("iface_prefix") + eng.iface);
    if (eng.bitrate) metaParts.push(eng.bitrate + " Mbps");
    if (eng.guard && eng.guard !== "none") {
        var isWarn = (String(eng.guard).indexOf("WARN:") === 0);
        metaParts.push(t(isWarn ? "guard_warn" : "guard_ok"));
        $("#pb_meta_line").attr("title", String(eng.guard));
    } else {
        $("#pb_meta_line").removeAttr("title");
    }
    $("#pb_meta_line").text(metaParts.length ? metaParts.join(" · ") : t("meta_not_started"));

    if (running && eng.mode === "l3") {
        $("#pb_mac_line").text(t("mac_line_l3"));
    } else {
        var ps5MacTxt = eng.ps5_mac || (data.config && data.config.ps5_mac) || t("mac_pending");
        var portalMacTxt = eng.portal_mac || (data.config && data.config.portal_mac) || t("mac_pending");
        $("#pb_mac_line").text("PS5 MAC: " + ps5MacTxt + "  |  Portal MAC: " + portalMacTxt);
    }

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
    var notice = running ? (eng.notice || "") : "";
    if (notice === "arp_blocked" || notice === "ipv6_detected" || notice === "udp_offload") {
        $("#pb_engine_notice").text(t("warn_" + notice)).show();
    } else {
        $("#pb_engine_notice").hide().text("");
    }
    var warnSig = (data.bridge_nf_iptables === 1 ? "1" : "0") + "|" +
        (data.ap_isolate === 1 ? "1" : "0") + "|" +
        (notice === "arp_blocked" || notice === "ipv6_detected" || notice === "udp_offload" ? notice : "");
    if (warnSig !== pbLastWarnSig) {
        pbLastWarnSig = warnSig;
        syncLogHeight();
    }

    var area = document.getElementById("pb_log_area");
    if (area && typeof data.log === "string") {
        var atBottom = (area.scrollHeight - area.scrollTop - area.clientHeight) < 32;
        var rawLog = data.log ? translateEngineText(data.log) : "";
        var nextText = rawLog || t("log_empty");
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
    pbLastDevicesData = data;
    var ifaces = data.interfaces || [];
    var curIface = $("#portalbitrate_iface").val() || "br0";
    var ifSel = $("#portalbitrate_iface_select").empty();
    var hasCur = false;
    for (var i = 0; i < ifaces.length; i++) {
        var it = ifaces[i];
        if (it.name === curIface) hasCur = true;
        ifSel.append($("<option></option>").val(it.name).text(it.name + " (" + it.cidr + ")"));
    }
    if (ifaces.length === 0 && curIface !== "br0") {
        ifSel.append($("<option></option>").val("br0").text("br0"));
    }
    if (!hasCur && curIface) {
        ifSel.append($("<option></option>").val(curIface).text(curIface));
    }
    ifSel.val(curIface);

    var devs = (data.devices || []).slice(0);
    pbLastDevices = devs;

    function buildSortedOptions(selId, rankMap) {
        var list = devs.slice(0);
        list.sort(function(a, b) {
            var oa = (a.online === false) ? 1 : 0;
            var ob = (b.online === false) ? 1 : 0;
            if (oa !== ob) return oa - ob;
            var ra = rankMap[a.hint || ""] !== undefined ? rankMap[a.hint || ""] : 4;
            var rb = rankMap[b.hint || ""] !== undefined ? rankMap[b.hint || ""] : 4;
            if (ra !== rb) return ra - rb;
            return (a.ip || "").localeCompare(b.ip || "");
        });
        var sel = $(selId).empty().append($("<option value=\"\"></option>").text(t("sel_device_default")));
        for (var j = 0; j < list.length; j++) {
            var d = list[j];
            var tag = "";
            if (d.hint === "portal") tag = "[PS Portal] ";
            else if (d.hint === "ps5") tag = "[PS5] ";
            else if (d.hint === "sie") tag = "[PlayStation] ";
            else if (d.hint === "sony") tag = "[Sony] ";
            if (d.online === false) tag += t("tag_sleep");
            var namePart = d.name ? (" " + d.name) : "";
            var label = tag + d.ip + namePart + " (" + d.mac + ")";
            sel.append($("<option></option>").val(d.ip).text(label));
        }
    }

    buildSortedOptions("#ps5_device_select", { "ps5": 0, "sie": 1, "sony": 2, "portal": 3, "": 4 });
    buildSortedOptions("#portal_device_select", { "portal": 0, "sie": 1, "sony": 2, "ps5": 3, "": 4 });
    updatePickerVisibility();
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
                if (showTip) setMsg(t("msg_devices_ok").replace("{n}", data.devices ? data.devices.length : 0), false);
            },
            error: function() {
                if (showTip) setMsg(t("msg_devices_fail"), true);
            }
        });
    }, function(err) {
        if (showTip) setMsg(t("msg_devices_err") + err, true);
    });
}

function onSelectDevice(role) {
    var selId = (role === "ps5") ? "#ps5_device_select" : "#portal_device_select";
    var ipId = (role === "ps5") ? "#portalbitrate_ps5_ip" : "#portalbitrate_portal_ip";
    var ip = $(selId).val();
    if (!ip) return;
    $(ipId).val(ip);
    var mac = "";
    for (var i = 0; i < pbLastDevices.length; i++) {
        if (pbLastDevices[i].ip === ip) {
            mac = (pbLastDevices[i].mac || "").trim().replace(/-/g, ":").toLowerCase();
            break;
        }
    }
    pbHintMac[role] = { ip: ip, mac: mac };
    updateActionButtons();
    updatePickerVisibility();
}

function resolveSubmitMac(role, curIp) {
    if (pbHintMac[role] && pbHintMac[role].ip === curIp) {
        return pbHintMac[role].mac || "";
    }
    if (pbSavedConfig && curIp === pbSavedConfig[role + "_ip"]) {
        return pbSavedMac[role] || "";
    }
    return "";
}

function applyConfig() {
    if (pbBusy) return;
    var wasRunning = pbIsRunning;
    var ps5Ip = $("#portalbitrate_ps5_ip").val().trim();
    var portalIp = $("#portalbitrate_portal_ip").val().trim();
    var ps5Mac = resolveSubmitMac("ps5", ps5Ip);
    var portalMac = resolveSubmitMac("portal", portalIp);
    var bitrate = $("#portalbitrate_bitrate").val();
    var iface = $("#portalbitrate_iface").val().trim() || "br0";
    var debug = $("#portalbitrate_debug").is(":checked") ? "1" : "0";

    if (!/^[a-zA-Z0-9._-]{1,15}$/.test(iface)) {
        setMsg(t("msg_invalid_iface"), true);
        return;
    }
    if (!isValidIPv4(ps5Ip) || !isValidIPv4(portalIp)) {
        setMsg(t("msg_invalid_ip"), true);
        return;
    }
    if (ps5Ip === portalIp) {
        setMsg(t("msg_same_ip"), true);
        return;
    }

    pbBusy = true;
    setMsg(t(wasRunning ? "msg_restarting" : "msg_starting"), false);
    var fields = {
        "portalbitrate_enable": "1",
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
            pbSavedConfig = readCurrentForm();
            pbSavedMac.ps5 = ps5Mac;
            pbSavedMac.portal = portalMac;
            pbHintMac.ps5 = null;
            pbHintMac.portal = null;
            if (pbVerified.ps5 && (pbVerified.ps5.ip !== ps5Ip || (ps5Mac && pbVerified.ps5.mac && pbVerified.ps5.mac !== ps5Mac))) {
                pbVerified.ps5 = null;
            }
            if (pbVerified.portal && (pbVerified.portal.ip !== portalIp || (portalMac && pbVerified.portal.mac && pbVerified.portal.mac !== portalMac))) {
                pbVerified.portal = null;
            }
            pbIsRunning = true;
            updateActionButtons();
            updatePickerVisibility();
            setMsg(t(wasRunning ? "msg_updated" : "msg_started"), false);
        } else if (r === "invalid_ip" || r === "same_ip") {
            setMsg(t("msg_err_ip"), true);
        } else if (r === "invalid_iface") {
            setMsg(t("msg_err_iface") + iface, true);
        } else {
            setMsg(t("msg_err_start").replace("{r}", r || t("msg_unknown")), true);
        }
        refreshStatus();
    }, function(err) {
        pbBusy = false;
        setMsg(t("msg_err_req") + err, true);
    });
}

function stopService() {
    if (pbBusy) return;
    pbBusy = true;
    setMsg(t("msg_stopping"), false);
    callApi("portalbitrate_config.sh", ["stop"], {}, function(resp) {
        pbBusy = false;
        var r = resp ? resp.result : "";
        if (r === "ok") {
            pbIsRunning = false;
            updateActionButtons();
            setMsg(t("msg_stopped"), false);
        } else {
            setMsg(t("msg_stop_fail").replace("{r}", r || t("msg_unknown")), true);
        }
        refreshStatus();
    }, function(err) {
        pbBusy = false;
        setMsg(t("msg_stop_req_fail") + err, true);
    });
}

function clearLog() {
    callApi("portalbitrate_config.sh", ["clear_log"], {}, function() {
        setMsg(t("msg_log_cleared"), false);
        refreshStatus();
    });
}

function pad2(n) {
    return n < 10 ? "0" + n : "" + n;
}

function exportDiag() {
    if (pbBusy) return;
    pbBusy = true;
    setMsg(t("msg_diag_gen"), false);
    callApi("portalbitrate_config.sh", ["diag_export"], {}, function(resp) {
        if (!resp || resp.result !== "ok") {
            pbBusy = false;
            setMsg(t("msg_diag_fail") + ((resp && resp.result) || t("msg_unknown")), true);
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
                var outText = (pbLang === "en") ? translateEngineText(text || "") : (text || "");
                if (typeof Blob !== "undefined" && window.URL && window.URL.createObjectURL) {
                    var blob = new Blob([outText], { type: "text/plain;charset=utf-8" });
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
                setMsg(t("msg_diag_ok") + fname, false);
            },
            error: function(xhr, st, err) {
                pbBusy = false;
                setMsg(t("msg_diag_read_fail") + (err || st || t("msg_unknown")), true);
            }
        });
    }, function(err) {
        pbBusy = false;
        setMsg(t("msg_diag_req_fail") + err, true);
    });
}

function isEmbeddedInIframe() {
    try {
        return !!(window.frameElement && window.parent && window.parent !== window);
    } catch (e) {
        return false;
    }
}

function getTopSameOriginWin() {
    var cur = window;
    var accTop = 0;
    try {
        while (cur.frameElement && cur.parent && cur.parent !== cur) {
            var fe = cur.frameElement;
            var pWin = cur.parent;
            var feRect = fe.getBoundingClientRect();
            var pDoc = pWin.document;
            var pScrollY = pWin.pageYOffset || (pDoc.documentElement && pDoc.documentElement.scrollTop) || (pDoc.body && pDoc.body.scrollTop) || 0;
            accTop += feRect.top + pScrollY;
            cur = pWin;
        }
    } catch (e) {}
    return { win: cur, offsetY: accTop };
}

function syncLogHeight() {
    var embedded = isEmbeddedInIframe();
    if (document.body) {
        $(document.body).toggleClass("pb-embedded", embedded);
    }
    $(".pb-wrap").toggleClass("pb-embedded", embedded);

    var area = document.getElementById("pb_log_area");
    if (!area || !area.getBoundingClientRect) return;

    var rect = area.getBoundingClientRect();
    var selfScrollY = window.pageYOffset || (document.documentElement && document.documentElement.scrollTop) || (document.body && document.body.scrollTop) || 0;
    var logTop = rect.top + selfScrollY;
    var topInfo = getTopSameOriginWin();
    var topWin = topInfo.win || window;
    var topVh = topWin.innerHeight || (topWin.document && topWin.document.documentElement && topWin.document.documentElement.clientHeight) || 0;
    var selfVh = window.innerHeight || (document.documentElement && document.documentElement.clientHeight) || 0;
    var footerEl = document.querySelector(".pb-footer");
    var footerH = 0;
    if (footerEl) {
        footerH = $(footerEl).outerHeight(true) || (footerEl.getBoundingClientRect().height + 10);
    }

    var topAvail = topVh - (topInfo.offsetY + logTop) - footerH - (embedded ? 12 : 28);
    var selfAvail = selfVh - logTop - footerH - (embedded ? 12 : 24);
    var availH = (selfVh >= 320) ? Math.min(selfAvail, topAvail) : topAvail;
    if (!isFinite(availH)) availH = 190;

    var targetH = Math.max(110, Math.floor(availH));
    area.style.height = targetH + "px";

    if (embedded && selfVh >= 320) {
        var docH = Math.max(
            document.documentElement ? document.documentElement.scrollHeight : 0,
            document.body ? document.body.scrollHeight : 0
        );
        if (docH > selfVh) {
            var clampedH = Math.max(96, targetH - (docH - selfVh + 2));
            area.style.height = clampedH + "px";
        }
    }
}

function init() {
    pbLang = detectDefaultLang();
    show_menu(menu_hook);
    set_skin();
    applyI18n();
    syncLogHeight();
    setTimeout(syncLogHeight, 120);
    setTimeout(syncLogHeight, 450);

    var onResize = function() { syncLogHeight(); };
    if (window.addEventListener) {
        window.addEventListener("resize", onResize);
        try {
            var topWin = getTopSameOriginWin().win;
            if (topWin && topWin !== window && topWin.addEventListener) {
                pbTopResizeWin = topWin;
                pbTopResizeWin.addEventListener("resize", onResize);
                window.addEventListener("unload", function() {
                    try {
                        if (pbTopResizeWin && pbTopResizeWin.removeEventListener) {
                            pbTopResizeWin.removeEventListener("resize", onResize);
                        }
                    } catch (e) {}
                });
            }
        } catch (e) {}
    }
    $("#portalbitrate_iface_select").on("change", function() {
        var v = $(this).val();
        if (v) {
            $("#portalbitrate_iface").val(v);
            updateActionButtons();
        }
    });
    $("#ps5_device_select").on("change", function() { onSelectDevice("ps5"); });
    $("#portal_device_select").on("change", function() { onSelectDevice("portal"); });
    $(".pb-verified-change").on("click", function() {
        var role = $(this).data("role");
        if (role === "ps5" || role === "portal") {
            pbPickerOpen[role] = true;
            updatePickerVisibility();
        }
    });
    $(".pb-verified-cancel").on("click", function() {
        var role = $(this).data("role");
        if (role === "ps5" || role === "portal") {
            pbPickerOpen[role] = false;
            updatePickerVisibility();
        }
    });
    $("#portalbitrate_ps5_ip").on("input", function() {
        var v = ($(this).val() || "").trim();
        if (pbSavedConfig && v === pbSavedConfig.ps5_ip) {
            pbHintMac.ps5 = null;
        } else if (!pbHintMac.ps5 || pbHintMac.ps5.ip !== v) {
            pbHintMac.ps5 = { ip: v, mac: "" };
        }
        updatePickerVisibility();
    });
    $("#portalbitrate_portal_ip").on("input", function() {
        var v = ($(this).val() || "").trim();
        if (pbSavedConfig && v === pbSavedConfig.portal_ip) {
            pbHintMac.portal = null;
        } else if (!pbHintMac.portal || pbHintMac.portal.ip !== v) {
            pbHintMac.portal = { ip: v, mac: "" };
        }
        updatePickerVisibility();
    });
    $("#portalbitrate_ps5_ip, #portalbitrate_portal_ip, #portalbitrate_bitrate, #portalbitrate_iface, #portalbitrate_debug")
        .on("input change", updateActionButtons);
    updateActionButtons();
    updatePickerVisibility();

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
<body id="app" skin='<% nvram_get("sc_skin"); %>' onload="init();">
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
                                <div class="pb-title"><span data-i18n="title">PS Portal 串流码率增强</span> <span id="pb_version" class="pb-ver"></span></div>
                                <button type="button" class="pb-btn" onclick="reload_Soft_Center();" data-i18n="btn_back_sc">返回软件中心</button>
                            </div>
                            <div class="pb-desc">
                                <div data-i18n="desc_1">· 在路由器主网桥本地接管 PS Portal 与 PS5 握手报文，解除局域网串流约 25 Mbps 码率上限（支持 65 / 100 / 200 Mbps）。</div>
                                <div data-i18n="desc_2">· 默认直连模式仅在握手瞬间介入，串流全程走交换机与 Wi-Fi 硬件直达，不占用路由器 CPU。</div>
                            </div>

                            <div class="pb-status-box">
                                <div>
                                    <span id="pb_state_badge" class="pb-badge" data-i18n="badge_loading">读取中</span>
                                    <span id="pb_state_detail" data-i18n="detail_loading">正在读取引擎状态...</span>
                                </div>
                                <div id="pb_meta_line" class="pb-meta-line"></div>
                                <div id="pb_mac_line" class="pb-mac-line"></div>
                            </div>

                            <div id="pb_bridge_warn" class="pb-warn-banner" data-i18n-html="warn_bridge">
                                检测到内核开启了 <code>bridge-nf-call-iptables=1</code>，网桥二层帧会经过 iptables 过滤链，可能影响握手拦截或直连转发，请留意下方运行日志。
                            </div>
                            <div id="pb_apiso_warn" class="pb-warn-banner" data-i18n-html="warn_apiso">
                                检测到路由器无线开启了 AP 隔离（<code>ap_isolate=1</code>），局域网无线设备之间二层互访将被阻断，可能导致 PS Portal 无法发现或连接 PS5，建议在“无线网络 → 专业设置”中关闭对应频段的 AP 隔离。
                            </div>
                            <div id="pb_engine_notice" class="pb-warn-banner"></div>

                            <table border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable pb-table">
                                <thead>
                                    <tr><td colspan="2" data-i18n="tbl_header">基础配置</td></tr>
                                </thead>
                                <tr>
                                    <th data-i18n="th_ps5_ip">PS5 IP 地址</th>
                                    <td>
                                        <div class="pb-field-row">
                                            <input type="text" id="portalbitrate_ps5_ip" class="input_ss_table pb-input pb-input-ip" maxlength="15" placeholder="例如 192.168.50.100" data-i18n-ph="ph_ps5_ip" />
                                            <select id="ps5_device_select" class="input_option pb-select"></select>
                                            <a href="javascript:void(0)" id="ps5_picker_cancel" class="pb-verified-cancel pb-hidden" data-role="ps5" data-i18n="verified_cancel">取消</a>
                                            <span id="ps5_verified_tag" class="pb-verified-tag pb-hidden"><span data-i18n="verified_tag">已确认（串流成功）</span> · <a href="javascript:void(0)" class="pb-verified-change" data-role="ps5" data-i18n="verified_change">更换</a></span>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th data-i18n="th_portal_ip">PS Portal IP 地址</th>
                                    <td>
                                        <div class="pb-field-row">
                                            <input type="text" id="portalbitrate_portal_ip" class="input_ss_table pb-input pb-input-ip" maxlength="15" placeholder="例如 192.168.50.101" data-i18n-ph="ph_portal_ip" />
                                            <select id="portal_device_select" class="input_option pb-select"></select>
                                            <a href="javascript:void(0)" id="portal_picker_cancel" class="pb-verified-cancel pb-hidden" data-role="portal" data-i18n="verified_cancel">取消</a>
                                            <span id="portal_verified_tag" class="pb-verified-tag pb-hidden"><span data-i18n="verified_tag">已确认（串流成功）</span> · <a href="javascript:void(0)" class="pb-verified-change" data-role="portal" data-i18n="verified_change">更换</a></span>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th data-i18n="th_bitrate">目标串流码率</th>
                                    <td>
                                        <select id="portalbitrate_bitrate" class="input_option pb-select">
                                            <option value="65M" data-i18n="br_65">65 Mbps（稳定优先）</option>
                                            <option value="100M" data-i18n="br_100">100 Mbps（推荐均衡）</option>
                                            <option value="200M" data-i18n="br_200">200 Mbps（最高画质）</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th data-i18n="th_iface">监听网桥 / 接口</th>
                                    <td>
                                        <div class="pb-field-row">
                                            <select id="portalbitrate_iface_select" class="input_option pb-select"><option value="br0">br0</option></select>
                                            <input type="hidden" id="portalbitrate_iface" value="br0" />
                                        </div>
                                        <div class="pb-hint" data-i18n-html="hint_iface">华硕主局域网默认网桥为 <code>br0</code>；若设备接在访客网络请切换至对应网桥且关闭 AP 隔离。</div>
                                    </td>
                                </tr>
                                <tr>
                                    <th data-i18n="th_debug">调试日志</th>
                                    <td>
                                        <label style="cursor:pointer;">
                                            <input type="checkbox" id="portalbitrate_debug" style="vertical-align:middle;" />
                                            <span class="pb-check-label" data-i18n="label_debug">输出详细抓包与 ASUSWRT 环境诊断日志（排错时开启，可点击下方“导出调试报告”）</span>
                                        </label>
                                    </td>
                                </tr>
                            </table>

                            <div class="pb-actions">
                                <button type="button" id="pb_btn_save" class="pb-btn" onclick="applyConfig();" disabled="disabled">保存并启动</button>
                                <button type="button" id="pb_btn_toggle" class="pb-btn pb-hidden" style="display:none;" onclick="toggleService();">启动服务</button>
                                <button type="button" id="pb_btn_refresh" class="pb-btn" onclick="refreshDevices(true);" data-i18n="btn_refresh">刷新局域网设备</button>
                                <button type="button" id="pb_btn_clear" class="pb-btn" onclick="clearLog();" data-i18n="btn_clear">清空日志</button>
                                <button type="button" id="pb_btn_diag" class="pb-btn" onclick="exportDiag();" data-i18n="btn_diag">导出调试报告</button>
                                <button type="button" id="pb_btn_lang" class="pb-btn" onclick="toggleLang();">EN</button>
                                <span id="pb_action_msg" class="pb-msg"></span>
                            </div>

                            <div class="pb-log-wrap">
                                <textarea id="pb_log_area" readonly="readonly" wrap="off" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false">暂无运行日志</textarea>
                            </div>

                            <div class="pb-footer">
                                <span data-i18n="footer_repo">项目仓库:</span> <a href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO" target="_blank" rel="noopener noreferrer">Rabbit-Spec/Portal-High-Bitrate-ASUSGO</a>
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
