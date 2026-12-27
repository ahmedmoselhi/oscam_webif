	</DIV> <!-- End content -->

	<DIV CLASS="footer" ID="footer">

		<!-- ==================================================================
		     LIVE SYSTEM DASHBOARD
		     Values are refreshed by JS from oscamapi.json?part=status
		     ================================================================== -->
		<DIV CLASS="nice-dash" ID="nice-dash">

			<DIV CLASS="nice-dash-head">
				<SPAN CLASS="nice-dash-title">SYSTEM DASHBOARD</SPAN>
				<SPAN CLASS="nice-dash-live"><I></I>LIVE</SPAN>
			</DIV>

			<DIV CLASS="nice-dash-grid">

				<!-- CPU -->
				<DIV CLASS="nice-stat nice-stat-cpu">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="4" width="16" height="16" rx="2"></rect><rect x="9" y="9" width="6" height="6"></rect><path d="M9 1v3M15 1v3M9 20v3M15 20v3M20 9h3M20 14h3M1 9h3M1 14h3"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">CPU LOAD</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-cpu">--</SPAN><SPAN class="nice-unit">%</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-cpu" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>5m / 15m</SPAN><SPAN id="nice-cpu-avg">--/--</SPAN></DIV>
				</DIV>

				<!-- MEMORY -->
				<DIV CLASS="nice-stat nice-stat-mem">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="7" width="20" height="10" rx="2"></rect><path d="M6 7V5a2 2 0 012-2h8a2 2 0 012 2v2"></path><path d="M7 11h4v2H7z"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">MEMORY</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-mem">--</SPAN><SPAN class="nice-unit">MB</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-mem" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN id="nice-mem-total">of --</SPAN><SPAN id="nice-mem-pct">--</SPAN></DIV>
				</DIV>

				<!-- ECM OK -->
				<DIV CLASS="nice-stat nice-stat-ok">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6L9 17l-5-5"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">ECM OK</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-ecm-ok">--</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-ecm-ok" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>accepted</SPAN><SPAN id="nice-ecm-ok-pct">--</SPAN></DIV>
				</DIV>

				<!-- ECM NOK -->
				<DIV CLASS="nice-stat nice-stat-nok">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="9"></circle><path d="M15 9l-6 6M9 9l6 6"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">ECM NOK</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-ecm-nok">--</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-ecm-nok" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>rejected</SPAN><SPAN id="nice-ecm-nok-pct">--</SPAN></DIV>
				</DIV>

				<!-- ECM TIMEOUT -->
				<DIV CLASS="nice-stat nice-stat-to">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="9"></circle><path d="M12 7v5l3 2"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">ECM TIMEOUT</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-ecm-to">--</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-ecm-to" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>timeouts</SPAN><SPAN id="nice-ecm-to-pct">--</SPAN></DIV>
				</DIV>

				<!-- READERS -->
				<DIV CLASS="nice-stat nice-stat-rdr">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="4" width="20" height="14" rx="2"></rect><path d="M6 8h6M6 12h9"></path><path d="M8 22h8"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">READERS</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-readers">--</SPAN><SPAN class="nice-unit" id="nice-readers-total">/ --</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-readers" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>connected</SPAN><SPAN id="nice-readers-active">--</SPAN></DIV>
				</DIV>

				<!-- USERS -->
				<DIV CLASS="nice-stat nice-stat-usr">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H6a4 4 0 00-4 4v2"></path><circle cx="9.5" cy="7" r="4"></circle><path d="M22 21v-2a4 4 0 00-3-3.87"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">USERS</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value"><SPAN id="nice-users">--</SPAN><SPAN class="nice-unit" id="nice-users-total">/ --</SPAN></DIV>
					<DIV CLASS="nice-bar"><I id="nice-bar-users" STYLE="width:0%"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>connected</SPAN><SPAN id="nice-users-active">--</SPAN></DIV>
				</DIV>

				<!-- UPTIME -->
				<DIV CLASS="nice-stat nice-stat-up">
					<DIV CLASS="nice-stat-head">
						<SPAN CLASS="nice-stat-ico">
							<SVG viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="9"></circle><path d="M12 7v5l3.5 2"></path></SVG>
						</SPAN>
						<SPAN CLASS="nice-stat-label">UPTIME</SPAN>
					</DIV>
					<DIV CLASS="nice-stat-value nice-grad"><SPAN id="nice-dash-uptime">--</SPAN></DIV>
					<DIV CLASS="nice-spark"><I id="nice-spark-uptime"></I></DIV>
					<DIV CLASS="nice-stat-foot"><SPAN>started</SPAN><SPAN id="nice-dash-starttime">--</SPAN></DIV>
				</DIV>

			</DIV>
		</DIV>

		<!-- ==================================================================
		     INFO SHEET - sleek key/value spec panel with dot leaders
		     ================================================================== -->
		<DIV CLASS="nice-spec">

			<DIV CLASS="nice-spec-brand">
				<SPAN CLASS="nice-spec-mark">OSCam</SPAN>
				<SPAN CLASS="nice-spec-name">WebInterface</SPAN>
				<SPAN CLASS="nice-spec-sub">Amoled Template</SPAN>
				<SPAN CLASS="nice-spec-ver">##CS_VERSION##</SPAN>
			</DIV>

			<DIV CLASS="nice-spec-col">
				<SPAN CLASS="nice-spec-head">Time</SPAN>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Current</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v" ID="curtime">##CURDATE## | ##CURTIME##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Started</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">##STARTDATE## | ##STARTTIME##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Run Time</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v" ID="runtime">##RUNTIME##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Uptime</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v" ID="uptime">##UPTIME##</SPAN></DIV>
			</DIV>

			<DIV CLASS="nice-spec-col">
				<SPAN CLASS="nice-spec-head">System</SPAN>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Process ID</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">##PROCESSID##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Access from</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">##CURIP##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Run as</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">##RUNAS##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Receiver</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v" ID="nice-spec-box">##UPTIMETXT##</SPAN></DIV>
			</DIV>

			<DIV CLASS="nice-spec-col">
				<SPAN CLASS="nice-spec-head">Build</SPAN>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Version</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">##CS_VERSION##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Revision</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">r##CS_SVN_VERSION##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Target</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">##CS_TARGET##</SPAN></DIV>
				<DIV CLASS="nice-kv"><SPAN CLASS="nice-k">Template</SPAN><SPAN CLASS="nice-lead"></SPAN><SPAN CLASS="nice-v">Nice v1.0</SPAN></DIV>
			</DIV>

		</DIV>

		<!-- bar below the (closed) info table -->
		<DIV CLASS="nice-footer-bar">
			<SPAN CLASS="nice-footer-note">OSCam WebInterface &middot; Amoled Template</SPAN>
			<DIV CLASS="top_link"><A HREF="#_top" TITLE="Top of Page">TOP</A></DIV>
		</DIV>

		<A NAME="statusfooter"></A>
	</DIV>

</DIV> <!-- End wrapper -->
</BODY>
</HTML>
