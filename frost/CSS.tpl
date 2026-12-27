/*
 * Frost Template - Modern OSCAM WebIf
 * Design system: glass panels, gradient tabs, pill buttons, striped tables
 */

/* ========================================================================
   DESIGN TOKENS
   ======================================================================== */
:root {
	--bg:          #f1f5f9;
	--bg-2:        #e2e8f0;
	--panel:       #ffffff;
	--panel-2:     #f8fafc;
	--panel-3:     #f1f5f9;
	--border:      #cbd5e1;
	--border-soft: rgba(0,0,0,0.06);

	--text:        #1e293b;
	--muted:       #475569;
	--dim:         #64748b;

	--primary:     #2563eb;
	--primary-2:   #3b82f6;
	--primary-d:   #1e40af;
	--cyan:        #0891b2;
	--green:       #10b981;
	--amber:       #d97706;
	--red:         #ef4444;
	--violet:      #7c3aed;

	--r-sm: 6px;
	--r:    10px;
	--r-lg: 14px;

	--shadow-1: 0 1px 2px rgba(0,0,0,0.08);
	--shadow-2: 0 4px 16px -4px rgba(0,0,0,0.12);
	--shadow-3: 0 18px 40px -12px rgba(0,0,0,0.18);
	--glow:    0 0 0 1px rgba(37,99,235,0.25), 0 0 20px -6px rgba(37,99,235,0.35);

	--ease: cubic-bezier(0.4, 0, 0.2, 1);
}

/* ========================================================================
   RESET
   ======================================================================== */
* { margin: 0 !important; padding: 0 !important; }

/* Border-box on layout containers prevents horizontal overflow
   (width:100% + padding would otherwise exceed the viewport) */
#wrapper,
#nice-header,
#content,
#subnav,
#nav,
#main,
#mainmenu,
#footer,
table {
	box-sizing: border-box !important;
}

html, body, * html #wrapper { height: 100%; }

#wrapper {
	position: relative !important;
	min-height: 100% !important;
	background:
		radial-gradient(1200px 500px at 12% -8%, rgba(37,99,235,0.06), transparent 60%),
		radial-gradient(900px 420px at 92% 0%, rgba(8,145,178,0.05), transparent 55%),
		var(--bg) !important;
}

body {
	font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif !important;
	font-size: 12px !important;
	text-align: left !important;
	line-height: 1.45 !important;
	background: var(--bg) !important;
	color: var(--text) !important;
	margin: 0 !important;
	padding: 0 !important;
	-webkit-font-smoothing: antialiased !important;
}

li { list-style: none !important; }

::selection { background: rgba(59,130,246,0.35) !important; color: #fff !important; }

#content {
	padding: 18px 20px 28px !important;
	background: transparent !important;
	overflow-x: auto !important;   /* wide tables scroll inside content, not the page */
}

/* ========================================================================
   LINKS + TOOLTIP (entitlements hidden by default)
   ======================================================================== */
a { text-decoration: none !important; color: var(--primary-2) !important; transition: color .18s var(--ease) !important; }
a:link, a:visited, a:active { color: var(--primary-2) !important; }
a:hover { color: #93c5fd !important; }

a.tooltip, a.tooltip1 { position: relative !important; cursor: default !important; }
a.tooltip span, a.tooltip1 span {
	display: none !important;
	z-index: 99 !important;
	white-space: nowrap !important;
}
a.tooltip1 { color: var(--red) !important; }
a:hover span {
	display: block !important;
	position: absolute !important;
	top: 1.2em !important;
	right: 1em !important;
	padding: 8px 12px !important;
	font-weight: normal !important;
	text-align: left !important;
	background: var(--panel-2) !important;
	border: 1px solid var(--border) !important;
	color: var(--text) !important;
	border-radius: var(--r) !important;
	box-shadow: var(--shadow-3) !important;
	font-size: 11px !important;
	line-height: 1.6 !important;
	z-index: 50 !important;
}
span a { text-align: center !important; }
td.statuscol4 a, td.statuscol9 a, td.statuscol13 a { text-align: center !important; }

/* ========================================================================
   HEADER BAR - glass panel, real OSCam logo, centred brand, live chips
   ======================================================================== */
#nice-header {
	position: relative !important;
	display: grid !important;
	grid-template-columns: minmax(0,1fr) auto minmax(0,1fr) !important;
	align-items: center !important;
	gap: 14px !important;
	padding: 11px 20px !important;
	margin: 14px 20px 16px 20px !important;   /* aligns with #content inset */
	background: var(--bg) !important;
	border: 1px solid rgba(255,255,255,0.6) !important;
	border-radius: var(--r-lg) !important;
	backdrop-filter: blur(14px) saturate(1.15) !important;
	-webkit-backdrop-filter: blur(14px) saturate(1.15) !important;
	box-shadow: 0 8px 32px -8px rgba(37,99,235,0.12), inset 0 1px 0 rgba(255,255,255,0.9) !important;
	box-shadow: var(--shadow-3), inset 0 1px 0 rgba(0,0,0,0.05) !important;
	overflow: hidden !important;
}

/* animated multi-colour accent strip */
#nice-header:before {
	content: "" !important;
	position: absolute !important;
	top: 0 !important; left: 0 !important; right: 0 !important;
	height: 2px !important;
	background: linear-gradient(90deg, var(--primary), var(--cyan), var(--violet), var(--green), var(--primary)) !important;
	background-size: 300% 100% !important;
	opacity: .95 !important;
	animation: niceHdrStripe 9s linear infinite !important;
}
@keyframes niceHdrStripe {
	0%   { background-position: 0% 0; }
	100% { background-position: 300% 0; }
}

/* subtle tech grid overlay */
#nice-header:after {
	content: "" !important;
	position: absolute !important;
	inset: 0 !important;
	background-image:
		linear-gradient(rgba(0,0,0,0.035) 1px, transparent 1px),
		linear-gradient(90deg, rgba(0,0,0,0.035) 1px, transparent 1px) !important;
	background-size: 26px 26px !important;
	pointer-events: none !important;
}

/* ---------------- left cluster ---------------- */
.nice-hdr-left {
	display: flex !important;
	align-items: center !important;
	gap: 12px !important;
	min-width: 0 !important;
	position: relative !important;
	z-index: 2 !important;
}

/* REAL OSCam logo injected by OSCAM via ##LOGO## */
.nice-real-logo {
	display: inline-flex !important;
	align-items: center !important;
	flex: 0 0 auto !important;
	filter: drop-shadow(0 0 10px rgba(59,130,246,0.55)) drop-shadow(0 4px 10px rgba(0,0,0,0.16)) !important;
	transition: transform .25s var(--ease), filter .25s var(--ease) !important;
}
.nice-real-logo:hover {
	transform: scale(1.08) !important;
	filter: drop-shadow(0 0 16px rgba(59,130,246,0.9)) drop-shadow(0 4px 12px rgba(0,0,0,0.16)) !important;
}
A.nice-real-logo { text-decoration: none !important; line-height: 0 !important; }
.nice-real-logo svg {
	display: block !important;
	height: 38px !important;
	width: auto !important;
	max-height: 38px !important;
	min-width: 38px !important;
}

.nice-hdr-sep {
	width: 1px !important;
	height: 30px !important;
	background: linear-gradient(180deg, transparent, var(--border), transparent) !important;
	flex: 0 0 auto !important;
}

.nice-hdr-brand { display: flex !important; flex-direction: column !important; gap: 1px !important; min-width: 0 !important; }
.nice-hdr-title {
	font-size: 17px !important;
	font-weight: 800 !important;
	color: #fff !important;
	letter-spacing: -0.4px !important;
	text-shadow: 0 1px 3px rgba(0,0,0,0.16) !important;
	white-space: nowrap !important;
}
.nice-hdr-sub {
	font-size: 9px !important;
	font-weight: 700 !important;
	letter-spacing: 1.3px !important;
	text-transform: uppercase !important;
	color: var(--primary-2) !important;
	white-space: nowrap !important;
}

/* ---------------- centred brand ---------------- */
.nice-hdr-center {
	display: flex !important;
	flex-direction: column !important;
	align-items: center !important;
	gap: 0 !important;
	position: relative !important;
	z-index: 2 !important;
	padding: 1px 20px !important;
}
.nice-hdr-kicker {
	font-size: 8.5px !important;
	font-weight: 800 !important;
	letter-spacing: 2.6px !important;
	text-transform: uppercase !important;
	color: var(--primary-2) !important;
	white-space: nowrap !important;
	margin-bottom: 1px !important;
	text-shadow: 0 0 12px rgba(96,165,250,0.45) !important;
}
.nice-hdr-center:before {
	content: "" !important;
	position: absolute !important;
	inset: -8px -4px -8px -4px !important;
	background: radial-gradient(ellipse at center, rgba(37,99,235,0.05), transparent 72%) !important;
	border-radius: 999px !important;
}
.nice-hdr-center-title {
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 20px !important;
	font-weight: 800 !important;
	letter-spacing: -0.2px !important;
	line-height: 1.15 !important;
	background: linear-gradient(90deg, #0ea5e9, #7c3aed) !important;
	-webkit-background-clip: text !important;
	background-clip: text !important;
	-webkit-text-fill-color: transparent !important;
	color: transparent !important;
	white-space: nowrap !important;
}
.nice-hdr-center-sub {
	font-size: 8px !important;
	font-weight: 700 !important;
	letter-spacing: 1.6px !important;
	text-transform: uppercase !important;
	color: var(--dim) !important;
	white-space: nowrap !important;
}

/* ---------------- right cluster ---------------- */
.nice-hdr-right {
	display: flex !important;
	align-items: center !important;
	justify-content: flex-end !important;
	gap: 8px !important;
	min-width: 0 !important;
	position: relative !important;
	z-index: 2 !important;
}
.nice-hdr-chip {
	display: inline-flex !important;
	align-items: center !important;
	gap: 7px !important;
	background: rgba(0,0,0,0.04) !important;
	border: 1px solid var(--border-soft) !important;
	border-radius: 20px !important;
	padding: 5px 13px !important;
	font-size: 11px !important;
	color: var(--muted) !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	white-space: nowrap !important;
	transition: border-color .2s var(--ease), background .2s var(--ease) !important;
}
.nice-hdr-chip:hover {
	border-color: rgba(96,165,250,0.45) !important;
	background: rgba(37,99,235,0.06) !important;
	color: #1d4ed8 !important;
}
.nice-chip-ico {
	width: 12px !important;
	height: 12px !important;
	flex: 0 0 auto !important;
	opacity: .85 !important;
}
.nice-hdr-box { color: #0f172a !important; font-weight: 700 !important; }
.nice-hdr-box:hover { color: #fff !important; }
.nice-hdr-clock SPAN { font-weight: 700 !important; color: #0f172a !important; letter-spacing: .5px !important; }

.nice-hdr-clock I {
	width: 6px !important; height: 6px !important;
	border-radius: 50% !important;
	background: var(--green) !important;
	box-shadow: 0 0 0 3px rgba(52,211,153,0.16) !important;
	animation: nicePulse 2.4s infinite !important;
	flex: 0 0 auto !important;
	display: block !important;
}
/* responsive safety - the centred version stays visible at every width */
@media (max-width: 860px) {
	.nice-hdr-chip { font-size: 10px !important; padding: 4px 10px !important; }
	.nice-hdr-center-title { font-size: 17px !important; }
	.nice-hdr-center { padding: 1px 10px !important; }
}
@media (max-width: 640px) {
	.nice-hdr-kicker { display: none !important; }
	.nice-hdr-center-title { font-size: 14px !important; }
	#nice-boxchip { display: none !important; }
	.nice-hdr-right { gap: 6px !important; }
}

/* legacy classes kept so older cached markup still renders sanely */
.nice-logo { display: flex !important; align-items: center !important; gap: 12px !important; }
.oscam-logo {
	width: 34px !important; height: 34px !important;
	border-radius: 10px !important;
	background: linear-gradient(135deg, var(--primary-2), var(--primary-d)) !important;
	display: flex !important; align-items: center !important; justify-content: center !important;
	font-size: 19px !important; font-weight: 800 !important; color: #fff !important;
	box-shadow: 0 0 0 1px rgba(0,0,0,0.10), 0 6px 18px -6px rgba(59,130,246,0.8) !important;
	letter-spacing: -0.5px !important;
}
.oscam-title {
	font-size: 17px !important; font-weight: 700 !important;
	color: #fff !important;
	letter-spacing: -0.4px !important;
	text-shadow: 0 1px 2px rgba(0,0,0,0.12) !important;
}
.nice-userbar {
	display: flex !important; align-items: center !important; gap: 10px !important;
	font-size: 11px !important; color: var(--muted) !important;
	font-variant-numeric: tabular-nums !important;
	white-space: nowrap !important;
}
.nice-userbar .sep { display: none !important; }

@keyframes nicePulse {
	0%, 100% { opacity: 1; box-shadow: 0 0 0 3px rgba(52,211,153,0.16); }
	50%      { opacity: .45; box-shadow: 0 0 0 6px rgba(52,211,153,0.05); }
}

/* OSCAM built-in logo hidden - the header embeds its own copy */
div.logo { display: none !important; }


/* ========================================================================
   MAIN TABS - #mainmenu > li.menu / li.menu_selected
   ======================================================================== */
#main { position: relative !important; margin: 0 0 12px 0 !important; padding: 0 !important; }

#mainmenu {
	display: flex !important;
	flex-wrap: wrap !important;
	justify-content: center !important;
	align-items: stretch !important;
	gap: 4px !important;
	width: 100% !important;
	height: auto !important;
	padding: 6px !important;
	margin: 0 0 12px 0 !important;
	background: linear-gradient(180deg, rgba(255,255,255,0.85), rgba(248,250,252,0.65)) !important;
	backdrop-filter: blur(12px) !important;
	-webkit-backdrop-filter: blur(12px) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	box-shadow: var(--shadow-2), inset 0 1px 0 rgba(0,0,0,0.03) !important;
	white-space: nowrap !important;
	overflow-x: auto !important;
	position: static !important;
}

#mainmenu li {
	display: block !important;
	margin: 0 !important;
	padding: 0 !important;
	font-size: 12px !important;
	font-weight: 700 !important;
	line-height: normal !important;
	border-radius: 8px !important;
	transition: background .2s var(--ease), transform .2s var(--ease), box-shadow .2s var(--ease) !important;
}

li.menu a, li.menu a:hover,
li.menu_selected a, li.menu_selected a:hover {
	display: block !important;
	color: var(--muted) !important;
	background: transparent !important;
	font-size: 12px !important;
	font-weight: 600 !important;
	padding: 8px 16px !important;
	border-radius: 8px !important;
	border: none !important;
	text-decoration: none !important;
	text-align: center !important;
	white-space: nowrap !important;
	transition: color .2s var(--ease), background .2s var(--ease), box-shadow .2s var(--ease) !important;
}

li.menu:hover, li.configmenu:hover {
	background: rgba(37,99,235,0.06) !important;
	transform: translateY(-1px) !important;
}
li.menu:hover a, li.configmenu:hover a { color: #1d4ed8 !important; }

/* Active tab */
li.menu_selected {
	background: linear-gradient(135deg, rgba(37,99,235,0.85), rgba(30,64,175,0.85)) !important;
	backdrop-filter: blur(8px) !important;
	-webkit-backdrop-filter: blur(8px) !important;
	border: 1px solid rgba(255,255,255,0.35) !important;
	box-shadow: 0 4px 16px -4px rgba(37,99,235,0.35), inset 0 1px 0 rgba(255,255,255,0.35) !important;
	transform: translateY(-1px) !important;
}
li.menu_selected a, li.menu_selected a:hover {
	color: #fff !important;
	background: transparent !important;
	text-shadow: 0 1px 2px rgba(0,0,0,0.35) !important;
}

/* ========================================================================
   SUBNAV ROW - version / timeline / status / polling
   ======================================================================== */
#subnav { margin: 0 0 14px 0 !important; padding: 0 !important; }

#nav {
	display: block !important;
	width: 100% !important;
	height: auto !important;
	min-height: 34px !important;
	padding: 6px 140px 6px 10px !important;
	margin: 0 !important;
	background: rgba(255,255,255,0.75) !important;
	border: 1px solid rgba(255,255,255,0.6) !important;
	backdrop-filter: blur(10px) !important;
	-webkit-backdrop-filter: blur(10px) !important;
	border-radius: var(--r) !important;
	box-shadow: var(--shadow-1) !important;
	white-space: normal !important;
	text-align: center !important;
	overflow: visible !important;
	position: relative !important;
}

#nav li {
	display: inline-block !important;
	position: relative !important;
	margin: 0 2px !important;
	padding: 0 !important;
	font-size: 11px !important;
	line-height: normal !important;
	vertical-align: middle !important;
	border-radius: 7px !important;
	transition: background .2s var(--ease) !important;
}

#nav li > b {
	display: inline-block !important;
	padding: 5px 10px !important;
	color: var(--muted) !important;
	font-weight: 600 !important;
	font-size: 11px !important;
}

#nav li A, li.configmenu a, li.configmenu a:hover,
li.configmenu_selected a, li.configmenu_selected a:hover {
	display: inline-block !important;
	color: var(--muted) !important;
	background: transparent !important;
	font-size: 11px !important;
	font-weight: 600 !important;
	padding: 6px 8px !important;
	border-radius: 7px !important;
	border: none !important;
	text-decoration: none !important;
	text-align: center !important;
	white-space: nowrap !important;
	transition: color .2s var(--ease), background .2s var(--ease) !important;
}

#nav li A:hover, li.configmenu:hover A {
	color: #1d4ed8 !important;
	background: rgba(37,99,235,0.07) !important;
	text-decoration: none !important;
}

li.configmenu_selected {
	background: rgba(37,99,235,0.05) !important;
	box-shadow: inset 0 0 0 1px rgba(59,130,246,0.30) !important;
}
li.configmenu_selected a { color: var(--primary-2) !important; }

/* Poll controls - absolutely positioned at the right of the nav row */
#nav li.pollselect {
	position: absolute !important;
	right: 8px !important;
	top: 50% !important;
	bottom: auto !important;
	transform: translateY(-50%) !important;
	float: none !important;
	margin: 0 !important;
	padding: 0 0 0 12px !important;
	font-size: 11px !important;
	color: var(--muted) !important;
	text-align: right !important;
	white-space: nowrap !important;
	display: flex !important;
	align-items: center !important;
	gap: 4px !important;
	background: linear-gradient(90deg, rgba(248,250,252,0), rgba(248,250,252,0.95) 25%) !important;
}

input[type=text].pintervall {
	font-size: 12px !important;
	font-weight: 600 !important;
	width: 46px !important;
	min-width: 46px !important;
	flex: 0 0 auto !important;
	height: 22px !important;
	color: var(--text) !important;
	background: rgba(0,0,0,0.35) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r-sm) !important;
	text-align: center !important;
	margin: 0 2px !important;
	padding: 0 !important;
	box-shadow: inset 0 1px 3px rgba(0,0,0,0.08) !important;
}

/* ========================================================================
   BUTTONS
   ======================================================================== */
input[type=button], input[type=submit], button {
	-webkit-appearance: none !important;
	display: inline-flex !important;
	align-items: center !important;
	justify-content: center !important;
	gap: 6px !important;
	border-radius: 8px !important;
	border: 1px solid rgba(0,0,0,0.08) !important;
	cursor: pointer !important;
	text-align: center !important;
	padding: 7px 16px !important;
	margin: 3px !important;
	width: auto !important;
	height: auto !important;
	color: #fff !important;
	background: linear-gradient(135deg, var(--primary-2), var(--primary-d)) !important;
	font-size: 12px !important;
	font-weight: 600 !important;
	letter-spacing: 0.1px !important;
	box-shadow: 0 2px 8px -2px rgba(59,130,246,0.7), inset 0 1px 0 rgba(0,0,0,0.12) !important;
	transition: transform .16s var(--ease), box-shadow .16s var(--ease), filter .16s var(--ease) !important;
}

input[type=button]:hover, input[type=submit]:hover, button:hover {
	background: linear-gradient(135deg, #60a5fa, var(--primary)) !important;
	transform: translateY(-1px) !important;
	box-shadow: 0 8px 20px -6px rgba(59,130,246,0.85), inset 0 1px 0 rgba(255,255,255,0.25) !important;
	color: #fff !important;
}

input[type=button]:active, input[type=submit]:active, button:active {
	transform: translateY(0) !important;
	box-shadow: 0 1px 3px rgba(0,0,0,0.10), inset 0 2px 6px rgba(0,0,0,0.35) !important;
}

input[type=button]:focus-visible, input[type=submit]:focus-visible, button:focus-visible,
a:focus-visible, li.menu a:focus-visible {
	outline: 2px solid var(--cyan) !important;
	outline-offset: 2px !important;
}

input[type=button][disabled], input[type=submit][disabled] {
	opacity: .5 !important;
	cursor: not-allowed !important;
	transform: none !important;
}

/* Poll toggle buttons keep OSCAM icons */
#inc, #polling, #dec, .regexbutton {
	margin: 0 1px !important;
	border: 1px solid rgba(0,0,0,0.08) !important;
	color: #fff !important;
	cursor: pointer !important;
	border-radius: var(--r-sm) !important;
	font-size: 13px !important;
	font-weight: 700 !important;
	width: 24px !important;
	height: 24px !important;
	line-height: 0 !important;
	padding: 0 !important;
	box-shadow: 0 2px 8px -2px rgba(220,38,38,0.7), inset 0 1px 0 rgba(255,255,255,0.15) !important;
	transition: transform .16s var(--ease), filter .16s var(--ease) !important;
}
#inc, #dec, .regexbutton { background: linear-gradient(135deg, #ef4444, #b91c1c) !important; }
#inc:hover, #dec:hover, .regexbutton:hover { filter: brightness(1.18) !important; transform: translateY(-1px) !important; }
#inc[disabled], #dec[disabled] { color: var(--dim) !important; cursor: inherit !important; background: linear-gradient(135deg, #64748b, #e2e8f0) !important; box-shadow: none !important; transform: none !important; }

.pollingenabled {
	background-image: url(image?i=ICSTOP) !important;
	background-repeat: no-repeat !important;
	background-position: center !important;
	background-color: #b91c1c !important;
}
.pollingdisabled {
	background-image: url(image?i=ICSTART) !important;
	background-repeat: no-repeat !important;
	background-position: center !important;
	background-color: #b91c1c !important;
}
.pollingenabled:hover, .pollingdisabled:hover { filter: brightness(1.2) !important; }
#poll button { vertical-align: middle !important; }
#picolor { background-color: #b91c1c !important; }

/* ========================================================================
   TABLES
   ======================================================================== */
table {
	border-collapse: separate !important;
	border-spacing: 0 !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	margin: 0 0 18px 0 !important;
	width: 100% !important;
	background: var(--panel) !important;
	box-shadow: var(--shadow-2) !important;
	color: var(--text) !important;
	font-size: 12px !important;
	overflow: visible !important;
}

table.status { width: 100% !important; empty-cells: show !important; background: var(--panel) !important; }
table.infotable { width: 100% !important; white-space: normal !important; background: transparent !important; border: none !important; box-shadow: none !important; }
table.readers, table.users { width: 100% !important; }
.invisible table { border-spacing: 0 !important; margin-left: 0 !important; width: auto !important; border: none !important; background: transparent !important; box-shadow: none !important; }

/* Round the outer corners */
table tr:first-child td:first-child, table tr:first-child th:first-child { border-top-left-radius: var(--r) !important; }
table tr:first-child td:last-child,  table tr:first-child th:last-child  { border-top-right-radius: var(--r) !important; }
table tr:last-child td:first-child,  table tr:last-child th:first-child  { border-bottom-left-radius: var(--r) !important; }
table tr:last-child td:last-child,   table tr:last-child th:last-child   { border-bottom-right-radius: var(--r) !important; }

/* Header cells */
th {
	position: sticky !important;
	top: 0 !important;
	z-index: 3 !important;
	height: auto !important;
	padding: 9px 14px !important;
	background: linear-gradient(180deg, #e2e8f0, #e2e8f0) !important;
	color: #475569 !important;
	font-size: 10px !important;
	text-transform: uppercase !important;
	letter-spacing: 0.7px !important;
	font-weight: 700 !important;
	text-align: left !important;
	border-bottom: 1px solid var(--border) !important;
	border-right: 1px solid rgba(0,0,0,0.04) !important;
	white-space: normal !important;   /* let headers wrap so the table fits the viewport */
	overflow-wrap: break-word !important;
	box-shadow: 0 1px 0 rgba(0,0,0,0.03) inset, 0 4px 10px -6px rgba(0,0,0,0.7) !important;
	transition: color .18s var(--ease) !important;
}
th:hover { color: #1e40af !important; }
th:last-child { border-right: none !important; }

th.nameinfo { text-transform: uppercase !important; text-align: left !important; background: linear-gradient(180deg, #2c3b58, #e2e8f0) !important; }
th .nameinfo_second { text-transform: none !important; font-weight: normal !important; }
table.infotable th:first-child { width: 100px !important; }
th.statuscol0 { width: 0 !important; }

/* Body cells */
td {
	height: auto !important;
	padding: 8px 14px !important;
	background: transparent !important;
	border-bottom: 1px solid rgba(0,0,0,0.04) !important;
	border-right: 1px solid rgba(0,0,0,0.025) !important;
	color: var(--text) !important;
	vertical-align: middle !important;
	font-size: 12px !important;
	overflow-wrap: break-word !important;
	transition: background .16s var(--ease) !important;
}
td:last-child { border-right: none !important; }
td.subservice, td.invisible { padding: 0 !important; }

/* Zebra striping */
table tbody tr:nth-child(even) td { background: rgba(0,0,0,0.03) !important; }

/* Row hover with accent bar */
table tbody tr:hover td {
	background: rgba(37,99,235,0.06) !important;
	box-shadow: inset 3px 0 0 var(--primary) !important;
}

/* Section header rows - title left, actions right (must stay a table-cell!) */
td.subheadline {
	height: auto !important;
	padding: 10px 14px !important;
	background: linear-gradient(90deg, rgba(37,99,235,0.05), rgba(59,130,246,0.03) 60%, transparent) !important;
	color: #1e293b !important;
	text-align: left !important;
	border-bottom: 1px solid var(--border) !important;
	font-weight: 700 !important;
	overflow: hidden !important;
}
td.subheadline p {
	float: left !important;
	text-align: left !important;
	margin: 0 !important;
	font-weight: 700 !important;
	font-size: 12px !important;
	line-height: 24px !important;
}
td.subheadline > div {
	float: right !important;
	margin: 0 !important;
	display: flex !important;
	align-items: center !important;
	gap: 6px !important;
}
td.subheadline input[type="button"] { float: none !important; margin: 0 !important; width: auto !important; padding: 5px 13px !important; font-weight: 600 !important; vertical-align: middle !important; }

td.centered, td[class*='statuscol'], td[class*='usercol'], td[class*='readercol'] { text-align: center !important; }
td.statuscol0 { width: 10px !important; }
td.statuscol1 { width: 0 !important; }

/* Row state colours */
tr.configfirstrow, tr.configfirstrow td, tr.infocolswidth, tr.infocolswidth td, tr.infocolswidth th {
	border: 0 !important; height: 0 !important; padding: 0 !important;
}
tr.e_valid td, tr.e_expired td, tr.e_header td { font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important; }
tr.e_valid td { background: rgba(16,185,129,0.10) !important; }
tr.e_expired td { background: rgba(245,158,11,0.13) !important; }
tr.online td { background: rgba(16,185,129,0.10) !important; }
tr.offline td { background: rgba(239,68,68,0.08) !important; }
tr.expired td { background: rgba(239,68,68,0.13) !important; }
tr.connected td { background: rgba(8,145,178,0.09) !important; }
tr.disabled td { background: rgba(100,116,139,0.16) !important; }
tr.a td { background: rgba(16,185,129,0.16) !important; }
tr.c td { background: transparent !important; }
tr.s td, tr.l td, tr.n td, tr.h td { background: rgba(100,116,139,0.08) !important; }
tr.r td { background: rgba(217,119,6,0.08) !important; }
tr.p td, tr.scanusbsubhead td { background: rgba(100,116,139,0.06) !important; }
tr:hover td { background: rgba(37,99,235,0.05) !important; }

/* Status pills (created by niceEnhance in JS) */
.status-pill {
	display: inline-block !important;
	padding: 3px 10px !important;
	border-radius: 20px !important;
	font-size: 10px !important;
	font-weight: 700 !important;
	text-transform: uppercase !important;
	letter-spacing: 0.4px !important;
	line-height: 1.5 !important;
	border: 1px solid transparent !important;
	white-space: nowrap !important;
}
.status-ok      { background: rgba(52,211,153,0.16) !important; color: var(--green)  !important; border-color: rgba(52,211,153,0.35) !important; }
.status-err     { background: rgba(248,113,113,0.16) !important; color: var(--red)   !important; border-color: rgba(248,113,113,0.35) !important; }
.status-warn    { background: rgba(251,191,36,0.16) !important; color: var(--amber) !important; border-color: rgba(251,191,36,0.35) !important; }
.status-info    { background: rgba(34,211,238,0.16)  !important; color: var(--cyan)  !important; border-color: rgba(34,211,238,0.35)  !important; }
.status-muted   { background: rgba(148,163,184,0.14)!important; color: var(--muted) !important; border-color: rgba(148,163,184,0.30)!important; }
.status-pill.status-ok   { box-shadow: 0 0 12px -4px rgba(52,211,153,0.8) !important; }
.status-pill.status-err  { box-shadow: 0 0 12px -4px rgba(248,113,113,0.8) !important; }

/* ========================================================================
   DIV / PANELS
   ======================================================================== */
div.log, div#livelog, textarea.editor, div.sidlist {
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	text-align: left !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	background: #060b16 !important;
	color: #cbd5e1 !important;
	box-shadow: inset 0 2px 10px rgba(0,0,0,0.12) !important;
}
div.log { margin: 16px 0 0 !important; padding: 10px !important; max-height: 340px !important; overflow: scroll !important; }
div.sidlist { padding: 4px !important; background: var(--panel) !important; }
div.sidlistclose { float: right !important; background: linear-gradient(135deg, #ef4444, #b91c1c) !important; color: #fff !important; border-radius: 4px !important; }
div.info { max-width: 100% !important; white-space: normal !important; margin: 16px auto 0 !important; }
div.groups { cursor: default !important; overflow: hidden !important; margin: 0 auto !important; text-align: center !important; width: 40px !important; }
div.message { font-size: 12px !important; font-weight: 700 !important; margin: 5px 0 !important; }
div.filterform { margin: 5px 0 !important; }
div.warning { margin: 42px 0 14px !important; }
div.debugmenu, div.logmenu, div.logsizemenu { font-size: 12px !important; line-height: 16px !important; margin-top: 10px !important; }
div.extract { width: 750px !important; margin: 10px auto !important; text-align: left !important; }
div.extract p { font-weight: 700 !important; margin: 10px 6px 0 !important; }
#newinsert, .exp, .cwc, .acas, .grp, .hidden { display: none !important; }

/* ========================================================================
   FORMS
   ======================================================================== */
input, textarea { -moz-box-sizing: border-box !important; box-sizing: border-box !important; }
input[type=checkbox] { cursor: pointer !important; vertical-align: text-bottom !important; margin-right: 5px !important; accent-color: var(--primary) !important; }
input[type=text], input[type=password], select, textarea {
	background: rgba(0,0,0,0.28) !important;
	border: 1px solid var(--border) !important;
	color: var(--text) !important;
	padding: 6px 11px !important;
	border-radius: var(--r-sm) !important;
	font-size: 12px !important;
	box-shadow: inset 0 1px 3px rgba(0,0,0,0.35) !important;
	transition: border-color .18s var(--ease), box-shadow .18s var(--ease) !important;
}
input[type=text]:focus, input[type=password]:focus, select:focus, textarea:focus {
	outline: none !important;
	border-color: var(--primary) !important;
	box-shadow: 0 0 0 3px rgba(59,130,246,0.18) !important;
}
input[type=text] { width: 380px !important; }
input.short[type=text] { width: 52px !important; }
input.colorinput[type=text] { width: 60px !important; }
input.medium[type=text] { width: 125px !important; }
input.longer[type=text] { width: 250px !important; }
.readers input[type=text], .users input[type=text], .cacheex input[type=text] {
	text-align: center !important; background: rgba(0,0,0,0.28) !important; width: 180px !important;
}
input.withunit { text-align: left !important; }
html select {
	background-image: linear-gradient(45deg, transparent 50%, var(--muted) 50%), linear-gradient(135deg, var(--muted) 50%, transparent 50%) !important;
	background-position: calc(100% - 14px) 12px, calc(100% - 9px) 12px !important;
	background-size: 5px 5px, 5px 5px !important;
	background-repeat: no-repeat !important;
	appearance: none !important;
	-webkit-appearance: none !important;
	padding-right: 26px !important;
}
label { display: inline-block !important; margin-bottom: 4px !important; font-size: 11px !important; color: var(--muted) !important; font-weight: 600 !important; }

/* ========================================================================
   IMAGES
   ======================================================================== */
img { border: 0 solid !important; }
img.icon {
	border-radius: 6px !important;
	width: 22px !important; height: 22px !important; max-height: 22px !important;
	background-color: #b91c1c !important;
	box-shadow: 0 2px 6px -2px rgba(0,0,0,0.7) !important;
	transition: transform .18s var(--ease) !important;
}
img.statususericon, img.protoicon, img.usericon, img.readericon {
	min-height: 15px !important; height: auto !important; max-height: 22px !important; max-width: 150px !important;
}
td.readercol0 a img.icon, td.usercol0 a img.icon { background-color: #15803d !important; }
td.readercol0 a:hover img.icon, td.usercol0 a:hover img.icon { background-color: #22c55e !important; transform: scale(1.08) !important; }
a img.icon { background-color: #b91c1c !important; }
a:hover img.icon { background-color: #ef4444 !important; }

/* ========================================================================
   SPANS
   ======================================================================== */
span.span_notifier { margin-left: 2px !important; padding: 1px 4px !important; color: #fff !important; background: linear-gradient(135deg, #ef4444, #b91c1c) !important; border-radius: 4px !important; font-size: 9px !important; font-weight: 700 !important; }
span.idlesec_normal, span.idlesec_alert { font-size: 9px !important; color: var(--red) !important; }
span.global_conf { font-size: 12px !important; cursor: default !important; padding: 4px !important; color: var(--primary-2) !important; }
span.e_expired { background: rgba(245,158,11,0.14) !important; }
.span, span { text-align: center !important; }

/* ========================================================================
   FOOTER - panel shell
   ======================================================================== */
#footer {
	position: relative !important;
	bottom: auto !important;
	width: auto !important;
	margin: 22px 20px 20px 20px !important;   /* aligns with header + table */
	padding: 16px 20px 20px !important;
	background:
		linear-gradient(180deg, rgba(0,0,0,0.025), transparent 40%),
		linear-gradient(135deg, #ffffff, #e2e8f0) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r-lg) !important;
	box-shadow: var(--shadow-2), inset 0 1px 0 rgba(0,0,0,0.04) !important;
	font-size: 11px !important;
	color: var(--dim) !important;
}

#footer:before {
	content: "" !important;
	position: absolute !important;
	top: 0 !important; left: 0 !important; right: 0 !important;
	height: 2px !important;
	background: linear-gradient(90deg, var(--primary), var(--cyan), var(--violet), var(--primary)) !important;
	opacity: .55 !important;
	border-radius: var(--r-lg) var(--r-lg) 0 0 !important;
}

/* ---------------- jump links (BOTTOM under tabs / TOP under footer table)
   Both share the identical pill look - only the arrow differs. ----------- */
div.bottom_link,
#footer .top_link {
	display: flex !important;
	align-items: center !important;
	margin: 0 !important;
	padding: 0 !important;
	z-index: 2 !important;
}

div.bottom_link A,
#footer .top_link A {
	display: inline-flex !important;
	align-items: center !important;
	justify-content: center !important;
	gap: 6px !important;
	padding: 6px 14px !important;
	border: 1px solid var(--border) !important;
	border-radius: 20px !important;
	background: rgba(0,0,0,0.03) !important;
	color: var(--muted) !important;
	text-decoration: none !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 10px !important;
	font-weight: 700 !important;
	letter-spacing: 1px !important;
	line-height: 1 !important;
	text-transform: uppercase !important;
	transition: color .18s var(--ease), border-color .18s var(--ease),
	            background .18s var(--ease), box-shadow .18s var(--ease) !important;
}
div.bottom_link A:hover,
#footer .top_link A:hover {
	color: #fff !important;
	border-color: rgba(96,165,250,0.55) !important;
	background: rgba(37,99,235,0.05) !important;
	box-shadow: 0 0 0 3px rgba(37,99,235,0.06) !important;
}

/* arrows - legacy absolute positioning is neutralised */
div.bottom_link A:before,
#footer .top_link A:before {
	position: static !important;
	left: auto !important;
	top: auto !important;
	margin: 0 !important;
	font-size: 9px !important;
	font-weight: 400 !important;
	line-height: 1 !important;
	display: inline-block !important;
}
div.bottom_link A:before { content: "\25BC" !important; }
#footer .top_link A:before { content: "\25B2" !important; }

/* BOTTOM pill sits right-aligned immediately under the tab bar */
#main > div.bottom_link {
	justify-content: flex-end !important;
	margin: -2px 20px 6px 0 !important;   /* right edge == footer info table edge */
}

/* TOP pill sits in a bar BELOW the closed info table */
.nice-footer-bar {
	display: flex !important;
	align-items: center !important;
	justify-content: space-between !important;
	gap: 12px !important;
	margin: 14px 0 0 0 !important;
	padding: 12px 0 0 0 !important;
	border-top: 1px solid var(--border-soft) !important;
}
.nice-footer-note {
	font-size: 10px !important;
	color: var(--dim) !important;
	letter-spacing: 0.4px !important;
	white-space: nowrap !important;
	overflow: hidden !important;
	text-overflow: ellipsis !important;
}

/* ---------------- info sheet: sleek key/value spec panel ---------------- */
.nice-spec {
	display: grid !important;
	grid-template-columns: 1.05fr 1fr 1fr 1.1fr !important;
	gap: 20px 26px !important;
	align-items: start !important;
	padding: 18px 20px !important;
	margin: 0 !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	background:
		radial-gradient(520px 120px at 0% 0%, rgba(37,99,235,0.06), transparent 70%),
		linear-gradient(180deg, #ffffff, #f8fafc) !important;
	box-shadow: inset 0 1px 0 rgba(0,0,0,0.04) !important;
}

.nice-spec-brand {
	display: flex !important;
	flex-direction: column !important;
	gap: 2px !important;
	min-width: 0 !important;
	padding-right: 22px !important;
	border-right: 1px solid var(--border-soft) !important;
}
.nice-spec-mark {
	font-size: 16px !important;
	font-weight: 800 !important;
	letter-spacing: -0.4px !important;
	line-height: 1.15 !important;
	background: linear-gradient(90deg, #0ea5e9, #7c3aed) !important;
	-webkit-background-clip: text !important;
	background-clip: text !important;
	-webkit-text-fill-color: transparent !important;
	color: transparent !important;
}
.nice-spec-name {
	font-size: 11px !important;
	font-weight: 700 !important;
	color: #0f172a !important;
	letter-spacing: 0.2px !important;
	line-height: 1.2 !important;
}
.nice-spec-sub {
	font-size: 8.5px !important;
	font-weight: 800 !important;
	letter-spacing: 1.5px !important;
	text-transform: uppercase !important;
	color: var(--dim) !important;
	margin-top: 1px !important;
}
.nice-spec-ver {
	margin-top: 10px !important;
	align-self: flex-start !important;
	display: inline-block !important;
	max-width: 100% !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 10px !important;
	font-weight: 700 !important;
	line-height: 1.3 !important;
	color: #1d4ed8 !important;
	background: rgba(37,99,235,0.05) !important;
	border: 1px solid rgba(96,165,250,0.30) !important;
	border-radius: 999px !important;
	padding: 3px 10px !important;
	white-space: nowrap !important;
	overflow: hidden !important;
	text-overflow: ellipsis !important;
}

.nice-spec-col {
	display: flex !important;
	flex-direction: column !important;
	gap: 7px !important;
	min-width: 0 !important;
}
.nice-spec-head {
	display: flex !important;
	align-items: center !important;
	gap: 9px !important;
	margin-bottom: 2px !important;
	font-size: 8.5px !important;
	font-weight: 800 !important;
	letter-spacing: 1.7px !important;
	text-transform: uppercase !important;
	color: var(--primary-2) !important;
	white-space: nowrap !important;
}
.nice-spec-head:after {
	content: "" !important;
	flex: 1 1 auto !important;
	height: 1px !important;
	background: linear-gradient(90deg, var(--border), transparent) !important;
}

.nice-kv {
	display: flex !important;
	align-items: baseline !important;
	gap: 8px !important;
	min-width: 0 !important;
	padding: 1px 0 !important;
}
.nice-k {
	flex: 0 0 auto !important;
	font-size: 10.5px !important;
	font-weight: 600 !important;
	color: var(--dim) !important;
	white-space: nowrap !important;
	transition: color .18s var(--ease) !important;
}
.nice-lead {
	flex: 1 1 auto !important;
	min-width: 12px !important;
	border-bottom: 1px dotted rgba(148,163,184,0.28) !important;
	transform: translateY(-3px) !important;
}
.nice-v {
	flex: 0 1 auto !important;
	min-width: 0 !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 11px !important;
	font-weight: 600 !important;
	color: #1e293b !important;
	white-space: nowrap !important;
	overflow: hidden !important;
	text-overflow: ellipsis !important;
	transition: color .18s var(--ease) !important;
}
.nice-kv:hover .nice-k { color: var(--primary-2) !important; }
.nice-kv:hover .nice-v { color: #0f172a !important; }

@media (max-width: 1100px) {
	.nice-spec { grid-template-columns: 1fr 1fr !important; gap: 18px 24px !important; }
	.nice-spec-brand {
		grid-column: 1 / -1 !important;
		flex-direction: row !important;
		flex-wrap: wrap !important;
		align-items: baseline !important;
		gap: 4px 10px !important;
		padding: 0 0 12px 0 !important;
		border-right: 0 !important;
		border-bottom: 1px solid var(--border-soft) !important;
	}
	.nice-spec-ver { margin-top: 0 !important; }
}
@media (max-width: 640px) {
	.nice-spec { grid-template-columns: 1fr !important; }
}

/* legacy footer list (only used by cached/older footers) */
.textfooter {
	list-style: none !important;
	display: flex !important;
	flex-wrap: wrap !important;
	gap: 8px 20px !important;
	margin: 0 !important;
	padding: 0 !important;
	align-items: flex-start !important;
}
.textfooter LI { color: var(--muted) !important; margin: 0 !important; }
.textfooter LI B { color: #1e3a8a !important; font-weight: 700 !important; }
.textfooter ul { list-style: none !important; margin: 0 !important; padding: 0 !important; }
.textfooter li.developed { color: var(--primary-2) !important; font-weight: 700 !important; }
.textfooter li.styleauthor { color: var(--dim) !important; }

#console {
	width: 220px !important;
	color: var(--cyan) !important;
	font: 10px/1.5 ui-monospace, SFMono-Regular, Menlo, monospace !important;
	overflow: auto !important;
	position: absolute !important;
	bottom: 0 !important; right: 70px !important;
	background: rgba(0,0,0,0.12) !important;
	padding: 10px !important;
	margin: 12px !important;
	height: 60px !important;
	text-align: left !important;
	text-transform: uppercase !important;
	visibility: hidden !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	box-shadow: var(--shadow-3) !important;
	backdrop-filter: blur(6px) !important;
}

/* ========================================================================
   YELLOW / LEGACY KILL
   ======================================================================== */
body[bgcolor], table[bgcolor], tr[bgcolor], td[bgcolor] { background: transparent !important; }
[bgcolor="#FFFFE0"], [bgcolor="#FFF8DC"], [bgcolor="lightyellow"], [bgcolor="#ffffe0"] { background: var(--panel) !important; }

/* ========================================================================
   PAGE-SPECIFIC FIXES
   Failban / CacheEX / Scripts / Shutdown / Services / Status extras
   ======================================================================== */

/* ---------- TABLE TITLE ROW ---------------------------------------------
   A <TH COLSPAN="n"> in the first row is a section title, not a column
   header (e.g. "List of banned IP Addresses", "CacheEX Stats for ..."). */
table > thead > tr:first-child > th[colspan]:not([colspan="1"]):only-child,
table > tbody > tr:first-child > th[colspan]:not([colspan="1"]):only-child,
table > tr:first-child > th[colspan]:not([colspan="1"]):only-child {
	background: linear-gradient(90deg, rgba(37,99,235,0.06), rgba(37,99,235,0.04) 55%, transparent) !important;
	color: #1e293b !important;
	font-size: 11px !important;
	text-transform: none !important;
	letter-spacing: 0.3px !important;
	text-align: left !important;
	padding: 9px 14px !important;
	border-bottom: 1px solid var(--border) !important;
}

/* ---------- FAILBAN ---------------------------------------------------- */
table.failban {
	width: 100% !important;
	max-width: 1150px !important;
	border-collapse: separate !important;
}
table.failban th, table.failban td {
	text-align: center !important;
	white-space: nowrap !important;
}
table.failban td:last-child, table.failban th:last-child { text-align: right !important; }

/* ---------- CACHEEX ---------------------------------------------------- */
#searchTable { margin: 0 0 12px 0 !important; }
#searchTable table,
table.cacheex {
	width: 100% !important;
	max-width: 420px !important;
	border-radius: var(--r) !important;
}
#searchTable th { padding: 0 !important; background: transparent !important; border: none !important; }

#searchTable input.search_box,
table.cacheex input.search_box,
input.search_box {
	width: 100% !important;
	background: rgba(0,0,0,0.30) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r-sm) !important;
	color: var(--text) !important;
	padding: 8px 12px !important;
	font-size: 12px !important;
}
input.search_box:focus {
	outline: none !important;
	border-color: var(--primary) !important;
	box-shadow: 0 0 0 3px rgba(59,130,246,0.18) !important;
}

table#dataTable.stats {
	width: 100% !important;
	max-width: none !important;
}
table#dataTable.stats th, table#dataTable.stats td {
	white-space: nowrap !important;
	padding: 6px 9px !important;
	font-size: 11px !important;
}
table#dataTable.stats th {
	font-size: 9px !important;
	letter-spacing: 0.4px !important;
}
table#cachexstats {
	width: 100% !important;
	max-width: 1150px !important;
	margin: 18px auto 0 !important;
}
table#cachexstats th, table#cachexstats td { font-size: 11px !important; }

/* ---------- SCRIPTS ---------------------------------------------------- */
#otherdropdown {
	margin: 0 0 14px 0 !important;
	display: flex !important;
	align-items: center !important;
	gap: 10px !important;
	flex-wrap: wrap !important;
}
#otherdropdown select#scriptselect {
	min-width: 260px !important;
	height: 32px !important;
}
#scriptparam { width: 200px !important; height: 32px !important; }

div.extract {
	width: 100% !important;
	max-width: 1150px !important;
	margin: 0 0 12px 0 !important;
	text-align: left !important;
}
div.extract p {
	font-weight: 700 !important;
	margin: 0 0 8px 0 !important;
	color: #1e293b !important;
	font-size: 12px !important;
}
div.extract pre,
div.extract pre.script {
	overflow: auto !important;
	margin: 0 !important;
	padding: 10px 12px !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 12px !important;
	line-height: 1.5 !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	background: #060b16 !important;
	color: #cbd5e1 !important;
	min-height: 130px !important;
	box-shadow: inset 0 2px 10px rgba(0,0,0,0.12) !important;
}

/* ---------- SHUTDOWN / RESTART ----------------------------------------- */
div.warning {
	margin: 0 0 16px 0 !important;
	padding: 16px 20px !important;
	background: linear-gradient(135deg, rgba(239,68,68,0.10), rgba(239,68,68,0.02)) !important;
	border: 1px solid rgba(239,68,68,0.25) !important;
	border-left: 4px solid var(--red) !important;
	border-radius: var(--r) !important;
	color: #fecaca !important;
	font-size: 12px !important;
	line-height: 1.6 !important;
}
div.warning h4 {
	color: #dc2626 !important;
	font-size: 15px !important;
	margin: 14px 0 0 0 !important;
	line-height: 1.4 !important;
}
div.warning B { color: #fff !important; }

/* Shutdown = danger button, Restart = primary */
form input[name="action"][value="Shutdown"] {
	background: linear-gradient(135deg, #ef4444, #991b1b) !important;
	box-shadow: 0 2px 8px -2px rgba(220,38,38,0.75), inset 0 1px 0 rgba(0,0,0,0.12) !important;
	padding: 9px 22px !important;
}
form input[name="action"][value="Shutdown"]:hover {
	background: linear-gradient(135deg, #ef4444, #b91c1c) !important;
	box-shadow: 0 8px 20px -6px rgba(220,38,38,0.85), inset 0 1px 0 rgba(255,255,255,0.25) !important;
}
form input[name="action"][value="Restart"] {
	background: linear-gradient(135deg, #d97706, #b45309) !important;
	box-shadow: 0 2px 8px -2px rgba(180,83,9,0.75), inset 0 1px 0 rgba(0,0,0,0.12) !important;
	padding: 9px 22px !important;
}
form input[name="action"][value="Restart"]:hover {
	background: linear-gradient(135deg, #d97706, #d97706) !important;
	box-shadow: 0 8px 20px -6px rgba(180,83,9,0.85), inset 0 1px 0 rgba(255,255,255,0.25) !important;
}

/* ---------- SERVICES --------------------------------------------------- */
#addnewservice, #servicesedit, table.configservices {
	width: 100% !important;
	max-width: 620px !important;
	text-align: center !important;
}
table.configservices td { text-align: center !important; }
table.subservicetable { width: 100% !important; }
div.sidlist {
	background: var(--panel) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r-sm) !important;
}
div.sidlistclose {
	background: linear-gradient(135deg, #ef4444, #b91c1c) !important;
	border-radius: 4px !important;
	padding: 0 4px !important;
}

/* ---------- EMPTY STATE (added by JS) ---------------------------------- */
td.nice-empty {
	text-align: center !important;
	padding: 30px 12px !important;
	color: var(--muted) !important;
	font-style: italic !important;
	font-size: 13px !important;
	background: rgba(100,116,139,0.04) !important;
	letter-spacing: 0.3px !important;
}

/* ---------- EMM -------------------------------------------------------- */
table.writeemm { width: 100% !important; max-width: 900px !important; }
table.emmrunning { width: 100% !important; max-width: 900px !important; }
div.cccamentitlementtotals, div.cccamentitlementcontrols { color: #1e293b !important; }

/* ========================================================================
   OSCAM COMPATIBILITY LAYER
   Structural rules from OSCAM's original stylesheet that are required for
   correct rendering of the individual pages (Live Log, Readers, Users,
   Services, Config, Failban, CacheEX, EMM, Files, Script, Graph).
   ======================================================================== */

/* ---------------- LIVE LOG ---------------- */
#livelog {
	resize: vertical !important;
	height: 574px !important;
	max-width: 1500px !important;
	overflow-y: auto !important;
	overflow-x: hidden !important;
	margin: 1px auto 15px !important;
	padding: 0 6px !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	background: #060b16 !important;
	color: #cbd5e1 !important;
	box-shadow: inset 0 2px 12px rgba(0,0,0,0.12) !important;
}

#livelogdata {
	white-space: pre !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 11px !important;
	line-height: 1.55 !important;
	color: #cbd5e1 !important;
}

#livelogdata li {
	padding: 1px 4px !important;
	border-bottom: 1px solid rgba(0,0,0,0.03) !important;
	list-style: none !important;
}

#livelogdata li:hover { background: rgba(37,99,235,0.06) !important; }

#regexdatainput { list-style: none !important; margin: 8px 0 !important; padding: 0 !important; }
li.regex, li.regexdata_nav, li.regexdata_save { white-space: nowrap !important; }
li.regexdata_nav { margin: 10px 0 !important; }
li.regexdata_save { margin: 8px 0 !important; }
input.regexinput {
	cursor: text !important; padding: 6px 10px !important; margin: 3px 6px !important;
	width: 400px !important; background: rgba(0,0,0,0.28) !important;
	border: 1px solid var(--border) !important; border-radius: var(--r-sm) !important; color: var(--text) !important;
}
.regexdata_nav input { width: 100px !important; }
.regexdata_save input { margin-top: 10px !important; }

#chart { position: relative !important; width: 100% !important; }
#charthead { height: 18px !important; }
#graph { width: 100% !important; }

/* ---------------- READERS / USERS DATA TABLES ---------------- */
/* The stat columns hold values like "0 (0.00 %)" and "0 / 0 / 0 / 0".
   They must stay on ONE line - OSCAM already breaks the headers with
   explicit <BR> tags, so nowrap only affects the data cells. */
table.readers th, table.readers td,
table.users th, table.users td {
	overflow-wrap: normal !important;
	padding: 5px 6px !important;
	font-size: 11px !important;
}
table.readers th, table.users th {
	font-size: 9px !important;
	letter-spacing: 0.4px !important;
}
/* Data cells: one line ("0 (0.00 %)", "0 / 0 / 0 / 0") */
table.readers td, table.users td {
	white-space: nowrap !important;
}
/* Header cells may wrap - OSCAM already uses explicit <BR> and the
   " UK / G / S / UQ" spans break at the slashes, keeping columns narrow */
table.readers th, table.users th {
	white-space: normal !important;
	line-height: 1.35 !important;
}

/* Reader / user name may be long - let it wrap */
table.readers td.readercol1,
table.users td.usercol1 {
	white-space: normal !important;
	max-width: 170px !important;
	overflow-wrap: break-word !important;
}

/* Action buttons stay compact */
table.readers td.readercol13,
table.readers td.readercol14,
table.readers td.readercol15,
table.readers td.readercol16,
table.users td.usercol0 {
	padding: 5px 6px !important;
}

/* ---------------- FILE EDITOR (files.html) ---------------- */
textarea.editor {
	display: block !important;
	width: 100% !important;
	max-width: 1500px !important;
	height: 556px !important;
	min-height: 240px !important;
	margin: 0 auto 12px !important;
	padding: 10px 12px !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 12px !important;
	line-height: 1.55 !important;
	color: #cbd5e1 !important;
	background: #060b16 !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	box-shadow: inset 0 2px 12px rgba(0,0,0,0.12) !important;
	resize: vertical !important;
	white-space: pre !important;
	overflow: auto !important;
	tab-size: 4 !important;
}

#filename {
	display: block !important;
	font-size: 15px !important;
	font-weight: 700 !important;
	color: #0f172a !important;
	margin: 0 0 12px 0 !important;
	padding: 8px 14px !important;
	background: rgba(37,99,235,0.06) !important;
	border-left: 3px solid var(--primary) !important;
	border-radius: 0 var(--r-sm) var(--r-sm) 0 !important;
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
}

#filesubmit {
	margin: 0 0 12px 0 !important;
	color: var(--amber) !important;
	font-size: 12px !important;
	font-weight: 600 !important;
	padding: 0 !important;
}

#filesubmit input[type="submit"] { margin-left: 10px !important; }

div.filterform {
	margin: 0 0 12px 0 !important;
	display: flex !important;
	align-items: center !important;
	gap: 8px !important;
	flex-wrap: wrap !important;
}
div.filterform select { min-width: 220px !important; }

div.logmenu {
	margin: 0 0 12px 0 !important;
	display: flex !important;
	align-items: center !important;
	gap: 8px !important;
	flex-wrap: wrap !important;
}

/* Dropdown inside the file menu */
a.drop {
	display: inline-flex !important;
	align-items: center !important;
	gap: 5px !important;
}

/* ---------------- CONFIG / SERVICES / MISC TABLES ---------------- */
/* Option tables fill the whole content width - OSCAM's 610px cap makes
   them look squeezed on wide screens. The label column gets a sane share
   so the inputs line up nicely. */
table.config, table.configreader, table.configuser {
	width: 100% !important;
	max-width: none !important;
	white-space: normal !important;
}
table.config td:first-child,
table.configreader td:first-child,
table.configuser td:first-child {
	width: 30% !important;
	min-width: 210px !important;
}
.config td, .configreader td, .configuser td { height: 26px !important; }
.configfirstrow td:first-child { width: 140px !important; }
.infocolswidth td { width: 7.5% !important; }

#addnewservice, #servicesedit, table.configservices {
	width: 40% !important; max-width: 510px !important; text-align: center !important;
}
#servicesedit td { text-align: center !important; }
td.servicescol1, td.servicescol2, td.servicescol3 { width: 30% !important; }

table.writeemm { width: 750px !important; }
table.writeemm textarea { width: 597px !important; }
table.emmrunning { width: 750px !important; }
table.cacheex, table#dataTable.stats { width: 80% !important; }
table#cachexstats { width: 50% !important; max-width: 1300px !important; white-space: nowrap !important; margin: 20px auto 0 !important; }
table.failban, table.scanusb, table.stats, table.subservicetable { width: 100% !important; }
table.subservicetable { background-color: var(--panel) !important; }
table.statsbalance td:last-child { line-height: 20px !important; width: 125px !important; }
table.statsbalance td:last-child a { float: right !important; margin-left: 10px !important; }

#newinsert table.readers, #searchTable table.readers,
#newinsert table.users, #searchTable table.users { border-spacing: 1px 0 !important; margin-top: 1px !important; }
.readers input[type=submit], .users input[type=submit] { margin-left: 10px !important; }
.configcontrol input[type=submit] { width: 115px !important; }
td.configcolsave { text-align: center !important; }
#filesubmit input[type=submit]:disabled { display: none !important; }
#scriptselect { height: 22px !important; }
#text_totalecm { font-weight: 700 !important; margin-top: 5px !important; }
#otherdropdown { margin: 5px !important; }
#otherdropdown option:first-child { display: none !important; }
.disabledtable { opacity: 0.6 !important; }
#filename, #filesubmit { font-weight: 700 !important; font-size: 14px !important; }

/* ---------------- TABLE HEADER VARIANTS ---------------- */
th.right { text-align: right !important; }
th.withservices, th.notservices, th.lbservices { background: inherit !important; }
td.readercol13, td.readercol14, td.readercol15, td.readercol16 { min-width: 22px !important; }
.users th { font-size: 11px !important; }

/* ---------------- SORTING ---------------- */
.sortable {
	cursor: pointer !important;
	padding-left: 12px !important;
	padding-right: 8px !important;
	background-image: url(data:image/gif;base64,R0lGODlhBQAIAJEAAAAAAP///yMtMP///yH5BAEAAAMALAAAAAAPAAgAAAIL3GQnuJ2f2lLI1AIAOw==) !important;
	background-repeat: no-repeat !important;
	background-position: 4px center !important;
}
.sorting-asc {
	background-image: url(data:image/gif;base64,R0lGODlhBQADAIEAAAAAAP///yMtMP///yH5BAEAAAMALAAAAAAFAAMAAAIF3GQnuF0AOw==) !important;
	background-repeat: no-repeat !important; background-position: 4px center !important;
	padding-left: 10px !important; padding-right: 8px !important; background-color: #64748b !important;
}
.sorting-desc {
	background-image: url(data:image/gif;base64,R0lGODlhBQADAIEAAAAAAP///yMtMP///yH5BAEAAAMALAAAAAAFAAMAAAIFlD03K1sAOw==) !important;
	background-repeat: no-repeat !important; background-position: 4px center !important;
	padding-left: 10px !important; padding-right: 8px !important; background-color: #64748b !important;
}
.readers .td-sorting, .users tr.offline .td-sorting, .users tr.disabled .td-sorting, .statsbalance .td-sorting { background-color: #253449 !important; }
.users tr.connected .td-sorting { background-color: rgba(6,182,212,0.15) !important; }
.users tr.online .td-sorting { background-color: rgba(16,185,129,0.15) !important; }
.users tr.online td.usercol6.td-sorting { background-color: rgba(16,185,129,0.25) !important; }
.users tr.expired .td-sorting { background-color: rgba(239,68,68,0.15) !important; }
tr.online td.usercol6 { background-color: rgba(16,185,129,0.16) !important; }

/* ---------------- ROW / ICON STATES ---------------- */
tr.disabled td:first-child img.icon, tr.disabledreader td:first-child img.icon { background-color: #64748b !important; }
tr.disabled td:first-child a:hover img.icon, tr.disabledreader td:first-child a:hover img.icon { background-color: #64748b !important; }
tr.scanusbsubhead td { background-color: #253449 !important; }
.usercol1 img { vertical-align: middle !important; }
td#out.centered img, td#in.centered img { margin: 0 10px -2px !important; }
.statusecminfo img { vertical-align: middle !important; }
tbody.statusecminfo tr:nth-child(5) td:last-child b { position: relative !important; top: 1px !important; }
li.text_entitle { font-weight: 700 !important; }

/* ---------------- LINKS / DEBUG MENU ---------------- */
a.debugl:link, a.sizeml:link { margin: 0 1px !important; }
a.debugl:hover, a.debugs:hover, a.sizeml:hover, a.sizems:hover { background-color: #b91c1c !important; color: #fff !important; }
a.debugls:link, a.sizemls:link { padding: 1px 2px 2px !important; }
a.debugls:link, a.debugls:visited, a.sizemls:link, a.sizemls:visited { background-color: #b91c1c !important; color: #fff !important; }
form table a { cursor: pointer !important; }
div.sidlistclose a { padding: 0 3px !important; color: #fff !important; }

/* ---------------- DROPDOWN / SUBCARET ---------------- */
#nav ul.dropdown_nav li { margin: 0 !important; padding: 1px 0 !important; width: 100% !important; }
#nav li ul.dropdown_nav { display: none !important; white-space: normal !important; position: absolute !important;
	text-align: left !important; top: 100% !important; right: 0 !important; width: auto !important; min-width: 150px !important; max-height: 260px !important; overflow-x: hidden !important; overflow-y: auto !important; overscroll-behavior: contain !important;
	background-color: var(--panel-2) !important; border: 1px solid var(--border) !important; border-radius: var(--r-sm) !important;
	box-shadow: var(--shadow-3) !important; z-index: 60 !important; }
#nav li ul.dropdown_nav.open { display: block !important; }
#nav li:hover ul.dropdown_nav { display: block !important; }
#nav li ul.dropdown_nav li a { color: var(--text) !important; display: block !important; padding: 0 5px !important; }
.subcaret, .drop .subcaret { display: inline-block !important; width: 0 !important; height: 0 !important;
	vertical-align: middle !important; border-left: 4px solid transparent !important;
	border-right: 4px solid transparent !important; border-top: 4px solid var(--muted) !important; margin-left: 4px !important; }

/* ---------------- EXTRACT / EMM ---------------- */
div.extract { width: 750px !important; margin: 10px auto !important; text-align: left !important; }
div.extract p { font-weight: 700 !important; margin: 10px 6px 0 !important; }
div.extract p.emmhead { font-size: 13px !important; text-align: center !important; }
div.extract p .emminfo { font-weight: normal !important; }
div.extract pre { overflow: auto !important; margin: 5px 0 !important; padding: 5px !important;
	font-family: ui-monospace, Menlo, monospace !important; border: 1px solid var(--border) !important; color: var(--text) !important; }
div.extract pre.script { min-height: 100px !important; }
div.cccamentitlementtotals, div.cccamentitlementcontrols { font-weight: 700 !important; margin-top: 5px !important; }

/* ---------------- COLOR PICKER ---------------- */
.colorPicker_def_color, .colorPicker_def_fcolor { background-color: #444 !important; }
.colorPicker-picker {
	height: 16px !important; width: 16px !important; display: inline !important; margin: 3px !important;
	padding: 4px 8px !important; border: 1px solid #CCC !important; cursor: pointer !important;
	line-height: 16px !important; font-size: 0.75em !important; font-weight: 700 !important; text-align: center !important;
	border-radius: 3px !important;
}
.colorPicker-palette { width: 110px !important; position: absolute !important; background-color: #EFEFEF !important;
	padding: 2px !important; z-index: 9999 !important; border: 1px solid #598FEF !important; border-radius: 4px !important; }
.colorPicker_hexWrap { width: 100% !important; float: left !important; }
.colorPicker_hexWrap label { font-size: 95% !important; color: #2F2F2F !important; margin: 5px 2px !important; width: 25% !important; }
.colorPicker_hexWrap input { margin: 5px 2px !important; padding: 0 !important; font-size: 95% !important; border: 1px solid #000 !important; width: 65% !important; }
.colorPicker-swatch { height: 12px !important; width: 12px !important; border: 1px solid #000 !important; margin: 2px !important; float: left !important; cursor: pointer !important; }

/* ---------------- GRAPH SVG ---------------- */
svg.graph { background-color: #f1f5f9 !important; font-family: Arial !important; font-size: 9px !important; }
rect.graph_bg { fill: #f1f5f9 !important; }
rect.graph_button { fill: #1e40af !important; }
text.graph_error { text-anchor: middle !important; fill: #ef4444 !important; }
text.graph_top_txt { text-anchor: end !important; fill: #64748b !important; }
text.graph_grid_txt { text-anchor: end !important; fill: #64748b !important; }
path.graph_grid { stroke-opacity: 0.5 !important; stroke-width: 0.7px !important; stroke: #e2e8f0 !important; }
path.graph_curve { stroke-opacity: 0.8 !important; stroke-width: 0.7px !important; stroke: #2563eb !important; fill: none !important; }

/* ---------------- MISC ---------------- */
h4 { font-size: 18px !important; color: #ef4444 !important; margin: 20px 0 !important; }
p.text-large-red { font-weight: 700 !important; font-size: large !important; color: #ef4444 !important; }
div.bar { height: 10px !important; background-color: #e2e8f0 !important; border: 1px solid #64748b !important; }

/* ---------- remaining OSCAM selectors (compatibility) ------------------- */
div.footer { background-color: var(--panel) !important; border-top: 1px solid var(--border) !important; }
div.footer li { margin: 5px !important; }
div.colorPicker-picker { height: 16px !important; width: 16px !important; display: inline !important; margin: 3px !important; padding: 4px 8px !important; border: 1px solid #CCC !important; cursor: pointer !important; line-height: 16px !important; font-size: 0.75em !important; font-weight: 700 !important; text-align: center !important; }
div.colorPicker-palette { width: 110px !important; position: absolute !important; background-color: #EFEFEF !important; padding: 2px !important; z-index: 9999 !important; }
div.colorPicker_hexWrap { width: 100% !important; float: left !important; }
div.colorPicker_hexWrap label { font-size: 95% !important; color: #2F2F2F !important; margin: 5px 2px !important; width: 25% !important; }
div.colorPicker_hexWrap input { margin: 5px 2px !important; padding: 0 !important; font-size: 95% !important; border: 1px solid #000 !important; width: 65% !important; }
div.colorPicker-swatch { height: 12px !important; width: 12px !important; border: 1px solid #000 !important; margin: 2px !important; float: left !important; cursor: pointer !important; }
textarea.bt { font-size: 12px !important; }
#addnewservice input[type=submit], #addnewservice input[type=text] { margin: 0 !important; }
tr.scanusbsubhead { background-color: #253449 !important; }

/* ========================================================================
   FOOTER SYSTEM DASHBOARD
   ======================================================================== */
.nice-dash {
	margin: 0 0 16px 0 !important;
	padding: 12px 14px 14px 14px !important;
	background: linear-gradient(180deg, #ffffff, #f8fafc) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	box-shadow: inset 0 1px 0 rgba(0,0,0,0.03) !important;
	position: relative !important;
	overflow: hidden !important;
}

.nice-dash-head {
	display: flex !important;
	align-items: center !important;
	justify-content: space-between !important;
	margin: 0 0 10px 0 !important;
}

.nice-dash-title {
	font-size: 10px !important;
	font-weight: 800 !important;
	letter-spacing: 1.4px !important;
	color: var(--dim) !important;
	text-transform: uppercase !important;
}

.nice-dash-live {
	display: inline-flex !important;
	align-items: center !important;
	gap: 6px !important;
	font-size: 9px !important;
	font-weight: 800 !important;
	letter-spacing: 1px !important;
	color: var(--green) !important;
	padding: 3px 9px !important;
	border-radius: 20px !important;
	background: rgba(52,211,153,0.10) !important;
	border: 1px solid rgba(52,211,153,0.30) !important;
}
.nice-dash-live I {
	width: 6px !important; height: 6px !important;
	border-radius: 50% !important;
	background: var(--green) !important;
	box-shadow: 0 0 0 0 rgba(52,211,153,0.60) !important;
	animation: niceLivePulse 2s infinite !important;
	display: block !important;
}
@keyframes niceLivePulse {
	0%   { box-shadow: 0 0 0 0 rgba(52,211,153,0.55); }
	70%  { box-shadow: 0 0 0 7px rgba(52,211,153,0); }
	100% { box-shadow: 0 0 0 0 rgba(52,211,153,0); }
}

.nice-dash-grid {
	display: grid !important;
	grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)) !important;
	gap: 8px !important;
}

.nice-stat {
	position: relative !important;
	padding: 10px 11px 9px 11px !important;
	border-radius: var(--r-sm) !important;
	background: #ffffff !important;
	border: 1px solid var(--border) !important;
	overflow: hidden !important;
	transition: transform .2s var(--ease), border-color .2s var(--ease), background .2s var(--ease) !important;
}
.nice-stat:hover {
	transform: translateY(-2px) !important;
	border-color: rgba(255,255,255,0.13) !important;
	background: rgba(0,0,0,0.04) !important;
}

.nice-stat-head {
	display: flex !important;
	align-items: center !important;
	gap: 6px !important;
	margin-bottom: 6px !important;
}
.nice-stat-ico {
	display: inline-flex !important;
	width: 14px !important; height: 14px !important;
	color: var(--muted) !important;
	flex: 0 0 auto !important;
}
.nice-stat-ico SVG { width: 14px !important; height: 14px !important; display: block !important; }
.nice-stat-label {
	font-size: 9px !important;
	font-weight: 800 !important;
	letter-spacing: 0.9px !important;
	color: var(--dim) !important;
	text-transform: uppercase !important;
	white-space: nowrap !important;
}

.nice-stat-value {
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	font-size: 20px !important;
	font-weight: 700 !important;
	line-height: 1.1 !important;
	color: #0f172a !important;
	letter-spacing: -0.5px !important;
	margin-bottom: 8px !important;
	white-space: nowrap !important;
	overflow: hidden !important;
	text-overflow: ellipsis !important;
}
.nice-unit {
	font-size: 11px !important;
	font-weight: 600 !important;
	color: var(--muted) !important;
	margin-left: 3px !important;
	letter-spacing: 0 !important;
}
.nice-grad {
	background: linear-gradient(90deg, #0ea5e9, #7c3aed) !important;
	-webkit-background-clip: text !important;
	background-clip: text !important;
	-webkit-text-fill-color: transparent !important;
	color: transparent !important;
}

/* Animated bar */
.nice-bar {
	height: 4px !important;
	border-radius: 4px !important;
	background: rgba(0,0,0,0.05) !important;
	overflow: hidden !important;
	margin-bottom: 6px !important;
}
.nice-bar I {
	display: block !important;
	height: 100% !important;
	border-radius: 4px !important;
	width: 0 !important;
	transition: width .7s cubic-bezier(0.22, 1, 0.36, 1) !important;
	position: relative !important;
	overflow: hidden !important;
	background: linear-gradient(90deg, #2563eb, #3b82f6) !important;
}
.nice-bar I:after {
	content: "" !important;
	position: absolute !important;
	inset: 0 !important;
	background: linear-gradient(90deg, transparent, rgba(255,255,255,0.45), transparent) !important;
	transform: translateX(-100%) !important;
	animation: niceShimmer 2.6s infinite !important;
}
@keyframes niceShimmer {
	0%   { transform: translateX(-100%); }
	60%  { transform: translateX(100%); }
	100% { transform: translateX(100%); }
}

/* Sparkline strip (uptime) */
.nice-spark {
	height: 4px !important;
	border-radius: 4px !important;
	background: rgba(0,0,0,0.05) !important;
	overflow: hidden !important;
	margin-bottom: 6px !important;
}
.nice-spark I {
	display: block !important;
	height: 100% !important;
	width: 100% !important;
	background: linear-gradient(90deg, #06b6d4, #7c3aed) !important;
	opacity: .55 !important;
	animation: niceBreathe 3.4s ease-in-out infinite !important;
}
@keyframes niceBreathe {
	0%, 100% { opacity: .35; }
	50%      { opacity: .85; }
}

.nice-stat-foot {
	display: flex !important;
	align-items: center !important;
	justify-content: space-between !important;
	gap: 8px !important;
	font-size: 9px !important;
	color: var(--dim) !important;
	letter-spacing: 0.3px !important;
	white-space: nowrap !important;
}
.nice-stat-foot span:last-child {
	font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
	color: var(--muted) !important;
	font-weight: 600 !important;
}

/* Per-card accent colours */
.nice-stat-cpu  .nice-stat-ico { color: #06b6d4 !important; }
.nice-stat-cpu  .nice-bar I     { background: linear-gradient(90deg, #0891b2, #06b6d4) !important; }
.nice-stat-mem  .nice-stat-ico { color: #7c3aed !important; }
.nice-stat-mem  .nice-bar I     { background: linear-gradient(90deg, #7c3aed, #7c3aed) !important; }
.nice-stat-ok   .nice-stat-ico { color: #10b981 !important; }
.nice-stat-ok   .nice-bar I     { background: linear-gradient(90deg, #059669, #10b981) !important; }
.nice-stat-nok  .nice-stat-ico { color: #ef4444 !important; }
.nice-stat-nok  .nice-bar I     { background: linear-gradient(90deg, #b91c1c, #ef4444) !important; }
.nice-stat-to   .nice-stat-ico { color: #d97706 !important; }
.nice-stat-to   .nice-bar I     { background: linear-gradient(90deg, #b45309, #d97706) !important; }
.nice-stat-rdr  .nice-stat-ico { color: #3b82f6 !important; }
.nice-stat-rdr  .nice-bar I     { background: linear-gradient(90deg, #1e40af, #3b82f6) !important; }
.nice-stat-usr  .nice-stat-ico { color: #3b82f6 !important; }
.nice-stat-usr  .nice-bar I     { background: linear-gradient(90deg, #1e40af, #3b82f6) !important; }
.nice-stat-up   .nice-stat-ico { color: #0ea5e9 !important; }

/* value flash on update */
.nice-stat-value.flash { animation: niceFlash .55s ease-out !important; }
@keyframes niceFlash {
	0%   { color: #fff !important; text-shadow: 0 0 14px rgba(125, 211, 252, 0.85); }
	100% { color: #0f172a !important; text-shadow: none !important; }
}
.nice-grad.flash { animation: none !important; }

/* Responsive */
@media (max-width: 900px) {
	.nice-dash-grid { grid-template-columns: repeat(auto-fit, minmax(130px, 1fr)) !important; }
	.nice-stat-value { font-size: 17px !important; }
}
@media (max-width: 520px) {
	.nice-dash-grid { grid-template-columns: repeat(2, 1fr) !important; }
}

/* ========================================================================
   FINAL POLISH PASS
   Ambience, table craft, form controls, panels and micro-interactions.
   Loaded after every page rule, so it refines all WebIf pages uniformly.
   ======================================================================== */

/* ---------------- 1. AMBIENCE ------------------------------------------- */
#wrapper {
	background-color: var(--bg) !important;
	background-image:
		radial-gradient(1200px 540px at 8% -8%, rgba(37,99,235,0.05), transparent 62%),
		radial-gradient(1000px 460px at 96% -6%, rgba(124,58,237,0.08), transparent 60%),
		radial-gradient(900px 520px at 50% 106%, rgba(8,145,178,0.06), transparent 62%),
		radial-gradient(circle at 1px 1px, rgba(148,163,184,0.055) 1px, transparent 1.5px) !important;
	background-size: auto, auto, auto, 26px 26px !important;
	background-repeat: no-repeat, no-repeat, no-repeat, repeat !important;
	background-attachment: fixed, fixed, fixed, scroll !important;
}

@keyframes nicePageIn {
	from { opacity: 0; transform: translateY(7px); }
	to   { opacity: 1; transform: translateY(0); }
}
#content { animation: nicePageIn .38s var(--ease) both !important; }

html { scrollbar-color: #3b4d70 #f1f5f9; scrollbar-width: thin; }

/* ---------------- 2. TAB CHROME ---------------------------------------- */
li.menu_selected {
	background-image:
		linear-gradient(135deg, rgba(37,99,235,0.85), rgba(30,64,175,0.85)) !important;
	backdrop-filter: blur(8px) !important;
	-webkit-backdrop-filter: blur(8px) !important;
	box-shadow: 0 4px 16px -4px rgba(37,99,235,0.35), inset 0 1px 0 rgba(255,255,255,0.35) !important;
}
li.menu_selected a { letter-spacing: .2px !important; }
li.menu:hover, li.configmenu:hover { box-shadow: inset 0 0 0 1px rgba(37,99,235,0.05) !important; }

#nav { box-shadow: var(--shadow-1), inset 0 1px 0 rgba(0,0,0,0.025) !important; }

/* ---------------- 3. TABLE CRAFT ---------------------------------------- */
table {
	transition: box-shadow .25s var(--ease), border-color .25s var(--ease) !important;
}
table:hover {
	border-color: #35507a !important;
	box-shadow: var(--shadow-3), 0 0 0 1px rgba(37,99,235,0.05) !important;
}

/* header alignment must follow the data cells below it */
th.centered,
th[class*='statuscol'],
th[class*='readercol'],
th[class*='usercol'],
th.servicescol1, th.servicescol2, th.servicescol3 { text-align: center !important; }
#dataTable th { text-align: center !important; }

/* richer header finish */
th {
	background-image: linear-gradient(180deg, #e2e8f0, #e2e8f0) !important;
	box-shadow: inset 0 1px 0 rgba(0,0,0,0.05), inset 0 -1px 0 rgba(0,0,0,0.30) !important;
}
th:hover { color: #1e40af !important; background-image: linear-gradient(180deg, #cbd5e1, #e2e8f0) !important; }

/* two-tier header (Readers/Users: ECM | EMM | LB | Action) */
table > thead > tr:first-child > th {
	background-image: linear-gradient(180deg, #e2e8f0, #f1f5f9) !important;
	color: #475569 !important;
	border-bottom: 1px solid rgba(0,0,0,0.10) !important;
}

/* numeric values line up in every table */
td, th { font-variant-numeric: tabular-nums !important; }

/* no double border under the last row */
table tr:last-child > td { border-bottom: 0 !important; }

/* zebra + hover: stronger than the legacy rules so state rows keep their colour */
table tbody tr:nth-child(even) > td { background-color: rgba(0,0,0,0.035) !important; }
table tbody tr:hover > td { background-color: rgba(37,99,235,0.07) !important; }
table tbody tr:hover > td:first-child { box-shadow: inset 3px 0 0 var(--primary-2) !important; }
table tbody tr:hover > td:not(:first-child) { box-shadow: none !important; }

/* status-page row types (server / reader / http / provider) */
table tbody tr.s > td { background-color: rgba(37,99,235,0.06) !important; }
table tbody tr.h > td { background-color: rgba(8,145,178,0.08) !important; }
table tbody tr.r > td { background-color: rgba(124,58,237,0.08) !important; }
table tbody tr.p > td { background-color: rgba(100,116,139,0.05) !important; }
table tbody tr.l > td, table tbody tr.n > td { background-color: rgba(100,116,139,0.07) !important; }
table tbody tr.c > td { background-color: transparent !important; }

/* readers / users connection states */
table tbody tr.r_connected > td { background-color: rgba(16,185,129,0.09) !important; }
table tbody tr.disabledreader > td { background-color: rgba(100,116,139,0.08) !important; }
table tbody tr.connected > td { background-color: rgba(8,145,178,0.09) !important; }
table tbody tr.online > td { background-color: rgba(16,185,129,0.09) !important; }
table tbody tr.offline > td { background-color: rgba(239,68,68,0.06) !important; }
table tbody tr.expired > td { background-color: rgba(239,68,68,0.08) !important; }
table tbody tr.disabled > td { background-color: rgba(100,116,139,0.08) !important; }
table tbody tr.e_valid > td { background-color: rgba(16,185,129,0.09) !important; }
table tbody tr.e_expired > td { background-color: rgba(217,119,6,0.08) !important; }
table tbody tr.e_header > td { background-color: rgba(100,116,139,0.08) !important; }
table tbody tr.a > td { background-color: rgba(16,185,129,0.10) !important; }

/* section header rows inside tables */
td.subheadline {
	background-image: linear-gradient(90deg, rgba(37,99,235,0.05), rgba(37,99,235,0.03) 55%, transparent) !important;
	box-shadow: inset 3px 0 0 var(--primary-2) !important;
}

/* sort carets: real CSS triangles instead of the stock 5px GIFs */
.sortable {
	background-image: none !important;
	padding-right: 20px !important;
}
table th.sortable, table#dataTable th.sortable { padding-right: 15px !important; }
.sortable:after {
	content: "" !important;
	position: absolute !important;
	top: 50% !important;
	right: 5px !important;
	width: 0 !important;
	height: 0 !important;
	margin-top: -2px !important;
	border-left: 3px solid transparent !important;
	border-right: 3px solid transparent !important;
	border-bottom: 4px solid rgba(148,163,184,0.45) !important;
	pointer-events: none !important;
	transition: border-color .18s var(--ease) !important;
}
.sortable:hover:after { border-bottom-color: var(--primary-2) !important; }
.sortable.sorting-asc { background-image: none !important; }
.sortable.sorting-asc:after { border-bottom-color: var(--cyan) !important; }
.sortable.sorting-desc { background-image: none !important; }
.sortable.sorting-desc:after {
	border-bottom: 0 !important;
	border-top: 4px solid var(--cyan) !important;
	margin-top: -3px !important;
}
.sorting-asc, .sorting-desc { background-color: rgba(37,99,235,0.05) !important; }

/* compact the very wide Readers/Users tables on narrower screens so the
   full 21/22-column grid stays readable instead of being cut off */
@media (max-width: 1720px) {
	#dataTable th, #dataTable td { padding: 4px 4px !important; font-size: 10px !important; }
	#dataTable th { font-size: 9px !important; letter-spacing: 0.3px !important; }
	table th.sortable, table#dataTable th.sortable { padding-right: 12px !important; }
	.sortable:after { right: 3px !important; }
}

/* empty-state rows */
table td.nice-empty {
	background-color: rgba(100,116,139,0.03) !important;
	background-image: repeating-linear-gradient(135deg, rgba(100,116,139,0.04) 0 8px, transparent 8px 16px) !important;
	font-style: normal !important;
	letter-spacing: 0.2px !important;
}

/* ---------------- 4. FORMS + BUTTONS ------------------------------------ */
input[type=text]:hover, input[type=password]:hover, select:hover, textarea:hover {
	border-color: #3a527a !important;
}
input[type=text]::placeholder, textarea::placeholder { color: var(--dim) !important; }
select option { background: var(--panel-2) !important; color: var(--text) !important; }

html input[type=button], html input[type=submit], html button {
	background-size: 200% 100% !important;
	background-position: 0% 50% !important;
	transition: background-position .35s var(--ease), transform .16s var(--ease), box-shadow .16s var(--ease) !important;
}
html input[type=button]:hover, html input[type=submit]:hover, html button:hover {
	background-position: 100% 50% !important;
}

/* config labels read as labels, not links */
table.config > tbody > tr > td:first-child:not(.subheadline),
table.configreader > tbody > tr > td:first-child:not(.subheadline),
table.configuser > tbody > tr > td:first-child:not(.subheadline) {
	color: #1e293b !important;
	font-weight: 600 !important;
}
table.config td > a:not([href]),
table.configreader td > a:not([href]),
table.configuser td > a:not([href]) { color: #1e293b !important; cursor: default !important; }

/* ---------------- 5. PANELS / PAGE PARTS -------------------------------- */
/* Services: one consistent width for the add bar and the list */
#addnewservice, #servicesedit {
	width: 100% !important;
	max-width: 760px !important;
	margin-left: auto !important;
	margin-right: auto !important;
}
#addnewservice th {
	background-image: linear-gradient(180deg, #e2e8f0, #e2e8f0) !important;
	color: var(--muted) !important;
	text-transform: none !important;
	letter-spacing: 0 !important;
	font-size: 12px !important;
	padding: 10px 14px !important;
	text-align: left !important;
}
#addnewservice th input[type=text] { width: 260px !important; margin: 0 8px !important; vertical-align: middle !important; }

/* Scripts: toolbar panel + terminal output */
#otherdropdown {
	padding: 12px 14px !important;
	background: linear-gradient(180deg, rgba(0,0,0,0.02), transparent) !important;
	border: 1px solid var(--border) !important;
	border-radius: var(--r) !important;
	box-shadow: var(--shadow-1) !important;
}
div.extract pre, div.extract pre.script {
	border-top: 2px solid rgba(59,130,246,0.5) !important;
	box-shadow: inset 0 2px 14px rgba(0,0,0,0.16), 0 0 0 1px rgba(37,99,235,0.04) !important;
}
#content div.extract pre, #content div.extract pre.script {
	border-top: 2px solid rgba(59,130,246,0.5) !important;
}

/* Live Log: framed terminal + level colouring (classes added by JSCRIPT.tpl) */
#livelog {
	box-shadow: inset 0 2px 16px rgba(0,0,0,0.16), 0 0 0 1px rgba(37,99,235,0.05) !important;
}
#livelogdata li { border-left: 2px solid transparent !important; padding-left: 6px !important; }
#livelogdata li.nice-log-err {
	border-left-color: var(--red) !important;
	background: rgba(239,68,68,0.06) !important;
	color: #fecaca !important;
}
#livelogdata li.nice-log-warn {
	border-left-color: var(--amber) !important;
	background: rgba(217,119,6,0.05) !important;
	color: #92400e !important;
}
#livelogdata li.nice-log-ok {
	border-left-color: var(--green) !important;
	background: rgba(16,185,129,0.05) !important;
}

/* Editor / file header */
textarea.editor { border-top: 2px solid rgba(59,130,246,0.5) !important; }
#content textarea.editor { border-top: 2px solid rgba(59,130,246,0.5) !important; }
#filename { box-shadow: inset 0 1px 0 rgba(0,0,0,0.04), 0 0 20px -8px rgba(59,130,246,0.6) !important; }

/* Danger page */
div.warning { box-shadow: 0 0 0 1px rgba(239,68,68,0.08), 0 18px 40px -24px rgba(239,68,68,0.8) !important; }

/* Icons */
img.icon { transition: transform .18s var(--ease), filter .18s var(--ease), background-color .18s var(--ease) !important; }
a:hover img.icon { transform: translateY(-1px) scale(1.1) !important; filter: drop-shadow(0 3px 6px rgba(0,0,0,0.16)) !important; }

/* ========================================================================
   SCROLLBAR
   ======================================================================== */
::-webkit-scrollbar { width: 10px !important; height: 10px !important; }
::-webkit-scrollbar-track { background: rgba(0,0,0,0.25) !important; }
::-webkit-scrollbar-thumb {
	background: linear-gradient(180deg, #3b4d70, #cbd5e1) !important;
	border-radius: 8px !important;
	border: 2px solid transparent !important;
	background-clip: padding-box !important;
}
::-webkit-scrollbar-thumb:hover { background: linear-gradient(180deg, #4a5f88, #35486b) !important; background-clip: padding-box !important; }

/* ========================================================================
   RESPONSIVE
   ======================================================================== */
@media (max-width: 900px) {
	#nav { padding-right: 10px !important; padding-bottom: 44px !important; }
	#nav li.pollselect { position: absolute !important; top: auto !important; bottom: 4px !important; right: 10px !important; transform: none !important; width: auto !important; justify-content: flex-end !important; padding: 0 !important; background: none !important; }
	#mainmenu { justify-content: flex-start !important; }
}

@media (max-width: 768px) {
	#nice-header { flex-direction: column !important; align-items: flex-start !important; gap: 10px !important; padding: 12px 14px !important; }
	.nice-userbar { gap: 8px !important; font-size: 10px !important; flex-wrap: wrap !important; }
	#content { padding: 14px 12px 22px !important; }
	table { font-size: 11px !important; }
	th, td { padding: 7px 10px !important; }
	th { font-size: 9px !important; letter-spacing: 0.4px !important; }
	li.menu a, li.menu_selected a { padding: 7px 12px !important; font-size: 11px !important; }
	#mainmenu { gap: 3px !important; padding: 5px !important; }
}

/* ========================================================================
   ACCESSIBILITY - reduced motion
   ======================================================================== */
@media (prefers-reduced-motion: reduce) {
	* { animation: none !important; transition: none !important; }
}
