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
    display: inline-flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 6px;
    font-size: 16px;
    font-weight: bold;
    color: #f0f4f8;
}
.pb-gh-ver,
.pb-gh-ver:link,
.pb-gh-ver:visited,
.pb-gh-ver:hover,
.pb-gh-ver:active {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 2px 6px;
    border-radius: 6px;
    color: inherit !important;
    text-decoration: none !important;
    font-size: 13px;
    font-weight: 600;
    line-height: 1.2;
    transition: background-color 0.15s ease;
}
.pb-gh-ver:hover {
    background: rgba(125, 125, 125, 0.18);
}
.pb-gh-ver svg {
    width: 16px;
    height: 16px;
    flex-shrink: 0;
    fill: currentColor;
    opacity: 0.65;
    transition: opacity 0.15s ease;
}
.pb-gh-ver:hover svg {
    opacity: 1;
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
/* 连接诊断弹窗（深色默认 + .pb-light 浅色自适应） */
.pb-diag-overlay {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(8, 12, 16, 0.72);
    z-index: 9999;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 12px;
    box-sizing: border-box;
}
.pb-diag-overlay.pb-hidden {
    display: none !important;
}
.pb-diag-dialog {
    width: 100%;
    max-width: 720px;
    max-height: calc(100vh - 24px);
    overflow-y: auto;
    background: #1f282e;
    color: #e6eef4;
    border: 1px solid rgba(255,255,255,0.16);
    border-radius: 6px;
    box-shadow: 0 12px 36px rgba(0,0,0,0.48);
    padding: 14px 16px;
    box-sizing: border-box;
    font-size: 12px;
    line-height: 1.45;
}
.pb-diag-dialog.pb-light {
    background: #ffffff;
    color: #1e293b;
    border-color: #cbd5e1;
    box-shadow: 0 12px 32px rgba(15,23,42,0.18);
}
.pb-diag-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 8px;
    border-bottom: 1px solid rgba(255,255,255,0.1);
}
.pb-diag-dialog.pb-light .pb-diag-head {
    border-bottom-color: #e2e8f0;
}
.pb-diag-title {
    font-size: 15px;
    font-weight: 700;
}
.pb-diag-close {
    background: transparent;
    border: 1px solid rgba(255,255,255,0.2);
    color: inherit;
    border-radius: 4px;
    width: 26px;
    height: 26px;
    line-height: 22px;
    text-align: center;
    font-size: 16px;
    cursor: pointer;
    padding: 0;
}
.pb-diag-dialog.pb-light .pb-diag-close {
    border-color: #cbd5e1;
}
.pb-diag-dirty {
    margin-top: 8px;
    padding: 6px 10px;
    border-radius: 4px;
    background: rgba(245,158,11,0.16);
    border: 1px solid rgba(245,158,11,0.42);
    color: #fde68a;
    font-size: 12px;
}
.pb-diag-dialog.pb-light .pb-diag-dirty {
    background: #fef3c7;
    border-color: #f59e0b;
    color: #92400e;
}
.pb-diag-section {
    margin-top: 12px;
    padding-top: 10px;
    border-top: 1px solid rgba(255,255,255,0.08);
}
.pb-diag-section:first-of-type {
    border-top: none;
    padding-top: 0;
}
.pb-diag-dialog.pb-light .pb-diag-section {
    border-top-color: #e2e8f0;
}
.pb-diag-sec-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    margin-bottom: 8px;
}
.pb-diag-sec-title {
    font-size: 13px;
    font-weight: 700;
}
.pb-diag-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 8px;
}
.pb-diag-card {
    background: rgba(0,0,0,0.2);
    border: 1px solid rgba(255,255,255,0.1);
    border-radius: 4px;
    padding: 8px 10px;
    min-width: 0;
}
.pb-diag-dialog.pb-light .pb-diag-card {
    background: #f8fafc;
    border-color: #e2e8f0;
}
.pb-diag-card-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 6px;
}
.pb-diag-card-name {
    font-weight: 600;
    color: #d8e4ed;
}
.pb-diag-dialog.pb-light .pb-diag-card-name {
    color: #0f172a;
}
.pb-diag-dot {
    font-size: 11px;
    font-weight: 700;
    padding: 1px 6px;
    border-radius: 10px;
    white-space: nowrap;
}
.pb-diag-st-pass { background: rgba(16,185,129,0.2); color: #6ee7b7; }
.pb-diag-st-warn { background: rgba(245,158,11,0.2); color: #fcd34d; }
.pb-diag-st-fail { background: rgba(239,68,68,0.2); color: #fca5a5; }
.pb-diag-st-wait { background: rgba(148,163,184,0.2); color: #cbd5e1; }
.pb-diag-dialog.pb-light .pb-diag-st-pass { background: #dcfce7; color: #166534; }
.pb-diag-dialog.pb-light .pb-diag-st-warn { background: #fef3c7; color: #92400e; }
.pb-diag-dialog.pb-light .pb-diag-st-fail { background: #fee2e2; color: #991b1b; }
.pb-diag-dialog.pb-light .pb-diag-st-wait { background: #e2e8f0; color: #475569; }
.pb-diag-card-sum {
    margin-top: 3px;
    font-size: 12px;
    color: #9fb3c8;
    word-break: break-word;
}
.pb-diag-dialog.pb-light .pb-diag-card-sum {
    color: #475569;
}
.pb-diag-card-det {
    margin-top: 2px;
    font-size: 11px;
    color: #7c93a8;
    word-break: break-word;
}
.pb-diag-dialog.pb-light .pb-diag-card-det {
    color: #64748b;
}
.pb-diag-guide {
    font-size: 12px;
    color: #b8c7d4;
    margin-bottom: 6px;
}
.pb-diag-dialog.pb-light .pb-diag-guide {
    color: #475569;
}
.pb-diag-note {
    margin-bottom: 8px;
    padding: 5px 8px;
    border-radius: 4px;
    background: rgba(56,189,248,0.14);
    border: 1px solid rgba(56,189,248,0.35);
    color: #bae6fd;
    font-size: 12px;
}
.pb-diag-dialog.pb-light .pb-diag-note {
    background: #e0f2fe;
    border-color: #38bdf8;
    color: #075985;
}
.pb-diag-progress-wrap {
    display: flex;
    align-items: center;
    gap: 8px;
    margin: 6px 0 8px;
}
.pb-diag-progress-bar {
    flex: 1;
    height: 6px;
    border-radius: 3px;
    background: rgba(255,255,255,0.12);
    overflow: hidden;
}
.pb-diag-dialog.pb-light .pb-diag-progress-bar {
    background: #e2e8f0;
}
.pb-diag-progress-fill {
    height: 100%;
    width: 0%;
    background: #00b4d8;
    transition: width 0.35s linear;
}
.pb-diag-progress-txt {
    font-size: 11px;
    color: #9fb3c8;
    min-width: 44px;
    text-align: right;
    font-variant-numeric: tabular-nums;
}
.pb-diag-steps {
    display: grid;
    grid-template-columns: repeat(6, minmax(0, 1fr));
    gap: 6px;
    margin: 8px 0;
}
.pb-diag-step {
    background: rgba(0,0,0,0.2);
    border: 1px solid rgba(255,255,255,0.1);
    border-radius: 4px;
    padding: 6px 4px;
    text-align: center;
}
.pb-diag-dialog.pb-light .pb-diag-step {
    background: #f8fafc;
    border-color: #e2e8f0;
}
.pb-diag-step-lbl {
    font-size: 11px;
    color: #9fb3c8;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}
.pb-diag-dialog.pb-light .pb-diag-step-lbl {
    color: #475569;
}
.pb-diag-step-val {
    margin-top: 3px;
    font-size: 12px;
    font-weight: 700;
    color: #cbd5e1;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}
.pb-diag-dialog.pb-light .pb-diag-step-val {
    color: #1e293b;
}
.pb-diag-step.is-pass { border-color: rgba(16,185,129,0.55); background: rgba(16,185,129,0.12); }
.pb-diag-step.is-pass .pb-diag-step-val { color: #6ee7b7; }
.pb-diag-step.is-warn { border-color: rgba(245,158,11,0.55); background: rgba(245,158,11,0.12); }
.pb-diag-step.is-warn .pb-diag-step-val { color: #fcd34d; }
.pb-diag-step.is-fail { border-color: rgba(239,68,68,0.65); background: rgba(239,68,68,0.14); }
.pb-diag-step.is-fail .pb-diag-step-val { color: #fca5a5; }
.pb-diag-dialog.pb-light .pb-diag-step.is-pass { border-color: #10b981; background: #ecfdf5; }
.pb-diag-dialog.pb-light .pb-diag-step.is-pass .pb-diag-step-val { color: #047857; }
.pb-diag-dialog.pb-light .pb-diag-step.is-warn { border-color: #f59e0b; background: #fffbeb; }
.pb-diag-dialog.pb-light .pb-diag-step.is-warn .pb-diag-step-val { color: #b45309; }
.pb-diag-dialog.pb-light .pb-diag-step.is-fail { border-color: #ef4444; background: #fef2f2; }
.pb-diag-dialog.pb-light .pb-diag-step.is-fail .pb-diag-step-val { color: #b91c1c; }
.pb-diag-verdict {
    margin-top: 8px;
    padding: 8px 10px;
    border-radius: 4px;
    border: 1px solid transparent;
    font-size: 12px;
}
.pb-diag-verdict-pass { background: rgba(16,185,129,0.15); border-color: rgba(16,185,129,0.45); color: #a7f3d0; }
.pb-diag-verdict-warn { background: rgba(245,158,11,0.15); border-color: rgba(245,158,11,0.45); color: #fde68a; }
.pb-diag-verdict-fail { background: rgba(239,68,68,0.16); border-color: rgba(239,68,68,0.5); color: #fecaca; }
.pb-diag-dialog.pb-light .pb-diag-verdict-pass { background: #ecfdf5; border-color: #10b981; color: #065f46; }
.pb-diag-dialog.pb-light .pb-diag-verdict-warn { background: #fffbeb; border-color: #f59e0b; color: #92400e; }
.pb-diag-dialog.pb-light .pb-diag-verdict-fail { background: #fef2f2; border-color: #ef4444; color: #991b1b; }
.pb-diag-verdict-title { font-weight: 700; margin-bottom: 3px; }
.pb-diag-verdict-actions { margin-top: 6px; display: flex; gap: 6px; flex-wrap: wrap; }
.pb-diag-foot {
    margin-top: 12px;
    padding-top: 10px;
    border-top: 1px solid rgba(255,255,255,0.1);
    display: flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
}
.pb-diag-dialog.pb-light .pb-diag-foot {
    border-top-color: #e2e8f0;
}
.pb-diag-mask-tip {
    font-size: 11px;
    color: #8b9bad;
}
.pb-diag-dialog.pb-light .pb-diag-mask-tip {
    color: #64748b;
}
@media (max-width: 600px) {
    .pb-diag-grid { grid-template-columns: 1fr; }
    .pb-diag-steps { grid-template-columns: repeat(3, minmax(0, 1fr)); }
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
        msg_req_fail: "请求失败",
        btn_conn_diag: "连接诊断",
        diag_title: "连接诊断",
        diag_sec_env: "基础环境检查",
        diag_btn_recheck: "重新检查",
        diag_sec_trace: "连接过程诊断",
        diag_btn_start: "开始诊断",
        diag_btn_stop: "停止诊断",
        diag_guide: "点击开始后，请在 PS Portal 断开并重新连接一次 PS5。",
        diag_streaming_block: "当前正在串流，请先断开 PS Portal 再开始诊断。",
        diag_cooldown_tip: "引擎冷却中，请约 {s} 秒后再试。",
        diag_dirty_tip: "检测到页面有未保存修改；诊断基于当前已保存配置执行。",
        diag_btn_copy: "复制诊断信息",
        diag_mask_tip: "已自动隐藏公网 IP。",
        diag_checking: "正在检查...",
        diag_check_fail: "基础检查请求失败，请稍后重试。",
        diag_wait_handshake: "正在等待 PS Portal 发起连接...",
        diag_starting: "正在启动诊断会话...",
        diag_start_fail: "无法启动诊断：{r}",
        diag_copied: "已复制到剪贴板",
        diag_copy_fail: "复制失败，请手动导出调试报告",
        diag_btn_enable_dbg: "开启调试日志并重启引擎",
        diag_item_route_topology: "路由与网段拓扑",
        diag_item_host_guard: "护栏与硬件加速",
        diag_item_ps5_probe: "PS5 远程游玩验活",
        diag_item_portal_mac: "Portal 与 MAC 校验",
        diag_item_gro_mtu: "网卡 GRO/LRO 与 MTU",
        diag_item_ipv6_warn: "IPv6 双栈预警",
        diag_st_pass: "正常",
        diag_st_warn: "注意",
        diag_st_fail: "异常",
        diag_st_wait: "待检",
        step_discover: "发现设备",
        step_redirect: "流量引导",
        step_connect: "建立连接",
        step_negotiate: "码率协商",
        step_patch: "写入码率",
        step_stream: "开始串流",
        val_pkts: "{n} 包",
        val_patched: "已写入",
        val_active: "已生效",
        val_direct: "已直连",
        val_ended: "已结束",
        val_l3_bypass: "三层直通",
        val_miss: "未命中",
        val_drop: "中断",
        val_timeout: "超时"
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
        msg_req_fail: "Request failed",
        btn_conn_diag: "Connection Diagnostics",
        diag_title: "Connection Diagnostics",
        diag_sec_env: "Environment Check",
        diag_btn_recheck: "Re-check",
        diag_sec_trace: "Connection Trace",
        diag_btn_start: "Start",
        diag_btn_stop: "Stop",
        diag_guide: "After starting, disconnect and reconnect PS Portal once to trace the handshake.",
        diag_streaming_block: "Streaming is active; disconnect PS Portal before starting diagnostics.",
        diag_cooldown_tip: "Engine is cooling down; retry in ~{s}s.",
        diag_dirty_tip: "Unsaved changes detected; diagnostics run against the currently saved configuration.",
        diag_btn_copy: "Copy Diagnostic Info",
        diag_mask_tip: "Public IPs are automatically masked.",
        diag_checking: "Checking...",
        diag_check_fail: "Environment check request failed. Please retry.",
        diag_wait_handshake: "Waiting for PS Portal to initiate connection...",
        diag_starting: "Starting diagnostic trace...",
        diag_start_fail: "Failed to start diagnostics: {r}",
        diag_copied: "Copied to clipboard",
        diag_copy_fail: "Copy failed; use Export Diag Report instead",
        diag_btn_enable_dbg: "Enable Debug & Restart",
        diag_item_route_topology: "Route & Subnet",
        diag_item_host_guard: "Guard & HW Offload",
        diag_item_ps5_probe: "PS5 Remote Play Probe",
        diag_item_portal_mac: "Portal & MAC Check",
        diag_item_gro_mtu: "NIC GRO/LRO & MTU",
        diag_item_ipv6_warn: "IPv6 Dual-Stack",
        diag_st_pass: "Pass",
        diag_st_warn: "Warn",
        diag_st_fail: "Fail",
        diag_st_wait: "Wait",
        step_discover: "Discover",
        step_redirect: "Redirect",
        step_connect: "Connect",
        step_negotiate: "Negotiate",
        step_patch: "Patch",
        step_stream: "Stream",
        val_pkts: "{n} pkts",
        val_patched: "Patched",
        val_active: "Active",
        val_direct: "Direct",
        val_ended: "Ended",
        val_l3_bypass: "L3 Bypass",
        val_miss: "Miss",
        val_drop: "Dropped",
        val_timeout: "Timeout"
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
    if (pbDiagOpen) {
        if (pbDiagLastEv || pbDiagTimedOut) {
            var reEval = evaluateDiagFunnel(pbDiagLastEv, pbDiagTimedOut);
            pbDiagSteps = reEval.steps;
            if (reEval.verdict && pbDiagVerdict && pbDiagVerdict.code === reEval.verdict.code) {
                pbDiagVerdict = reEval.verdict;
            }
        }
        renderDiagStatic();
        renderDiagStepsAndVerdict();
        syncDiagStreamingUi();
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
    $(".pb-diag-dialog").toggleClass("pb-light", pbIsLight);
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
    syncDiagStreamingUi(state, eng);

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
        if (pbDiagRunning) {
            schedulePoll();
            return;
        }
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

var pbDiagOpen = false;
var pbDiagRunning = false;
var pbDiagStarting = false;
var pbDiagTimedOut = false;
var pbDiagStaticLoading = false;
var pbDiagStaticData = null;
var pbDiagStartedTs = 0;
var pbDiagStartMs = 0;
var pbDiagDeadlineMs = 0;
var pbDiagMaxDeadlineMs = 0;
var pbDiagPollTimer = null;
var pbDiagTickTimer = null;
var pbDiagLastEv = null;
var pbDiagVerdict = null;
var pbDiagSteps = null;
var pbDiagLastReport = "";
var pbDiagTempStarted = false;

function resetDiagTraceState() {
    pbDiagLastEv = null;
    pbDiagVerdict = null;
    pbDiagTimedOut = false;
    pbDiagSteps = [
        { key: "discover", status: "pending", val: "-" },
        { key: "redirect", status: "pending", val: "-" },
        { key: "connect", status: "pending", val: "-" },
        { key: "negotiate", status: "pending", val: "-" },
        { key: "patch", status: "pending", val: "-" },
        { key: "stream", status: "pending", val: "-" }
    ];
}
resetDiagTraceState();

function maskPublicIps(text) {
    if (!text) return "";
    var s = String(text);
    // 1. 替换公网 IPv4（保留 RFC1918 私网、100.64/10、127/8、169.254/16、0.0.0.0）
    s = s.replace(/\b(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})\b/g, function(m, a, b, c, d) {
        var n1 = parseInt(a, 10), n2 = parseInt(b, 10), n3 = parseInt(c, 10), n4 = parseInt(d, 10);
        if (n1 > 255 || n2 > 255 || n3 > 255 || n4 > 255) return m;
        if (n1 === 10) return m;
        if (n1 === 172 && n2 >= 16 && n2 <= 31) return m;
        if (n1 === 192 && n2 === 168) return m;
        if (n1 === 100 && n2 >= 64 && n2 <= 127) return m;
        if (n1 === 127) return m;
        if (n1 === 169 && n2 === 254) return m;
        if (n1 === 0 && n2 === 0 && n3 === 0 && n4 === 0) return m;
        if (n1 >= 224) return m;
        return "<PUBLIC_IP>";
    });
    // 2. 替换公网单播 IPv6（先排除 6 段 2 位十六进制 MAC 与时间戳，保留 fe80:: / fc00::/7 / ::1 / ::）
    s = s.replace(/(^|[^0-9A-Fa-f:])((?:[0-9A-Fa-f]{1,4}:){2,7}[0-9A-Fa-f]{1,4}|(?:[0-9A-Fa-f]{1,4}:){1,7}:|:(?::[0-9A-Fa-f]{1,4}){1,7}|(?:[0-9A-Fa-f]{1,4}:){1,6}:[0-9A-Fa-f]{1,4}(?::[0-9A-Fa-f]{1,4}){0,4})(?=$|[^0-9A-Fa-f:])/g, function(full, prefix, addr) {
        var low = addr.toLowerCase();
        if (/^[0-9a-f]{2}(?::[0-9a-f]{2}){5}$/.test(low)) return full;
        if (/^\d{1,2}:\d{2}:\d{2}$/.test(low)) return full;
        if (low === "::1" || low === "::") return full;
        if (/^fe[89ab][0-9a-f]?:/.test(low)) return full;
        if (/^f[cd][0-9a-f]{0,2}:/.test(low)) return full;
        if (low.indexOf("::") === -1 && low.split(":").length < 8) return full;
        var parts = low.split(":");
        var valid = false;
        for (var i = 0; i < parts.length; i++) {
            if (parts[i].length > 0 && parts[i].length <= 4) { valid = true; break; }
        }
        if (!valid) return full;
        return prefix + "<PUBLIC_IPv6>";
    });
    return s;
}

function fmtPkts(n) {
    var num = Number(n) || 0;
    return (num > 0) ? t("val_pkts").replace("{n}", num) : "-";
}

function evaluateDiagFunnel(ev, timedOut) {
    var steps = [
        { key: "discover", status: "pending", val: "-" },
        { key: "redirect", status: "pending", val: "-" },
        { key: "connect", status: "pending", val: "-" },
        { key: "negotiate", status: "pending", val: "-" },
        { key: "patch", status: "pending", val: "-" },
        { key: "stream", status: "pending", val: "-" }
    ];
    if (!ev) {
        if (timedOut) {
            steps[0].status = "fail";
            steps[0].val = t("val_timeout");
            return {
                steps: steps,
                verdict: {
                    level: "fail",
                    code: "no_traffic",
                    title_zh: "未检测到连接流量",
                    title_en: "No connection traffic detected",
                    detail_zh: "诊断超时仍未收到 Portal 发起的连接事件。请确认已在 PS Portal 断开并重连一次 PS5，且网卡选对、未开启 AP 隔离/访客网络隔离。",
                    detail_en: "Timed out without any handshake event. Disconnect and reconnect PS Portal once, verify the selected bridge interface, and ensure AP/guest isolation is disabled."
                }
            };
        }
        return { steps: steps, verdict: null };
    }

    var mode = String(ev.mode || "direct");
    var phase = String(ev.phase || "");
    var result = String(ev.result || "");
    var elapsed = Number(ev.elapsed) || 0;
    var bcast = Number(ev.bcast9302) || 0;
    var arpWho = Number(ev.arp_who_has) || 0;
    var arpRep = Number(ev.arp_reply) || 0;
    var fwdOut = Number(ev.fwd_out) || 0;
    var tcp9295 = Number(ev.tcp9295) || 0;
    var udp9296 = Number(ev.udp9296) || 0;
    var udpLarge = Number(ev.udp9296_large) || 0;
    var patched = Number(ev.patched) || 0;
    var streamOut = Number(ev.stream_out) || 0;
    var streamIn = Number(ev.stream_in) || 0;
    var ipv6Rp = Number(ev.ipv6_rp) || 0;
    var writeErr = Number(ev.write_err) || 0;
    var lastErrno = Number(ev.last_errno) || 0;
    var truncDrops = Number(ev.trunc_drops) || 0;
    var hasPs5Mac = Number(ev.has_ps5_mac) || 0;
    var hasPortalMac = Number(ev.has_portal_mac) || 0;
    var ps5Alive = Number(ev.ps5_alive) || 0;

    // L3 三层模式专属映射（不走二层 ARP 与 TCP/9295）
    if (mode === "l3") {
        if (phase === "l3_active" && patched > 0) {
            steps[0] = { key: "discover", status: "pass", val: t("val_l3_bypass") };
            steps[1] = { key: "redirect", status: "pass", val: t("val_l3_bypass") };
            steps[2] = { key: "connect", status: "pass", val: t("val_l3_bypass") };
            steps[3] = { key: "negotiate", status: "pass", val: fmtPkts(udp9296 || patched) };
            steps[4] = { key: "patch", status: "pass", val: t("val_patched") };
            steps[5] = { key: "stream", status: "pass", val: t("val_active") };
            return {
                steps: steps,
                verdict: {
                    level: "pass",
                    code: "ok_enhanced",
                    title_zh: "高码率已生效（三层 L3 模式）",
                    title_en: "High-bitrate active (L3 NFQUEUE)",
                    detail_zh: "跨网段三层模式已成功拦截并改写 UDP/9296 握手码率，全链路正常。",
                    detail_en: "Cross-subnet L3 mode intercepted and patched UDP/9296 handshake successfully."
                }
            };
        }
        if (phase === "l3_miss") {
            steps[0] = { key: "discover", status: "pass", val: t("val_l3_bypass") };
            steps[1] = { key: "redirect", status: "pass", val: t("val_l3_bypass") };
            steps[2] = { key: "connect", status: "pass", val: t("val_l3_bypass") };
            steps[3] = { key: "negotiate", status: udp9296 > 0 ? "pass" : "warn", val: fmtPkts(udp9296) };
            steps[4] = { key: "patch", status: "fail", val: t("val_miss") };
            return {
                steps: steps,
                verdict: {
                    level: "fail",
                    code: "launchspec_miss",
                    title_zh: "L3 模式捕获到握手但未命中码率字段",
                    title_en: "L3 captured handshake but missed bitrate field",
                    detail_zh: "可能原因：接口 GRO 合包导致帧结构不匹配，或索尼固件调整了握手布局。建议开启调试日志并复制诊断信息反馈。",
                    detail_en: "Likely caused by GRO/LRO coalescing or a firmware layout change. Enable Debug Logging and copy diagnostics to report."
                }
            };
        }
        if (phase === "stream_end") {
            steps[0] = { key: "discover", status: "pass", val: t("val_l3_bypass") };
            steps[1] = { key: "redirect", status: "pass", val: t("val_l3_bypass") };
            steps[2] = { key: "connect", status: "pass", val: t("val_l3_bypass") };
            steps[3] = { key: "negotiate", status: udp9296 > 0 ? "pass" : "warn", val: fmtPkts(udp9296) };
            steps[4] = { key: "patch", status: patched > 0 ? "pass" : "warn", val: patched > 0 ? t("val_patched") : "-" };
            steps[5] = { key: "stream", status: patched > 0 ? "pass" : "warn", val: t("val_ended") };
            return {
                steps: steps,
                verdict: {
                    level: patched > 0 ? "pass" : "warn",
                    code: patched > 0 ? "ok_enhanced" : "stream_ended",
                    title_zh: patched > 0 ? "高码率串流已结束（三层 L3 模式）" : "三层连接已结束（未写入码率）",
                    title_en: patched > 0 ? "L3 high-bitrate session ended" : "L3 session ended without patch",
                    detail_zh: patched > 0 ? "本轮串流已完成高码率写入并正常结束。" : "本轮未命中码率字段，可重试一次或导出调试日志。",
                    detail_en: patched > 0 ? "Bitrate patch succeeded during this L3 session." : "Bitrate field was not patched; retry or export logs."
                }
            };
        }
        if (timedOut) {
            steps[3].status = "fail";
            steps[3].val = t("val_timeout");
            return {
                steps: steps,
                verdict: {
                    level: "fail",
                    code: "no_traffic",
                    title_zh: "三层模式未捕获到 UDP/9296 握手",
                    title_en: "L3 mode captured no UDP/9296 handshake",
                    detail_zh: "请确认已断开并重连 PS Portal，且跨网段流量确实经过本路由器转发。",
                    detail_en: "Ensure PS Portal reconnected and cross-subnet traffic traverses this router."
                }
            };
        }
        return { steps: steps, verdict: null };
    }

    // L2 6 步填充
    var discPkts = bcast + arpWho + arpRep;
    if (discPkts > 0 || hasPs5Mac || hasPortalMac) {
        steps[0].status = (discPkts > 0) ? "pass" : "warn";
        steps[0].val = (discPkts > 0) ? fmtPkts(discPkts) : "-";
    }
    if (fwdOut > 0) {
        steps[1].status = "pass";
        steps[1].val = fmtPkts(fwdOut);
    }
    if (tcp9295 > 0) {
        steps[2].status = "pass";
        steps[2].val = fmtPkts(tcp9295);
    }
    if (udp9296 > 0) {
        steps[3].status = "pass";
        steps[3].val = fmtPkts(udp9296);
    }
    if (patched > 0) {
        steps[4].status = "pass";
        steps[4].val = t("val_patched");
    }
    if (result === "direct_released") {
        steps[5].status = "pass";
        steps[5].val = t("val_direct");
    } else if (result === "streaming") {
        steps[5].status = "pass";
        steps[5].val = t("val_active");
    } else if (phase === "stream_end") {
        steps[5].status = (patched > 0) ? "pass" : "warn";
        steps[5].val = t("val_ended");
    }

    // burst_progress 仅更新 6 步格子，绝不提前弹出红色故障卡
    if (phase === "burst_progress" && !timedOut) {
        return { steps: steps, verdict: null };
    }

    // 短路决策树（按优先级从上到下）
    if (phase === "preflight_timeout") {
        steps[0].status = "fail";
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "preflight_timeout",
                title_zh: "预检超时：未能确认设备在线",
                title_en: "Preflight timeout: devices not confirmed online",
                detail_zh: "ps5_alive=" + ps5Alive + "，已识别 PS5 MAC=" + hasPs5Mac + " / Portal MAC=" + hasPortalMac + "。请确认 PS5 开启待机联网且 Portal 已连接正确 Wi-Fi。",
                detail_en: "ps5_alive=" + ps5Alive + ", PS5 MAC=" + hasPs5Mac + " / Portal MAC=" + hasPortalMac + ". Verify PS5 standby network and Portal Wi-Fi."
            }
        };
    }
    if (result === "already_streaming") {
        return {
            steps: steps,
            verdict: {
                level: "warn",
                code: "already_streaming",
                title_zh: "检测到已有串流在运行",
                title_en: "Active streaming session detected",
                detail_zh: "请先在 PS Portal 断开当前串流，等待数秒后重新连接一次再诊断。",
                detail_en: "Disconnect the active PS Portal session first, wait a few seconds, and reconnect to trace."
            }
        };
    }
    // P1: gro_emsgsize
    if ((writeErr > 0 && lastErrno === 90) || truncDrops > 0) {
        steps[4].status = "fail";
        steps[4].val = t("val_drop");
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "gro_emsgsize",
                title_zh: "P1 网卡合包导致超大帧丢弃 (EMSGSIZE)",
                title_en: "P1 Oversized frame dropped (GRO / EMSGSIZE)",
                detail_zh: "检测到写帧 EMSGSIZE 或截断丢包（write_err=" + writeErr + ", trunc_drops=" + truncDrops + "）。请关闭接口 GRO/LRO 或检查 MTU 设置。",
                detail_en: "Detected EMSGSIZE or truncation drops (write_err=" + writeErr + ", trunc_drops=" + truncDrops + "). Disable GRO/LRO or check MTU."
            }
        };
    }
    // P2: ipv6_bypass
    if (ipv6Rp > 0 && fwdOut === 0) {
        steps[1].status = "fail";
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "ipv6_bypass",
                title_zh: "P2 IPv6 直连绕过引擎",
                title_en: "P2 IPv6 traffic bypassed IPv4 engine",
                detail_zh: "检测到 IPv6 串流握手但无 IPv4 引导流量。请在路由器关闭 LAN IPv6 或在 PS5 中关闭 IPv6 后重试。",
                detail_en: "IPv6 Remote Play traffic seen without IPv4 redirection. Disable LAN IPv6 or IPv6 on PS5 and retry."
            }
        };
    }
    // P3: no_traffic
    if (bcast === 0 && arpWho === 0 && arpRep === 0 && fwdOut === 0 && tcp9295 === 0 && udp9296 === 0 && patched === 0 && streamOut === 0 && streamIn === 0) {
        steps[0].status = "fail";
        steps[0].val = timedOut ? t("val_timeout") : "-";
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "no_traffic",
                title_zh: "P3 未捕获到 Portal 任何流量",
                title_en: "P3 No Portal traffic captured",
                detail_zh: "可能原因：监听网桥选错、开启了 AP/访客隔离，或 Portal 实际走公网云中继连接。",
                detail_en: "Possible causes: wrong bridge interface, AP/guest isolation enabled, or Portal connected via cloud relay."
            }
        };
    }
    // P4: arp_blocked
    if ((arpWho > 0 || arpRep > 0 || bcast > 0) && fwdOut === 0 && tcp9295 === 0 && udp9296 === 0 && patched === 0) {
        steps[1].status = "fail";
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "arp_blocked",
                title_zh: "P4 副路由/交换机拦截了 ARP 引导",
                title_en: "P4 ARP steering blocked by AP or switch",
                detail_zh: "Portal 在线但握手流量未到达本路由器。请关闭副路由/AiMesh 节点或交换机的 ARP 防护与无线隔离，或将 Portal 直连本路由器。",
                detail_en: "Portal is visible, but handshake frames never reached this router. Disable ARP protection/isolation on secondary APs or switches."
            }
        };
    }
    // P5: auth_or_proxy_blocked
    if (tcp9295 > 0 && udp9296 === 0) {
        steps[3].status = "fail";
        steps[3].val = timedOut ? t("val_timeout") : "-";
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "auth_or_proxy_blocked",
                title_zh: "P5 已建立控制连接但未进入 UDP/9296",
                title_en: "P5 TCP/9295 connected but no UDP/9296 handshake",
                detail_zh: "多为 PSN 鉴权异常，或路由器科学上网插件（Merlin Clash / FancySS 等 Fake-IP 或透明代理）劫持了索尼接口，请将 PS5 与 Portal 设为直连放行。",
                detail_en: "Usually caused by PSN auth failure or transparent proxy/Fake-IP plugins intercepting Sony endpoints. Bypass PS5 and Portal from proxy."
            }
        };
    }
    // P6: launchspec_miss
    if ((udpLarge > 0 && patched === 0) || result === "firmware") {
        var missStr = String(ev.miss || "");
        var lenMatch = missStr.match(/len=(\d+)/);
        var isGroMiss = (missStr.indexOf("len_mismatch") !== -1 && lenMatch && parseInt(lenMatch[1], 10) > 1500);
        var missSuffixZh = missStr ? "（" + missStr + "）" : "";
        var missSuffixEn = missStr ? " (" + missStr + ")" : "";
        steps[4].status = "fail";
        steps[4].val = t("val_miss");
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "launchspec_miss",
                title_zh: "P6 捕获到握手大包但未命中码率字段",
                title_en: "P6 Handshake captured but bitrate field missed",
                detail_zh: isGroMiss
                    ? "检测到 len_mismatch 且帧长大于 1500 字节" + missSuffixZh + "，高度怀疑为 GRO/LRO 合包导致；若确认已关闭，请复制诊断信息反馈。"
                    : "疑似索尼固件变更了 LaunchSpec 握手布局" + missSuffixZh + "，已安全放行原包直连。请复制诊断信息反馈适配。",
                detail_en: isGroMiss
                    ? "Detected len_mismatch with frame length > 1500 bytes" + missSuffixEn + ", pointing to GRO/LRO coalescing. Copy diagnostics if GRO is already off."
                    : "Sony firmware may have changed the LaunchSpec layout" + missSuffixEn + "; original packets passed through safely. Copy diagnostics to report."
            }
        };
    }
    // P7: early_stream_drop / udp_offload
    if (phase === "stream_end" && elapsed > 0 && elapsed < 6.0) {
        var earlyDrop = (mode === "compat") ? (streamIn === 0) : (streamOut === 0);
        if (earlyDrop) {
            steps[5].status = "fail";
            steps[5].val = t("val_drop");
            return {
                steps: steps,
                verdict: {
                    level: "fail",
                    code: "early_stream_drop",
                    title_zh: "P7 串流启动后不足 6 秒即中断",
                    title_en: "P7 Stream dropped within 6 seconds",
                    detail_zh: "连接刚建立即无有效视频流（elapsed=" + elapsed.toFixed(1) + "s）。建议检查 Wi-Fi 信号、防火墙规则或开启调试日志复测。",
                    detail_en: "Session terminated early without sustained media packets (elapsed=" + elapsed.toFixed(1) + "s). Check Wi-Fi, firewall guards, or retest with debug log."
                }
            };
        }
    }
    if (mode !== "compat" && tcp9295 >= 6 && udp9296 > 0 && udpLarge === 0 && patched === 0) {
        steps[3].status = "warn";
        steps[4].status = "fail";
        steps[4].val = t("val_miss");
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "udp_offload",
                title_zh: "P7 疑似硬件加速提前卸载 UDP/9296 握手",
                title_en: "P7 UDP/9296 likely offloaded by hardware acceleration",
                detail_zh: "已收到控制连接与部分 UDP/9296，但核心大包未经过 CPU。请在路由器后台关闭硬件加速（Flow Cache / Runner / CTF）后重试。",
                detail_en: "Control and small UDP/9296 packets seen, but main handshake bypassed CPU. Disable router hardware acceleration (Flow Cache / Runner / CTF) and retry."
            }
        };
    }
    // P8: ok_enhanced
    if (patched > 0 && (result === "streaming" || result === "direct_released" || phase === "stream_end")) {
        return {
            steps: steps,
            verdict: {
                level: "pass",
                code: "ok_enhanced",
                title_zh: "高码率增强已生效，全链路正常",
                title_en: "High-bitrate boost active; full path OK",
                detail_zh: "已成功完成码率写入并交还连接（模式: " + (mode === "direct" ? "直连" : mode) + "）。",
                detail_en: "Handshake bitrate patched and session handed off cleanly (mode: " + mode + ")."
            }
        };
    }
    if (timedOut) {
        var failIdx = 0;
        if (patched > 0) failIdx = 5;
        else if (udp9296 > 0) failIdx = 4;
        else if (tcp9295 > 0) failIdx = 3;
        else if (fwdOut > 0) failIdx = 2;
        else if (discPkts > 0) failIdx = 1;
        steps[failIdx].status = "fail";
        steps[failIdx].val = t("val_timeout");
        return {
            steps: steps,
            verdict: {
                level: "fail",
                code: "timeout",
                title_zh: "诊断超时：握手未完整结束",
                title_en: "Trace timed out before handshake completed",
                detail_zh: "连接过程停留在「" + t("step_" + steps[failIdx].key) + "」阶段。可开启调试日志复现一次并复制诊断信息排查。",
                detail_en: "Trace stopped at step '" + t("step_" + steps[failIdx].key) + "'. Enable Debug Logging, reproduce, and copy diagnostics."
            }
        };
    }
    return { steps: steps, verdict: null };
}

function renderDiagStatic() {
    var grid = $("#pb_diag_static_grid").empty();
    var order = ["route_topology", "host_guard", "ps5_probe", "portal_mac", "gro_mtu", "ipv6_warn"];
    var byId = {};
    var items = (pbDiagStaticData && pbDiagStaticData.items) ? pbDiagStaticData.items : [];
    for (var i = 0; i < items.length; i++) {
        byId[items[i].id] = items[i];
    }
    for (var j = 0; j < order.length; j++) {
        var id = order[j];
        var it = byId[id];
        var st = it ? it.status : (pbDiagStaticLoading ? "wait" : "wait");
        var stCls = (st === "pass") ? "pb-diag-st-pass" : (st === "warn" ? "pb-diag-st-warn" : (st === "fail" ? "pb-diag-st-fail" : "pb-diag-st-wait"));
        var stTxt = (st === "pass") ? t("diag_st_pass") : (st === "warn" ? t("diag_st_warn") : (st === "fail" ? t("diag_st_fail") : t("diag_st_wait")));
        var sumTxt = it ? ((pbLang === "en") ? (it.summary_en || it.summary_zh) : (it.summary_zh || it.summary_en)) : (pbDiagStaticLoading ? t("diag_checking") : "-");
        var detTxt = it ? ((pbLang === "en") ? (it.detail_en || it.detail_zh) : (it.detail_zh || it.detail_en)) : "";
        var card = $("<div class=\"pb-diag-card\"></div>");
        var top = $("<div class=\"pb-diag-card-top\"></div>");
        top.append($("<span class=\"pb-diag-card-name\"></span>").text(t("diag_item_" + id)));
        top.append($("<span class=\"pb-diag-dot " + stCls + "\"></span>").text(stTxt));
        card.append(top);
        card.append($("<div class=\"pb-diag-card-sum\"></div>").text(sumTxt || "-"));
        if (detTxt) {
            card.append($("<div class=\"pb-diag-card-det\"></div>").text(detTxt));
        }
        grid.append(card);
    }
}

function renderDiagStepsAndVerdict() {
    var box = $("#pb_diag_steps").empty();
    var steps = pbDiagSteps || [];
    for (var i = 0; i < steps.length; i++) {
        var sp = steps[i];
        var cls = (sp.status === "pass") ? " is-pass" : (sp.status === "warn" ? " is-warn" : (sp.status === "fail" ? " is-fail" : ""));
        var el = $("<div class=\"pb-diag-step" + cls + "\"></div>");
        el.append($("<div class=\"pb-diag-step-lbl\"></div>").text(t("step_" + sp.key)));
        el.append($("<div class=\"pb-diag-step-val\"></div>").text(sp.val || "-"));
        box.append(el);
    }
    var vBox = $("#pb_diag_verdict");
    if (!pbDiagVerdict) {
        vBox.addClass("pb-hidden").empty();
        return;
    }
    var v = pbDiagVerdict;
    var vCls = (v.level === "pass") ? "pb-diag-verdict-pass" : (v.level === "warn" ? "pb-diag-verdict-warn" : "pb-diag-verdict-fail");
    vBox.attr("class", "pb-diag-verdict " + vCls).empty();
    vBox.append($("<div class=\"pb-diag-verdict-title\"></div>").text((pbLang === "en") ? (v.title_en || v.title_zh) : (v.title_zh || v.title_en)));
    vBox.append($("<div></div>").text((pbLang === "en") ? (v.detail_en || v.detail_zh) : (v.detail_zh || v.detail_en)));
    if (v.level === "fail") {
        var act = $("<div class=\"pb-diag-verdict-actions\"></div>");
        var rc = $("<button type=\"button\" class=\"pb-btn\"></button>").text(t("diag_btn_recheck")).on("click", function() { runDiagStatic(); });
        act.append(rc);
        if (!$("#portalbitrate_debug").is(":checked")) {
            var db = $("<button type=\"button\" class=\"pb-btn\"></button>").text(t("diag_btn_enable_dbg")).on("click", function() {
                $("#portalbitrate_debug").prop("checked", true);
                updateActionButtons();
                closeConnDiag();
                applyConfig();
            });
            act.append(db);
        }
        vBox.append(act);
    }
}

function syncDiagStreamingUi(stateOpt, engOpt) {
    var data = pbLastStatusData || {};
    var eng = engOpt || data.engine || {};
    var state = stateOpt || (data.running ? (eng.state || "watching") : "stopped");
    var isStreaming = (!!data.running && state === "streaming");
    var btn = $("#pb_diag_btn_trace");
    var tip = $("#pb_diag_state_note");
    $("#pb_diag_dirty_tip").toggleClass("pb-hidden", !isFormDirty());

    if (pbDiagStarting) {
        btn.text(t("diag_starting")).prop("disabled", true).removeClass("pb-btn-primary");
        tip.addClass("pb-hidden").text("");
        return;
    }
    if (pbDiagRunning) {
        btn.text(t("diag_btn_stop")).prop("disabled", false).removeClass("pb-btn-primary");
        tip.addClass("pb-hidden").text("");
        return;
    }
    btn.text(t("diag_btn_start")).addClass("pb-btn-primary");
    if (isStreaming) {
        btn.prop("disabled", true);
        tip.removeClass("pb-hidden").text(t("diag_streaming_block"));
    } else if (eng.detail && String(eng.detail).indexOf("冷却") !== -1) {
        var remM = String(eng.detail).match(/(\d+)\s*s/i);
        var remTxt = remM ? remM[1] : "10";
        btn.prop("disabled", false);
        tip.removeClass("pb-hidden").text(t("diag_cooldown_tip").replace("{s}", remTxt));
    } else {
        btn.prop("disabled", false);
        tip.addClass("pb-hidden").text("");
    }
}

function runDiagStatic() {
    if (pbDiagStaticLoading) return;
    pbDiagStaticLoading = true;
    $("#pb_diag_btn_recheck").prop("disabled", true);
    renderDiagStatic();
    callApi("portalbitrate_status.sh", ["diag_static"], {}, function(resp) {
        if (!resp || resp.result !== "ok") {
            pbDiagStaticLoading = false;
            $("#pb_diag_btn_recheck").prop("disabled", false);
            $("#pb_diag_copy_msg").text(t("diag_check_fail"));
            renderDiagStatic();
            return;
        }
        $.ajax({
            type: "GET",
            url: "/_temp/portalbitrate_diag_static.json?_t=" + Date.now(),
            dataType: "json",
            timeout: 12000,
            cache: false,
            success: function(data) {
                pbDiagStaticLoading = false;
                $("#pb_diag_btn_recheck").prop("disabled", false);
                pbDiagStaticData = data;
                renderDiagStatic();
            },
            error: function() {
                pbDiagStaticLoading = false;
                $("#pb_diag_btn_recheck").prop("disabled", false);
                $("#pb_diag_copy_msg").text(t("diag_check_fail"));
                renderDiagStatic();
            }
        });
    }, function() {
        pbDiagStaticLoading = false;
        $("#pb_diag_btn_recheck").prop("disabled", false);
        $("#pb_diag_copy_msg").text(t("diag_check_fail"));
        renderDiagStatic();
    });
}

function stopDiagTimers() {
    if (pbDiagPollTimer) { clearTimeout(pbDiagPollTimer); pbDiagPollTimer = null; }
    if (pbDiagTickTimer) { clearInterval(pbDiagTickTimer); pbDiagTickTimer = null; }
}

function updateDiagProgressBar() {
    if (!pbDiagRunning || !pbDiagDeadlineMs || !pbDiagStartMs) return;
    var now = Date.now();
    var total = Math.max(1000, pbDiagDeadlineMs - pbDiagStartMs);
    var rem = Math.max(0, pbDiagDeadlineMs - now);
    var pct = Math.min(100, Math.max(0, ((total - rem) / total) * 100));
    $("#pb_diag_progress_fill").css("width", pct.toFixed(1) + "%");
    $("#pb_diag_progress_txt").text(Math.ceil(rem / 1000) + "s");
    if (rem <= 0) {
        finishConnDiag(true);
    }
}

function finishConnDiag(timedOut) {
    if (!pbDiagRunning) return;
    pbDiagRunning = false;
    pbDiagTimedOut = !!timedOut;
    stopDiagTimers();
    if (timedOut && !pbDiagVerdict) {
        var r = evaluateDiagFunnel(pbDiagLastEv, true);
        pbDiagSteps = r.steps;
        pbDiagVerdict = r.verdict;
        renderDiagStepsAndVerdict();
    }
    $("#pb_diag_progress_fill").css("width", timedOut ? "100%" : $("#pb_diag_progress_fill").css("width"));
    $("#pb_diag_progress_txt").text(timedOut ? "0s" : "");
    syncDiagStreamingUi();
    // 若诊断临时拉起了停服引擎，通知后端：已连上串流绝不停服，否则还原 enable
    try {
        callApi("portalbitrate_config.sh", ["diag_stop"], {}, function() {
            refreshStatus();
        }, function() {});
    } catch (e) {}
}

function pollConnDiag() {
    if (!pbDiagRunning) return;
    callApi("portalbitrate_status.sh", ["status"], {}, function(resp) {
        if (!pbDiagRunning) return;
        if (!resp || resp.result !== "ok") {
            pbDiagPollTimer = setTimeout(pollConnDiag, 1500);
            return;
        }
        $.ajax({
            type: "GET",
            url: "/_temp/portalbitrate_status.json?_t=" + Date.now(),
            dataType: "json",
            timeout: 10000,
            cache: false,
            success: function(data) {
                if (!pbDiagRunning) return;
                renderStatus(data);
                var eng = (data && data.engine) || {};
                // 避坑：引擎报错或意外退出时立即中止，绝不空跑 60s 误报无流量
                if (!data.running || eng.state === "error" || eng.state === "out_of_lan") {
                    pbDiagVerdict = {
                        level: "fail",
                        code: eng.state || "engine_stopped",
                        title_zh: "引擎异常退出或未运行",
                        title_en: "Engine exited or stopped unexpectedly",
                        detail_zh: eng.detail || "请检查下方运行日志获取具体错误原因。",
                        detail_en: eng.detail ? translateEngineText(eng.detail) : "Check the runtime log for details."
                    };
                    renderDiagStepsAndVerdict();
                    finishConnDiag(false);
                    return;
                }
                var dg = data.diag;
                if (dg && Number(dg.ts) >= pbDiagStartedTs) {
                    pbDiagLastEv = dg;
                    // 检测到本轮真实活动且剩余 < 20s 时自动顺延至最多 65s
                    var now = Date.now();
                    if (pbDiagDeadlineMs - now < 20000 && pbDiagDeadlineMs < pbDiagMaxDeadlineMs) {
                        pbDiagDeadlineMs = Math.min(pbDiagMaxDeadlineMs, pbDiagDeadlineMs + 20000);
                    }
                    var evalRes = evaluateDiagFunnel(dg, false);
                    pbDiagSteps = evalRes.steps;
                    if (evalRes.verdict) {
                        pbDiagVerdict = evalRes.verdict;
                        renderDiagStepsAndVerdict();
                        finishConnDiag(false);
                        return;
                    }
                    renderDiagStepsAndVerdict();
                }
                pbDiagPollTimer = setTimeout(pollConnDiag, 1500);
            },
            error: function() {
                if (pbDiagRunning) pbDiagPollTimer = setTimeout(pollConnDiag, 1500);
            }
        });
    }, function() {
        if (pbDiagRunning) pbDiagPollTimer = setTimeout(pollConnDiag, 1500);
    });
}

function toggleConnDiag() {
    if (pbDiagStarting) return;
    if (pbDiagRunning) {
        finishConnDiag(false);
        return;
    }
    $("#pb_diag_copy_msg").text("");
    resetDiagTraceState();
    renderDiagStepsAndVerdict();
    $("#pb_diag_progress_wrap").removeClass("pb-hidden");
    $("#pb_diag_progress_fill").css("width", "0%");
    $("#pb_diag_progress_txt").text("60s");
    pbDiagStarting = true;
    $("#pb_diag_btn_trace").prop("disabled", true).text(t("diag_starting"));

    callApi("portalbitrate_config.sh", ["diag_start"], {}, function(resp) {
        if (!resp || resp.result !== "ok") {
            pbDiagStarting = false;
            $("#pb_diag_btn_trace").prop("disabled", false);
            syncDiagStreamingUi();
            pbDiagVerdict = {
                level: "fail",
                code: "start_fail",
                title_zh: t("diag_start_fail").replace("{r}", (resp && resp.result) || t("msg_unknown")),
                title_en: t("diag_start_fail").replace("{r}", (resp && resp.result) || t("msg_unknown")),
                detail_zh: "请确认已保存有效的 PS5 与 Portal IP。",
                detail_en: "Ensure valid PS5 and Portal IPs are saved."
            };
            renderDiagStepsAndVerdict();
            return;
        }
        $.ajax({
            type: "GET",
            url: "/_temp/portalbitrate_diag_ctrl.json?_t=" + Date.now(),
            dataType: "json",
            timeout: 12000,
            cache: false,
            success: function(ctrl) {
                pbDiagStarting = false;
                if (!ctrl || !ctrl.ok) {
                    var reason = (ctrl && ctrl.reason) || t("msg_unknown");
                    pbDiagVerdict = {
                        level: (reason === "already_streaming") ? "warn" : "fail",
                        code: reason,
                        title_zh: (reason === "already_streaming") ? t("diag_streaming_block") : t("diag_start_fail").replace("{r}", reason),
                        title_en: (reason === "already_streaming") ? t("diag_streaming_block") : t("diag_start_fail").replace("{r}", reason),
                        detail_zh: "",
                        detail_en: ""
                    };
                    renderDiagStepsAndVerdict();
                    syncDiagStreamingUi();
                    return;
                }
                pbDiagStartedTs = Number(ctrl.diag_started_ts) || Math.floor(Date.now() / 1000);
                pbDiagTempStarted = !!ctrl.temp_started;
                pbDiagStartMs = Date.now();
                pbDiagDeadlineMs = pbDiagStartMs + 60000;
                pbDiagMaxDeadlineMs = pbDiagStartMs + 80000;
                pbDiagRunning = true;
                syncDiagStreamingUi();
                pbDiagTickTimer = setInterval(updateDiagProgressBar, 500);
                pbDiagPollTimer = setTimeout(pollConnDiag, 1200);
            },
            error: function() {
                pbDiagStarting = false;
                syncDiagStreamingUi();
                $("#pb_diag_copy_msg").text(t("diag_check_fail"));
            }
        });
    }, function() {
        pbDiagStarting = false;
        syncDiagStreamingUi();
        $("#pb_diag_copy_msg").text(t("diag_check_fail"));
    });
}

function openConnDiag() {
    pbDiagOpen = true;
    $(".pb-diag-dialog").toggleClass("pb-light", pbIsLight);
    $("#pb_diag_copy_msg").text("");
    $("#pb_diag_modal").removeClass("pb-hidden");
    renderDiagStepsAndVerdict();
    syncDiagStreamingUi();
    runDiagStatic();
}

function closeConnDiag() {
    try {
        if (pbDiagRunning) {
            finishConnDiag(false);
        }
    } catch (e) {}
    pbDiagOpen = false;
    $("#pb_diag_modal").addClass("pb-hidden");
}

function clearDiagOnConfigChange() {
    if (pbDiagRunning) return;
    if (pbDiagVerdict || pbDiagLastEv) {
        resetDiagTraceState();
        if (pbDiagOpen) {
            renderDiagStepsAndVerdict();
        }
    }
    if (pbDiagOpen) {
        syncDiagStreamingUi();
    }
}

function doCopyText(text, doneCb) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(text).then(function() {
            doneCb(true);
        }, function() {
            fallbackCopy();
        });
        return;
    }
    fallbackCopy();
    function fallbackCopy() {
        try {
            var ta = document.createElement("textarea");
            ta.value = text;
            ta.style.position = "fixed";
            ta.style.left = "-9999px";
            document.body.appendChild(ta);
            ta.select();
            var ok = document.execCommand("copy");
            document.body.removeChild(ta);
            doneCb(!!ok);
        } catch (e) {
            doneCb(false);
        }
    }
}

function copyDiagInfo() {
    var btn = $("#pb_diag_btn_copy").prop("disabled", true);
    var msg = $("#pb_diag_copy_msg").text("");
    function buildSummary(rawBackend) {
        var lines = [];
        lines.push("=== PortalHighBitrate Connection Diagnostics ===");
        lines.push("Time: " + new Date().toISOString());
        if (pbDiagStaticData && pbDiagStaticData.items) {
            lines.push("");
            lines.push("--- Environment Check (6 items) ---");
            for (var i = 0; i < pbDiagStaticData.items.length; i++) {
                var it = pbDiagStaticData.items[i];
                lines.push("[" + it.status.toUpperCase() + "] " + it.id + ": " + (it.summary_zh || "") + " | " + (it.detail_zh || ""));
            }
        }
        lines.push("");
        lines.push("--- Connection Trace ---");
        if (pbDiagVerdict) {
            lines.push("Verdict: [" + pbDiagVerdict.level.toUpperCase() + "] " + (pbDiagVerdict.code || "") + " - " + (pbDiagVerdict.title_zh || ""));
            if (pbDiagVerdict.detail_zh) lines.push("Detail: " + pbDiagVerdict.detail_zh);
        } else {
            lines.push("Verdict: (none)");
        }
        if (pbDiagLastEv) {
            lines.push("diag_funnel: " + JSON.stringify(pbDiagLastEv));
        }
        if (rawBackend) {
            lines.push("");
            lines.push(rawBackend);
        } else if (pbLastStatusData && pbLastStatusData.log) {
            lines.push("");
            lines.push("--- Engine Log (tail) ---");
            lines.push(pbLastStatusData.log);
        }
        return maskPublicIps(lines.join("\n"));
    }

    callApi("portalbitrate_config.sh", ["diag_export"], {}, function(resp) {
        if (!resp || resp.result !== "ok") {
            var fb = buildSummary("");
            doCopyText(fb, function(ok) {
                btn.prop("disabled", false);
                msg.text(ok ? t("diag_copied") : t("diag_copy_fail"));
            });
            return;
        }
        $.ajax({
            type: "GET",
            url: "/_temp/portalbitrate_diag.txt?_t=" + Date.now(),
            dataType: "text",
            timeout: 12000,
            cache: false,
            success: function(text) {
                var full = buildSummary(text || "");
                doCopyText(full, function(ok) {
                    btn.prop("disabled", false);
                    msg.text(ok ? t("diag_copied") : t("diag_copy_fail"));
                });
            },
            error: function() {
                var fb = buildSummary("");
                doCopyText(fb, function(ok) {
                    btn.prop("disabled", false);
                    msg.text(ok ? t("diag_copied") : t("diag_copy_fail"));
                });
            }
        });
    }, function() {
        var fb = buildSummary("");
        doCopyText(fb, function(ok) {
            btn.prop("disabled", false);
            msg.text(ok ? t("diag_copied") : t("diag_copy_fail"));
        });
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
        .on("input change", function() {
            updateActionButtons();
            clearDiagOnConfigChange();
        });
    $("#pb_diag_modal").on("click", function(e) {
        if (e.target === this) closeConnDiag();
    });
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
                                <div class="pb-title">
                                    <span data-i18n="title">PS Portal 串流码率增强</span>
                                    <a class="pb-gh-ver" href="https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO" target="_blank" rel="noopener noreferrer" title="GitHub: Rabbit-Spec/Portal-High-Bitrate-ASUSGO">
                                        <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27.68 0 1.36.09 2 .27 1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.013 8.013 0 0016 8c0-4.42-3.58-8-8-8z"/></svg>
                                        <span id="pb_version"></span>
                                    </a>
                                </div>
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
                                <button type="button" id="pb_btn_conn_diag" class="pb-btn" onclick="openConnDiag();" data-i18n="btn_conn_diag">连接诊断</button>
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
<div id="pb_diag_modal" class="pb-diag-overlay pb-hidden" role="dialog" aria-modal="true">
    <div class="pb-diag-dialog">
        <div class="pb-diag-head">
            <div class="pb-diag-title" data-i18n="diag_title">连接诊断</div>
            <button type="button" class="pb-diag-close" onclick="closeConnDiag();" aria-label="Close">&times;</button>
        </div>
        <div id="pb_diag_dirty_tip" class="pb-diag-dirty pb-hidden" data-i18n="diag_dirty_tip">检测到页面有未保存修改；诊断基于当前已保存配置执行。</div>
        <div class="pb-diag-section">
            <div class="pb-diag-sec-head">
                <div class="pb-diag-sec-title" data-i18n="diag_sec_env">基础环境检查</div>
                <button type="button" id="pb_diag_btn_recheck" class="pb-btn" onclick="runDiagStatic();" data-i18n="diag_btn_recheck">重新检查</button>
            </div>
            <div id="pb_diag_static_grid" class="pb-diag-grid"></div>
        </div>
        <div class="pb-diag-section">
            <div class="pb-diag-sec-head">
                <div class="pb-diag-sec-title" data-i18n="diag_sec_trace">连接过程诊断</div>
                <button type="button" id="pb_diag_btn_trace" class="pb-btn pb-btn-primary" onclick="toggleConnDiag();" data-i18n="diag_btn_start">开始诊断</button>
            </div>
            <div class="pb-diag-guide" data-i18n="diag_guide">点击开始后，请在 PS Portal 断开并重新连接一次 PS5。</div>
            <div id="pb_diag_state_note" class="pb-diag-note pb-hidden"></div>
            <div id="pb_diag_progress_wrap" class="pb-diag-progress-wrap pb-hidden">
                <div class="pb-diag-progress-bar"><div id="pb_diag_progress_fill" class="pb-diag-progress-fill"></div></div>
                <div id="pb_diag_progress_txt" class="pb-diag-progress-txt">60s</div>
            </div>
            <div id="pb_diag_steps" class="pb-diag-steps"></div>
            <div id="pb_diag_verdict" class="pb-diag-verdict pb-hidden"></div>
        </div>
        <div class="pb-diag-foot">
            <button type="button" id="pb_diag_btn_copy" class="pb-btn" onclick="copyDiagInfo();" data-i18n="diag_btn_copy">复制诊断信息</button>
            <span class="pb-diag-mask-tip" data-i18n="diag_mask_tip">已自动隐藏公网 IP。</span>
            <span id="pb_diag_copy_msg" class="pb-msg"></span>
        </div>
    </div>
</div>
</body>
</html>
