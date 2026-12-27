<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
	"http://www.w3.org/TR/html4/loose.dtd">
<HTML>
<HEAD>
	<title>##HTTPOSCAMLABEL##</title>
	<meta http-equiv="Content-Type" content="text/html; charset=##HTTP_CHARSET##">
	<meta name="robots" content="noindex,nofollow">
	<meta http-equiv="language" content="##LANGUAGE##">
	<link href="favicon.ico" rel="icon" type="image/x-icon">
	<script type="text/javascript" src="##SRCJQUERY##"></script>
	<script type="text/javascript">
	/* ------------------------------------------------------------------
	   CACHE BUSTER
	   ------------------------------------------------------------------
	   oscam-emu builds have an EMPTY ##CS_SVN_VERSION##, so OSCAM serves
	   "site.css?v=" and "oscam.js?v=" - URLs that NEVER change. The browser
	   then keeps serving STALE css/js and template updates appear to have
	   no effect at all.

	   NICE_REV  -> bump this whenever CSS.tpl / JSCRIPT.tpl change
	   session  -> guarantees one fresh copy per browser session
	   ------------------------------------------------------------------ */
	var NICE_REV = 'amoled15';
	(function () {
		var v = NICE_REV;
		try {
			var s = sessionStorage.getItem('niceRev');
			if (!s) { s = String(Date.now()); sessionStorage.setItem('niceRev', s); }
			v = v + '.' + s;
		} catch (e) { v = v + '.' + String(Date.now()); }
		document.write('<link rel="stylesheet" type="text/css" href="site.css?v=' + v + '">');
		document.write('<script type="text/javascript" src="oscam.js?v=' + v + '"><\/script>');
	})();
	</script>
	<script type="text/javascript">var locale_decpoint = '##LOCALE_DECPOINT##';</script>

	<meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no">

	<style type="text/css">
	/* ========================================================================
	   NICE TEMPLATE - critical inline CSS (fallback + high priority rules)
	   Full design system lives in CSS.tpl (served as site.css).
	   ======================================================================== */
	* { margin: 0 !important; padding: 0 !important; }

	/* Border-box on layout containers prevents horizontal overflow */
	#wrapper, #nice-header, #content, #subnav, #nav, #main, #mainmenu, #footer, table {
		box-sizing: border-box !important;
	}

	/* position:relative anchors div.logo inside #wrapper */
	#wrapper { position: relative !important; min-height: 100% !important; background: #000000 !important; }

	body {
		font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif !important;
		font-size: 12px !important;
		text-align: left !important;
		line-height: 1.45 !important;
		background-color: #000000 !important;
		color: #f2f2f2 !important;
		margin: 0 !important;
		padding: 0 !important;
	}
	li { list-style: none !important; }
	#content { padding: 18px 20px 28px !important; background: transparent !important; overflow-x: auto !important; }

	a { text-decoration: none !important; color: #e0e0e0 !important; }
	a:link, a:visited, a:active { color: #e0e0e0 !important; }
	a:hover { color: #b3b3b3 !important; }

	/* ========================================================================
	   TOOLTIP - hides entitlement/cardok list by default (OSCAM behaviour)
	   ======================================================================== */
	a.tooltip, a.tooltip1 { position: relative !important; cursor: default !important; }
	a.tooltip span, a.tooltip1 span { display: none !important; z-index: 99 !important; white-space: nowrap !important; }
	a.tooltip1 { color: #e0e0e0 !important; }
	a:hover span {
		display: block !important; position: absolute !important; top: 1.2em !important; right: 1em !important;
		padding: 8px 12px !important; font-weight: normal !important; text-align: left !important;
		background-color: #050505 !important; border: 1px solid #141414 !important;
		color: #f2f2f2 !important; border-radius: 10px !important;
		box-shadow: 0 18px 40px -12px rgba(0,0,0,0.65) !important;
		font-size: 11px !important; line-height: 1.6 !important; z-index: 50 !important;
	}
	span a { text-align: center !important; }
	td.statuscol4 a, td.statuscol9 a, td.statuscol13 a { text-align: center !important; }

	/* ========================================================================
	   HEADER BAR (injected into #wrapper by the script below)
	   ======================================================================== */
	#nice-header {
		position: relative !important;
		display: grid !important;
		grid-template-columns: minmax(0,1fr) auto minmax(0,1fr) !important;
		align-items: center !important;
		gap: 14px !important;
		padding: 11px 20px !important;
		margin: 14px 20px 16px 20px !important;
		background: var(--bg) !important;
		border: 1px solid #141414 !important; border-radius: 14px !important;
		box-shadow: 0 4px 16px -4px rgba(0,0,0,0.55), inset 0 1px 0 rgba(255,255,255,0.025) !important;
		overflow: hidden !important;
	}
	#nice-header:before {
		content: "" !important; position: absolute !important;
		top: 0 !important; left: 0 !important; right: 0 !important; height: 2px !important;
		background: linear-gradient(90deg, #ffffff, #ffffff, #b3b3b3, #e0e0e0, #ffffff) !important;
		background-size: 300% 100% !important; opacity: .95 !important;
		animation: niceHdrStripe 9s linear infinite !important;
	}
	@keyframes niceHdrStripe {
		0%   { background-position: 0% 0; }
		100% { background-position: 300% 0; }
	}
	#nice-header:after {
		content: "" !important; position: absolute !important; inset: 0 !important;
		background-image:
			linear-gradient(rgba(255,255,255,0.01) 1px, transparent 1px),
			linear-gradient(90deg, rgba(255,255,255,0.01) 1px, transparent 1px) !important;
		background-size: 26px 26px !important; pointer-events: none !important;
	}

	.nice-hdr-left {
		display: flex !important; align-items: center !important; gap: 12px !important;
		min-width: 0 !important; position: relative !important; z-index: 2 !important;
	}
	.nice-real-logo {
		display: inline-flex !important; align-items: center !important; flex: 0 0 auto !important;
		filter: drop-shadow(0 0 10px rgba(255,255,255,0.55)) drop-shadow(0 4px 10px rgba(0,0,0,0.6)) !important;
		transition: transform .25s ease, filter .25s ease !important;
	}
	A.nice-real-logo { text-decoration: none !important; line-height: 0 !important; }
	.nice-real-logo svg {
		display: block !important; height: 38px !important; width: auto !important;
		max-height: 38px !important; min-width: 38px !important;
	}
	.nice-hdr-sep {
		width: 1px !important; height: 30px !important; flex: 0 0 auto !important;
		background: linear-gradient(180deg, transparent, #141414, transparent) !important;
	}
	.nice-hdr-brand { display: flex !important; flex-direction: column !important; gap: 1px !important; min-width: 0 !important; }
	.nice-hdr-title {
		font-size: 17px !important; font-weight: 800 !important; color: #fff !important;
		letter-spacing: -0.4px !important; text-shadow: 0 1px 3px rgba(0,0,0,0.6) !important;
		white-space: nowrap !important;
	}
	.nice-hdr-sub {
		font-size: 9px !important; font-weight: 700 !important; letter-spacing: 1.3px !important;
		text-transform: uppercase !important; color: #e0e0e0 !important; white-space: nowrap !important;
	}

	.nice-hdr-center {
		display: flex !important; flex-direction: column !important; align-items: center !important;
		gap: 0 !important; position: relative !important; z-index: 2 !important; padding: 1px 20px !important;
	}
	.nice-hdr-kicker {
		font-size: 8.5px !important; font-weight: 800 !important; letter-spacing: 2.6px !important;
		text-transform: uppercase !important; color: #e0e0e0 !important; white-space: nowrap !important;
		margin-bottom: 1px !important; text-shadow: 0 0 12px rgba(255,255,255,0.45) !important;
	}
	.nice-hdr-center:before {
		content: "" !important; position: absolute !important; inset: -8px -4px !important;
		background: radial-gradient(ellipse at center, rgba(255,255,255,0.16), transparent 72%) !important;
		border-radius: 999px !important;
	}
	.nice-hdr-center-title {
		font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important;
		font-size: 20px !important; font-weight: 800 !important; letter-spacing: -0.2px !important;
		line-height: 1.15 !important;
		background: linear-gradient(90deg, #b3b3b3, #b3b3b3) !important;
		-webkit-background-clip: text !important; background-clip: text !important;
		-webkit-text-fill-color: transparent !important; color: transparent !important;
		white-space: nowrap !important;
	}
	.nice-hdr-center-sub {
		font-size: 8px !important; font-weight: 700 !important; letter-spacing: 1.6px !important;
		text-transform: uppercase !important; color: #64748b !important; white-space: nowrap !important;
	}

	.nice-hdr-right {
		display: flex !important; align-items: center !important; justify-content: flex-end !important;
		gap: 8px !important; min-width: 0 !important; position: relative !important; z-index: 2 !important;
	}
	.nice-hdr-chip {
		display: inline-flex !important; align-items: center !important; gap: 7px !important;
		background: rgba(255,255,255,0.015) !important; border: 1px solid rgba(255,255,255,0.03) !important;
		border-radius: 20px !important; padding: 5px 13px !important;
		font-size: 11px !important; color: #b3b3b3 !important;
		font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important; white-space: nowrap !important;
	}
	.nice-chip-ico { width: 12px !important; height: 12px !important; flex: 0 0 auto !important; opacity: .85 !important; }
	.nice-hdr-box { color: #f2f2f2 !important; font-weight: 700 !important; }
	.nice-hdr-clock SPAN { font-weight: 700 !important; color: #f2f2f2 !important; letter-spacing: .5px !important; }
	.nice-hdr-clock I {
		width: 6px !important; height: 6px !important; border-radius: 50% !important;
		background: #e0e0e0 !important; box-shadow: 0 0 0 3px rgba(255,255,255,0.10) !important;
		animation: nicePulse 2.4s infinite !important; flex: 0 0 auto !important; display: block !important;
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
	

	.nice-logo { display: flex !important; align-items: center !important; gap: 12px !important; }
	.oscam-logo {
		width: 34px !important; height: 34px !important; border-radius: 10px !important;
		background: linear-gradient(135deg, #2a2a2a, #1a1a1a) !important;
		display: flex !important; align-items: center !important; justify-content: center !important;
		font-size: 19px !important; font-weight: 800 !important; color: #fff !important;
		box-shadow: 0 0 0 1px rgba(255,255,255,0.05), 0 6px 18px -6px rgba(255,255,255,0.8) !important;
	}
	.oscam-title { font-size: 17px !important; font-weight: 700 !important; color: #fff !important; letter-spacing: -0.4px !important; }
	.nice-userbar {
		display: flex !important; align-items: center !important; gap: 10px !important;
		font-size: 11px !important; color: #b3b3b3 !important; white-space: nowrap !important;
	}
	.nice-userbar .sep { display: none !important; }
	@keyframes nicePulse {
		0%, 100% { opacity: 1; box-shadow: 0 0 0 3px rgba(255,255,255,0.10); }
		50%      { opacity: .45; box-shadow: 0 0 0 6px rgba(255,255,255,0.05); }
	}

	div.logo { display: none !important; }

	/* ========================================================================
	   MAIN TABS
   ======================================================================== */
	#main { position: relative !important; margin: 0 0 12px 0 !important; padding: 0 !important; }
	#mainmenu {
		display: flex !important; flex-wrap: wrap !important; justify-content: center !important;
		align-items: stretch !important; gap: 4px !important;
		width: 100% !important; height: auto !important; padding: 6px !important; margin: 0 0 12px 0 !important;
		background: linear-gradient(180deg, #000000, rgba(0,0,0,0.55)) !important;
		border: 1px solid #141414 !important; border-radius: 10px !important;
		box-shadow: 0 4px 16px -4px rgba(0,0,0,0.55), inset 0 1px 0 rgba(255,255,255,0.015) !important;
		white-space: nowrap !important; overflow-x: auto !important; position: static !important;
	}
	#mainmenu li {
		display: block !important; margin: 0 !important; padding: 0 !important;
		font-size: 12px !important; font-weight: 700 !important; line-height: normal !important;
		border-radius: 8px !important;
		transition: background .2s cubic-bezier(0.4,0,0.2,1), transform .2s cubic-bezier(0.4,0,0.2,1), box-shadow .2s cubic-bezier(0.4,0,0.2,1) !important;
	}
	li.menu a, li.menu a:hover, li.menu_selected a, li.menu_selected a:hover {
		display: block !important; color: #b3b3b3 !important; background: transparent !important;
		font-size: 12px !important; font-weight: 600 !important; padding: 8px 16px !important;
		border-radius: 8px !important; border: none !important; text-decoration: none !important;
		text-align: center !important; white-space: nowrap !important;
		transition: color .2s cubic-bezier(0.4,0,0.2,1), background .2s cubic-bezier(0.4,0,0.2,1) !important;
	}
	li.menu:hover, li.configmenu:hover { background: rgba(255,255,255,0.10) !important; transform: translateY(-1px) !important; }
	li.menu:hover a, li.configmenu:hover a { color: #b3b3b3 !important; }
	li.menu_selected {
		background: linear-gradient(135deg, #1a1a1a, #0a0a0a) !important;
		border: 1px solid #ffffff !important;
		box-shadow: 0 0 0 1px #ffffff, inset 0 1px 0 rgba(255,255,255,0.15) !important;
		transform: translateY(-1px) !important;
	}
	li.menu_selected a, li.menu_selected a:hover { color: #fff !important; background: transparent !important; }

	/* ========================================================================
	   SUBNAV + POLLING
   ======================================================================== */
	#subnav { margin: 0 0 14px 0 !important; padding: 0 !important; }
	#nav {
		display: block !important; width: 100% !important; height: auto !important; min-height: 34px !important;
		padding: 6px 140px 6px 10px !important; margin: 0 !important;
		background: rgba(0,0,0,0.65) !important; border: 1px solid #141414 !important;
		border-radius: 10px !important; box-shadow: 0 1px 2px rgba(0,0,0,0.4) !important;
		white-space: normal !important; text-align: center !important; overflow: visible !important; position: relative !important;
	}
	#nav li { display: inline-block !important; position: relative !important; margin: 0 2px !important; padding: 0 !important; font-size: 11px !important; line-height: normal !important; vertical-align: middle !important; border-radius: 7px !important; }
	#nav li > b { display: inline-block !important; padding: 5px 10px !important; color: #b3b3b3 !important; font-weight: 600 !important; font-size: 11px !important; }
	#nav li A, li.configmenu a, li.configmenu a:hover, li.configmenu_selected a, li.configmenu_selected a:hover {
		display: inline-block !important; color: #b3b3b3 !important; background: transparent !important;
		font-size: 11px !important; font-weight: 600 !important; padding: 6px 8px !important;
		border-radius: 7px !important; border: none !important; text-decoration: none !important;
		text-align: center !important; white-space: nowrap !important;
	}
	#nav li A:hover, li.configmenu:hover A { color: #b3b3b3 !important; background: rgba(255,255,255,0.12) !important; text-decoration: none !important; }
	li.configmenu_selected { background: #1a1a1a !important; border: 1px solid #ffffff !important; box-shadow: inset 0 0 0 1px #ffffff !important; }
	li.configmenu_selected a { color: #e0e0e0 !important; }

	#nav li.pollselect {
		position: absolute !important; right: 8px !important; top: 50% !important; bottom: auto !important;
		transform: translateY(-50%) !important; float: none !important; margin: 0 !important;
		padding: 0 0 0 12px !important; font-size: 11px !important; color: #b3b3b3 !important;
		text-align: right !important; white-space: nowrap !important;
		display: flex !important; align-items: center !important; gap: 4px !important;
		background: linear-gradient(90deg, rgba(0,0,0,0), rgba(0,0,0,0.95) 25%) !important;
	}
	input[type=text].pintervall {
		font-size: 12px !important; font-weight: 600 !important; width: 46px !important; min-width: 46px !important;
		flex: 0 0 auto !important; height: 22px !important;
		color: #f2f2f2 !important; background: rgba(0,0,0,0.35) !important; border: 1px solid #141414 !important;
		border-radius: 6px !important; text-align: center !important; margin: 0 2px !important; padding: 0 !important;
	}
	#inc, #polling, #dec, .regexbutton {
		margin: 0 1px !important; border: 1px solid rgba(255,255,255,0.03) !important; color: #fff !important;
		cursor: pointer !important; border-radius: 6px !important; font-size: 13px !important; font-weight: 700 !important;
		width: 24px !important; height: 24px !important; line-height: 0 !important; padding: 0 !important;
		box-shadow: 0 2px 8px -2px rgba(255,255,255,0.08), inset 0 1px 0 rgba(255,255,255,0.15) !important;
	}
	#inc, #dec, .regexbutton { background: linear-gradient(135deg, #1a1a1a, #0a0a0a) !important; border: 1px solid #ffffff !important; }
	#inc[disabled], #dec[disabled] { color: #64748b !important; cursor: inherit !important; background: linear-gradient(135deg, #1a1a1a, #141414) !important; box-shadow: none !important; }
	.pollingenabled { background-image: url(image?i=ICSTOP) !important; background-repeat: no-repeat !important; background-position: center !important; background-color: #1a1a1a !important; border: 1px solid #ffffff !important; }
	.pollingdisabled { background-image: url(image?i=ICSTART) !important; background-repeat: no-repeat !important; background-position: center !important; background-color: #1a1a1a !important; border: 1px solid #ffffff !important; }
	#poll button { vertical-align: middle !important; }
	#picolor { background-color: #1a1a1a !important; border: 1px solid #ffffff !important; }

	/* ========================================================================
	   LIVE LOG (critical - inline so it works even with a stale site.css)
	   ======================================================================== */
	#livelog {
		resize: vertical !important; height: 574px !important; max-width: 1500px !important;
		overflow-y: auto !important; overflow-x: hidden !important;
		margin: 1px auto 15px !important; padding: 0 6px !important;
		border: 1px solid #141414 !important; border-radius: 10px !important;
		background: #060b16 !important; color: #cbd5e1 !important;
		box-shadow: inset 0 2px 12px rgba(0,0,0,0.55) !important;
	}
	#livelogdata { white-space: pre !important; font-family: ui-monospace, Menlo, monospace !important; font-size: 11px !important; color: #cbd5e1 !important; }
	#livelogdata li { padding: 1px 4px !important; border-bottom: 1px solid rgba(255,255,255,0.015) !important; }
	#chart { position: relative !important; width: 100% !important; }
	#charthead { height: 18px !important; }
	#graph { width: 100% !important; }

	/* Option tables fill the content width */
	table.config, table.configreader, table.configuser { width: 100% !important; max-width: none !important; white-space: normal !important; }
	table.config td:first-child, table.configreader td:first-child, table.configuser td:first-child { width: 30% !important; min-width: 210px !important; }
	.config td, .configreader td, .configuser td { height: 26px !important; }

	/* ---------------- READERS / USERS DATA TABLES ---------------- */
	table.readers th, table.readers td, table.users th, table.users td { overflow-wrap: normal !important; padding: 5px 6px !important; font-size: 11px !important; }
	table.readers th, table.users th { font-size: 9px !important; letter-spacing: 0.4px !important; }
	table.readers td, table.users td { white-space: nowrap !important; }
	table.readers th, table.users th { white-space: normal !important; line-height: 1.35 !important; }
	table.readers td.readercol1, table.users td.usercol1 { white-space: normal !important; max-width: 170px !important; overflow-wrap: break-word !important; }
	table.readers td.readercol13, table.readers td.readercol14, table.readers td.readercol15, table.readers td.readercol16 { padding: 5px 6px !important; }

	/* ---------------- FILE EDITOR (files.html) ---------------- */
	textarea.editor { display: block !important; width: 100% !important; max-width: 1500px !important; height: 556px !important; min-height: 240px !important; margin: 0 auto 12px !important; padding: 10px 12px !important; font-family: ui-monospace, Menlo, monospace !important; font-size: 12px !important; line-height: 1.55 !important; color: #cbd5e1 !important; background: #060b16 !important; border: 1px solid #141414 !important; border-radius: 10px !important; box-shadow: inset 0 2px 12px rgba(0,0,0,0.55) !important; resize: vertical !important; white-space: pre !important; overflow: auto !important; }
	#filename { display: block !important; font-size: 15px !important; font-weight: 700 !important; color: #f2f2f2 !important; margin: 0 0 12px 0 !important; padding: 8px 14px !important; background: rgba(255,255,255,0.10) !important; border-left: 3px solid #ffffff !important; border-radius: 0 6px 6px 0 !important; font-family: ui-monospace, Menlo, monospace !important; }
	#filesubmit { margin: 0 0 12px 0 !important; color: #e0e0e0 !important; font-size: 12px !important; font-weight: 600 !important; }
	div.filterform { margin: 0 0 12px 0 !important; display: flex !important; align-items: center !important; gap: 8px !important; flex-wrap: wrap !important; }
	div.filterform select { min-width: 220px !important; }
	div.logmenu { margin: 0 0 12px 0 !important; display: flex !important; align-items: center !important; gap: 8px !important; flex-wrap: wrap !important; }
	a.drop { display: inline-flex !important; align-items: center !important; gap: 5px !important; }

	/* ========================================================================
	   PAGE-SPECIFIC: Failban / CacheEX / Scripts / Shutdown / Services
	   ======================================================================== */
	table thead tr:first-child th[colspan]:not([colspan="1"]), table > tr:first-child th[colspan]:not([colspan="1"]) { background: linear-gradient(90deg, rgba(255,255,255,0.20), rgba(255,255,255,0.05) 55%, transparent) !important; color: #e0e0e0 !important; font-size: 11px !important; text-transform: none !important; letter-spacing: 0.3px !important; text-align: left !important; padding: 9px 14px !important; }
	table.failban { width: 100% !important; max-width: 1150px !important; }
	table.failban th, table.failban td { text-align: center !important; white-space: nowrap !important; }
	#searchTable table, table.cacheex { width: 100% !important; max-width: 420px !important; }
	#searchTable th { padding: 0 !important; background: transparent !important; border: none !important; }
	#searchTable input.search_box, table.cacheex input.search_box, input.search_box { width: 100% !important; background: rgba(0,0,0,0.30) !important; border: 1px solid #141414 !important; border-radius: 6px !important; color: #f2f2f2 !important; padding: 8px 12px !important; }
	table#dataTable.stats { width: 100% !important; }
	table#dataTable.stats th, table#dataTable.stats td { white-space: nowrap !important; padding: 6px 9px !important; font-size: 11px !important; }
	table#dataTable.stats th { font-size: 9px !important; }
	table#cachexstats { width: 100% !important; max-width: 1150px !important; }
	#otherdropdown { margin: 0 0 14px 0 !important; display: flex !important; align-items: center !important; gap: 10px !important; flex-wrap: wrap !important; }
	#otherdropdown select#scriptselect { min-width: 260px !important; height: 32px !important; }
	div.extract { width: 100% !important; max-width: 1150px !important; }
	div.extract pre, div.extract pre.script { background: #060b16 !important; color: #cbd5e1 !important; border: 1px solid #141414 !important; border-radius: 10px !important; padding: 10px 12px !important; min-height: 130px !important; font-family: ui-monospace, Menlo, monospace !important; }
	div.warning { margin: 0 0 16px 0 !important; padding: 16px 20px !important; background: #000000 !important; border: 1px solid rgba(255,255,255,0.35) !important; border-left: 4px solid #e0e0e0 !important; border-radius: 10px !important; color: #cccccc !important; }
	div.warning h4 { color: #b3b3b3 !important; font-size: 15px !important; margin: 14px 0 0 0 !important; }
	form input[name="action"][value="Shutdown"] { background: linear-gradient(135deg, #1a1a1a, #0a0a0a) !important; border: 1px solid #ffffff !important; padding: 9px 22px !important; }
	form input[name="action"][value="Restart"] { background: linear-gradient(135deg, #1a1a1a, #0a0a0a) !important; border: 1px solid #ffffff !important; padding: 9px 22px !important; }
	td.nice-empty { text-align: center !important; padding: 30px 12px !important; color: #b3b3b3 !important; font-style: italic !important; font-size: 13px !important; background: rgba(148,163,184,0.05) !important; }

	/* ========================================================================
	   BUTTONS
   ======================================================================== */
	input[type=button], input[type=submit], button {
		-webkit-appearance: none !important; display: inline-flex !important;
		align-items: center !important; justify-content: center !important; gap: 6px !important;
		border-radius: 8px !important; border: 1px solid rgba(255,255,255,0.03) !important;
		cursor: pointer !important; text-align: center !important; padding: 7px 16px !important;
		margin: 3px !important; width: auto !important; height: auto !important; color: #fff !important;
		background: linear-gradient(135deg, #1a1a1a, #0a0a0a) !important; border: 1px solid #ffffff !important; font-size: 12px !important; font-weight: 600 !important;
		box-shadow: 0 2px 8px -2px rgba(255,255,255,0.7), inset 0 1px 0 rgba(255,255,255,0.07) !important;
		transition: transform .16s cubic-bezier(0.4,0,0.2,1), box-shadow .16s cubic-bezier(0.4,0,0.2,1) !important;
	}
	input[type=button]:hover, input[type=submit]:hover, button:hover {
		transform: translateY(-1px) !important;
		box-shadow: 0 8px 20px -6px rgba(255,255,255,0.85), inset 0 1px 0 rgba(255,255,255,0.25) !important; color: #fff !important;
	}
	input[type=button]:active, input[type=submit]:active, button:active {
		transform: translateY(0) !important; box-shadow: 0 1px 3px rgba(0,0,0,0.45), inset 0 2px 6px rgba(0,0,0,0.35) !important;
	}

	/* ========================================================================
	   TABLES
   ======================================================================== */
	table {
		border-collapse: separate !important; border-spacing: 0 !important;
		border: 1px solid #141414 !important; border-radius: 10px !important;
		margin: 0 0 18px 0 !important; width: 100% !important; background: #000000 !important;
		box-shadow: 0 4px 16px -4px rgba(0,0,0,0.55) !important; color: #f2f2f2 !important;
		font-size: 12px !important; overflow: visible !important;
	}
	table.infotable { width: 100% !important; white-space: normal !important; background: transparent !important; border: none !important; box-shadow: none !important; }
	tr:first-child td:first-child, tr:first-child th:first-child { border-top-left-radius: 10px !important; }
	tr:first-child td:last-child,  tr:first-child th:last-child  { border-top-right-radius: 10px !important; }
	tr:last-child td:first-child,  tr:last-child th:first-child  { border-bottom-left-radius: 10px !important; }
	tr:last-child td:last-child,   tr:last-child th:last-child   { border-bottom-right-radius: 10px !important; }

	th {
		position: sticky !important; top: 0 !important; z-index: 3 !important;
		height: auto !important; padding: 9px 14px !important;
		color: #b3b3b3 !important;
		font-size: 10px !important; text-transform: uppercase !important; letter-spacing: 0.7px !important;
		font-weight: 700 !important; text-align: left !important; border-bottom: 1px solid #141414 !important;
		border-right: 1px solid rgba(255,255,255,0.015) !important; white-space: normal !important;
		overflow-wrap: break-word !important;
	}
	th:last-child { border-right: none !important; }
	td {
		height: auto !important; padding: 8px 14px !important; background: transparent !important;
		border-bottom: 1px solid rgba(255,255,255,0.015) !important; border-right: 1px solid rgba(255,255,255,0.012) !important;
		color: #f2f2f2 !important; vertical-align: middle !important; font-size: 12px !important;
		overflow-wrap: break-word !important;
	}
	td:last-child { border-right: none !important; }
	td.subheadline {
		height: auto !important; padding: 10px 14px !important;
		color: #e0e0e0 !important; text-align: left !important; border-bottom: 1px solid #141414 !important;
		font-weight: 700 !important; overflow: hidden !important;
	}
	td.subheadline p { float: left !important; text-align: left !important; margin: 0 !important; font-weight: 700 !important; font-size: 12px !important; line-height: 24px !important; }
	td.subheadline > div { float: right !important; margin: 0 !important; display: flex !important; align-items: center !important; gap: 6px !important; }
	td.subheadline input[type="button"] { float: none !important; margin: 0 !important; width: auto !important; padding: 5px 13px !important; vertical-align: middle !important; }
	td.centered, td[class*='statuscol'], td[class*='usercol'], td[class*='readercol'] { text-align: center !important; }

	/* Status pills (created by niceEnhance) */
	.status-pill {
		display: inline-block !important; padding: 3px 10px !important; border-radius: 20px !important;
		font-size: 10px !important; font-weight: 700 !important; text-transform: uppercase !important;
		letter-spacing: 0.4px !important; line-height: 1.5 !important; border: 1px solid transparent !important; white-space: nowrap !important;
	}
	.status-ok    { background: rgba(255,255,255,0.10) !important; color: #e0e0e0 !important; border-color: rgba(255,255,255,0.35) !important; }
	.status-err   { background: rgba(255,255,255,0.10) !important; color: #e0e0e0 !important; border-color: rgba(255,255,255,0.20) !important; }
	.status-warn  { background: rgba(255,255,255,0.16) !important; color: #e0e0e0 !important; border-color: rgba(255,255,255,0.35) !important; }
	.status-info  { background: rgba(255,255,255,0.16) !important; color: #ffffff !important; border-color: rgba(255,255,255,0.35) !important; }
	.status-muted { background: rgba(148,163,184,0.14) !important; color: #b3b3b3 !important; border-color: rgba(148,163,184,0.30) !important; }

	/* DIV / PANELS */
	div.log, div#livelog, textarea.editor, div.sidlist {
		font-family: ui-monospace, SFMono-Regular, Menlo, monospace !important; text-align: left !important;
		border: 1px solid #141414 !important; border-radius: 10px !important;
		background: #060b16 !important; color: #cbd5e1 !important;
	}
	div.info { max-width: 100% !important; white-space: normal !important; margin: 16px auto 0 !important; }
	#newinsert, .exp, .cwc, .acas, .grp, .hidden { display: none !important; }

	/* INPUTS */
	input, textarea { -moz-box-sizing: border-box !important; box-sizing: border-box !important; }
	input[type=checkbox] { cursor: pointer !important; vertical-align: text-bottom !important; margin-right: 5px !important; }
	input[type=text], input[type=password], select, textarea {
		background: rgba(0,0,0,0.28) !important; border: 1px solid #141414 !important; color: #f2f2f2 !important;
		padding: 6px 11px !important; border-radius: 6px !important; font-size: 12px !important;
		box-shadow: inset 0 1px 3px rgba(0,0,0,0.35) !important;
	}
	input[type=text]:focus, select:focus, textarea:focus { outline: none !important; border-color: #ffffff !important; box-shadow: 0 0 0 3px rgba(255,255,255,0.18) !important; }
	input[type=text] { width: 380px !important; }
	.readers input[type=text], .users input[type=text] { text-align: center !important; background: rgba(0,0,0,0.28) !important; width: 180px !important; }
	label { display: inline-block !important; margin-bottom: 4px !important; font-size: 11px !important; color: #b3b3b3 !important; font-weight: 600 !important; }

	/* IMAGES */
	img { border: 0 solid !important; }
	img.icon { border-radius: 6px !important; width: 22px !important; height: 22px !important; max-height: 22px !important; background-color: #1a1a1a !important; border: 1px solid #ffffff !important; }
	img.statususericon, img.protoicon, img.usericon, img.readericon { min-height: 15px !important; height: auto !important; max-height: 22px !important; max-width: 150px !important; }
	td.readercol0 a img.icon, td.usercol0 a img.icon { background-color: #1a1a1a !important; border: 1px solid #ffffff !important; }
	a img.icon { background-color: #1a1a1a !important; border: 1px solid #ffffff !important; }
	a:hover img.icon { background-color: #e0e0e0 !important; }
	span.span_notifier { margin-left: 2px !important; padding: 1px 4px !important; color: #fff !important; background: linear-gradient(135deg, #1a1a1a, #0a0a0a) !important; border: 1px solid #ffffff !important; border-radius: 4px !important; font-size: 9px !important; font-weight: 700 !important; }
	span.idlesec_normal, span.idlesec_alert { font-size: 9px !important; color: #e0e0e0 !important; }
	span.global_conf { font-size: 12px !important; cursor: default !important; padding: 4px !important; color: #e0e0e0 !important; }
	.span, span { text-align: center !important; }

	/* FOOTER */
	#footer {
		position: relative !important; bottom: auto !important; width: auto !important;
		margin: 22px 20px 20px 20px !important; padding: 16px 20px 20px !important;
		background: linear-gradient(135deg, #000000, #000000) !important;
		border: 1px solid #141414 !important; border-radius: 14px !important;
		box-shadow: 0 4px 16px -4px rgba(0,0,0,0.55), inset 0 1px 0 rgba(255,255,255,0.015) !important;
		font-size: 11px !important; color: #64748b !important;
	}
	.nice-spec {
		border: 1px solid #141414 !important; border-radius: 10px !important;
		background: rgba(255,255,255,0.018) !important; padding: 18px 20px !important;
	}
	.nice-spec-brand { border-right: 1px solid rgba(255,255,255,0.025) !important; padding-right: 22px !important; }
	.nice-kv { display: flex !important; align-items: baseline !important; gap: 8px !important; }
	.nice-lead { flex: 1 1 auto !important; min-width: 12px !important; border-bottom: 1px dotted rgba(148,163,184,0.28) !important; }
	.nice-v { font-family: ui-monospace, Menlo, monospace !important; font-size: 11px !important; font-weight: 600 !important; color: #b3b3b3 !important; white-space: nowrap !important; }
	.nice-footer-bar {
		display: flex !important; align-items: center !important; justify-content: space-between !important;
		gap: 12px !important; margin: 14px 0 0 0 !important; padding: 12px 0 0 0 !important;
		border-top: 1px solid rgba(255,255,255,0.025) !important;
	}
	.nice-footer-note { font-size: 10px !important; color: #64748b !important; letter-spacing: .4px !important; }
	#footer:before {
		content: "" !important; position: absolute !important;
		top: 0 !important; left: 0 !important; right: 0 !important; height: 2px !important;
		background: linear-gradient(90deg, #ffffff, #ffffff, #b3b3b3, #ffffff) !important; opacity: .55 !important;
	}
	/* jump pills: BOTTOM under tabs + TOP under footer table - identical style */
	div.bottom_link, #footer .top_link {
		display: flex !important; align-items: center !important; margin: 0 !important; padding: 0 !important;
	}
	div.bottom_link A, #footer .top_link A {
		display: inline-flex !important; align-items: center !important; justify-content: center !important;
		gap: 6px !important; padding: 6px 14px !important;
		border: 1px solid #141414 !important; border-radius: 20px !important;
		background: rgba(255,255,255,0.015) !important; color: #b3b3b3 !important;
		text-decoration: none !important; font-family: ui-monospace, Menlo, monospace !important;
		font-size: 10px !important; font-weight: 700 !important; letter-spacing: 1px !important;
		line-height: 1 !important; text-transform: uppercase !important;
	}
	div.bottom_link A:hover, #footer .top_link A:hover {
		color: #fff !important; border-color: rgba(255,255,255,0.55) !important;
		background: rgba(255,255,255,0.16) !important;
	}
	div.bottom_link A:before, #footer .top_link A:before {
		position: static !important; left: auto !important; top: auto !important;
		margin: 0 !important; font-size: 9px !important; font-weight: 400 !important;
		line-height: 1 !important; display: inline-block !important;
	}
	div.bottom_link A:before { content: "\25BC" !important; }
	#footer .top_link A:before { content: "\25B2" !important; }
	#main > div.bottom_link { justify-content: flex-end !important; margin: -2px 20px 6px 0 !important; }
	#footer li { margin: 5px !important; }
	.textfooter { list-style: none !important; display: flex !important; flex-wrap: wrap !important; gap: 8px 20px !important; margin: 0 !important; padding: 0 !important; }
	.textfooter LI { color: #b3b3b3 !important; margin: 0 !important; }
	.textfooter LI B { color: #b3b3b3 !important; font-weight: 700 !important; }
	.textfooter ul { list-style: none !important; margin: 0 !important; padding: 0 !important; }
	#console { width: 220px !important; color: #ffffff !important; font: 10px ui-monospace, Menlo, monospace !important; overflow: auto !important; position: absolute !important; bottom: 0 !important; right: 70px !important; background: rgba(0,0,0,0.55) !important; padding: 10px !important; margin: 12px !important; height: 60px !important; text-align: left !important; text-transform: uppercase !important; visibility: hidden !important; border: 1px solid #141414 !important; border-radius: 10px !important; }

	/* YELLOW KILL */
	body[bgcolor], table[bgcolor], tr[bgcolor], td[bgcolor] { background: transparent !important; }
	[bgcolor="#FFFFE0"], [bgcolor="#FFF8DC"], [bgcolor="lightyellow"], [bgcolor="#ffffe0"] { background: #000000 !important; }

	/* ========================================================================
	   FOOTER SYSTEM DASHBOARD
	   ======================================================================== */
	.nice-dash {
		margin: 0 0 16px 0 !important;
		padding: 12px 14px 14px 14px !important;
		background: linear-gradient(180deg, rgba(255,255,255,0.015), transparent 55%) !important;
		border: 1px solid var(--border) !important;
		border-radius: var(--r) !important;
		box-shadow: inset 0 1px 0 rgba(255,255,255,0.015) !important;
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
		background: rgba(255,255,255,0.10) !important;
		border: 1px solid rgba(255,255,255,0.30) !important;
	}
	.nice-dash-live I {
		width: 6px !important; height: 6px !important;
		border-radius: 50% !important;
		background: var(--green) !important;
		box-shadow: 0 0 0 0 rgba(255,255,255,0.60) !important;
		animation: niceLivePulse 2s infinite !important;
		display: block !important;
	}
	@keyframes niceLivePulse {
		0%   { box-shadow: 0 0 0 0 rgba(255,255,255,0.55); }
		70%  { box-shadow: 0 0 0 7px rgba(255,255,255,0); }
		100% { box-shadow: 0 0 0 0 rgba(255,255,255,0); }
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
		background: rgba(255,255,255,0.028) !important;
		border: 1px solid rgba(255,255,255,0.055) !important;
		overflow: hidden !important;
		transition: transform .2s var(--ease), border-color .2s var(--ease), background .2s var(--ease) !important;
	}
	.nice-stat:hover {
		transform: translateY(-2px) !important;
		border-color: rgba(255,255,255,0.13) !important;
		background: rgba(255,255,255,0.015) !important;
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
		color: #f1f5f9 !important;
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
		background: linear-gradient(90deg, #b3b3b3, #b3b3b3) !important;
		-webkit-background-clip: text !important;
		background-clip: text !important;
		-webkit-text-fill-color: transparent !important;
		color: transparent !important;
	}

	/* Animated bar */
	.nice-bar {
		height: 4px !important;
		border-radius: 4px !important;
		background: rgba(255,255,255,0.02) !important;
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
		background: linear-gradient(90deg, #ffffff, #e0e0e0) !important;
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
		background: rgba(255,255,255,0.02) !important;
		overflow: hidden !important;
		margin-bottom: 6px !important;
	}
	.nice-spark I {
		display: block !important;
		height: 100% !important;
		width: 100% !important;
		background: linear-gradient(90deg, #ffffff, #b3b3b3) !important;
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
	.nice-stat-cpu  .nice-stat-ico { color: #ffffff !important; }
	.nice-stat-cpu  .nice-bar I     { background: linear-gradient(90deg, #b3b3b3, #ffffff) !important; }
	.nice-stat-mem  .nice-stat-ico { color: #b3b3b3 !important; }
	.nice-stat-mem  .nice-bar I     { background: linear-gradient(90deg, #b3b3b3, #b3b3b3) !important; }
	.nice-stat-ok   .nice-stat-ico { color: #e0e0e0 !important; }
	.nice-stat-ok   .nice-bar I     { background: linear-gradient(90deg, #808080, #e0e0e0) !important; }
	.nice-stat-nok  .nice-stat-ico { color: #e0e0e0 !important; }
	.nice-stat-nok  .nice-bar I     { background: linear-gradient(90deg, #808080, #e0e0e0) !important; }
	.nice-stat-to   .nice-stat-ico { color: #e0e0e0 !important; }
	.nice-stat-to   .nice-bar I     { background: linear-gradient(90deg, #808080, #e0e0e0) !important; }
	.nice-stat-rdr  .nice-stat-ico { color: #e0e0e0 !important; }
	.nice-stat-rdr  .nice-bar I     { background: linear-gradient(90deg, #b3b3b3, #e0e0e0) !important; }
	.nice-stat-usr  .nice-stat-ico { color: #e0e0e0 !important; }
	.nice-stat-usr  .nice-bar I     { background: linear-gradient(90deg, #b3b3b3, #e0e0e0) !important; }
	.nice-stat-up   .nice-stat-ico { color: #b3b3b3 !important; }

	/* value flash on update */
	.nice-stat-value.flash { animation: niceFlash .55s ease-out !important; }
	@keyframes niceFlash {
		0%   { color: #fff !important; text-shadow: 0 0 14px rgba(255,255,255,0.6); }
		100% { color: #f1f5f9 !important; text-shadow: none !important; }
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

	/* SCROLLBAR */
	::-webkit-scrollbar { width: 10px !important; height: 10px !important; }
	::-webkit-scrollbar-track { background: rgba(0,0,0,0.25) !important; }
	::-webkit-scrollbar-thumb { background: linear-gradient(180deg, #2a2a2a, #141414) !important; border-radius: 8px !important; border: 2px solid transparent !important; background-clip: padding-box !important; }

	@media (prefers-reduced-motion: reduce) { * { animation: none !important; transition: none !important; } }
	</style>
</HEAD>
<BODY>

<SCRIPT TYPE="text/javascript">
/* Inject the Nice Template header bar as first element inside #wrapper */
$(document).ready(function () {
	if (document.getElementById('nice-header')) return;
	var w = document.getElementById('wrapper');
	if (!w) return;
	var html = '<DIV ID="nice-header">' +
		'<DIV CLASS="nice-hdr-left">' +
			'<A CLASS="nice-real-logo" HREF="https://github.com/oscam-mirror/oscam-emu/discussions" TARGET="_blank" TITLE="OSCam Streamboard">' +
			'<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="40" height="39" viewBox="0 0 40 39"> <image id="Warstwa_0" data-name="Warstwa 0" width="40" height="39" xlink:href="data:img/png;base64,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"/> </svg>' +
			'</A>' +
		'</DIV>' +
		'<DIV CLASS="nice-hdr-center">' +
			'<SPAN CLASS="nice-hdr-kicker">OSCam EMU</SPAN>' +
			'<SPAN CLASS="nice-hdr-center-title">##CS_VERSION##</SPAN>' +
		'</DIV>' +
		'<DIV CLASS="nice-hdr-right">' +
			'<SPAN CLASS="nice-hdr-chip nice-hdr-clock"><I></I><SPAN ID="nice-clock">##CURTIME##</SPAN></SPAN>' +
			'<SPAN CLASS="nice-hdr-chip nice-hdr-box" ID="nice-boxchip" TITLE="Receiver">' +
				'<svg CLASS="nice-chip-ico" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="7" width="20" height="13" rx="2"></rect><path d="M8 3l4 4 4-4"></path></svg>' +
				'<SPAN ID="nice-boxname">##UPTIMETXT##</SPAN>' +
			'</SPAN>' +
		'</DIV>' +
	'</DIV>';

	w.insertAdjacentHTML('afterbegin', html);

	/* 12h clock + clean receiver name right away (no 24h flash) */
	try {
		var ck = document.getElementById('nice-clock');
		if (ck && window.niceFmtClock) { ck.textContent = window.niceFmtClock(); }
		if (window.niceCleanNames) { window.niceCleanNames(); }
	} catch (e) {}
	/* OSCAM's <a name="_top"> sits BELOW the injected header, so "TOP" would
	   stop ~90px short of the real top. Relocate it to the very top of <body>. */
	try {
		var tp = document.getElementsByName('_top')[0];
		if (tp && tp.parentNode && tp.parentNode !== document.body) {
			document.body.insertBefore(tp, document.body.firstChild);
		}
		if (tp) {
			tp.style.cssText = 'position:absolute;top:0;left:0;width:1px;height:1px;overflow:hidden;display:block';
		}
	} catch (e) {}
});
</SCRIPT>
