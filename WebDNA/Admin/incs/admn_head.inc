[showif [sandboxid]=[raw][sandboxid][/raw]][text]sandboxid=[/text][/showif]
<html>
<head>
[showif [sandboxid]>]
	<title>ISP Sandbox: "[sandboxid]" Preferences</title>
[/showif]
[hideif [sandboxid]>]
	<title>[product] Preferences</title>
[/hideif]

<meta name="Author" content="WebDNA Software Corporation">
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">


<script src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]lib/clmenu.js" type="text/javascript"></script>
<link href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]lib/clmenu.css" type="text/css" rel="stylesheet" />

</head>
<body bgcolor="#FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0" onload="detectBrowser()">
<table id="Table_01" width="976" border="0" cellpadding="0" cellspacing="0" align="center">
	<tr>
		<td width="392" height="124" colspan="4" rowspan="4">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/logoWelcome.jpg" width="392" height="124" alt="WebDNA Administration" border="0"></td>
		<td width="233" height="92" rowspan="2">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/headSpacerTop.jpg" width="233" height="92" alt=""></td>
		<td width="350" height="65" colspan="7">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/headSpacerTopRight.jpg" width="350" height="65" alt=""></td>
		<td width="1" height="65">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/spacer.gif" width="1" height="65" alt=""></td>
	</tr>
	<tr>
		<td width="10" height="59" rowspan="3">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/headSpacer1.jpg" width="10" height="59" alt=""></td>
		<td width="112" height="42" rowspan="2">
			<a href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]flushdatabases.dna"><img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/headFlushDB.jpg" width="112" height="42" alt="Flush Databases" border="0"></a></td>
		<td width="109" height="42" rowspan="2">
			<a href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]flushcache.dna"><img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/headFlushCache.jpg" width="109" height="42" alt="Flush Cache" border="0"></a></td>
		<td width="91" height="42" colspan="2" rowspan="2" bgcolor="#FFFFFF">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/spacer.gif" width="91" height="42" alt=""></td>
		<td width="28" height="59" colspan="2" rowspan="3">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/headBrdrTopRight.jpg" width="28" height="59" alt=""></td>
		<td width="1" height="27">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/spacer.gif" width="1" height="27" alt=""></td>
	</tr>
	<tr>
		<td width="233" height="32" rowspan="2" style="background-color:#FFFFFF;text-align:center;font-weight:600;font-style:italic;font-size:15px;">[WebDNA_Not_Configured]</td>
		<td width="1" height="15">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/spacer.gif" width="1" height="15" alt=""></td>
	</tr>
	<tr>
		<td width="312" height="17" colspan="4">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/index_10.jpg" width="312" height="17" alt=""></td>
		<td width="1" height="17">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/spacer.gif" width="1" height="17" alt=""></td>
	</tr>
	<tr valign="top">
		<td width="74" height="30" rowspan="2">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/transBrdrLeft.jpg" width="74" height="30" alt=""></td>
<!-- Navigation -->
		<td width="243" rowspan="4" bgcolor="#FFFFFF"><div class="mC">
	<div id="ConfigurationH" class="mH" onclick="toggleMenu('Configuration')">+ Configuration</div>
	<div id="Configuration" class="mL">
			<a class="mO" href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]AdminPrefs.dna">Preferences</a>
			<a class="mO" href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]Security/Welcome.dna">Security</a>
			<a class="mO" href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]TriggerAdmin.dna">Triggers</a>
			<a class="mO" href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]EmailPrefs.dna">Email Setup</a>
	</div>
	<div id="TrainingH" class="mH" onclick="toggleMenu('Training')">+ Training</div>
	<div id="Training" class="mL">
		<a class="mO" href="http://www.webdna.us/page.dna?numero=1" target="new_">Technical Reference</a>
		<a class="mO" href="http://www.webdna.us/page.dna?numero=55" target="new_">Talk List Archives</a>
	</div>
	<div id="MiscellaneousH" class="mH" onclick="toggleMenu('Miscellaneous')">+ Miscellaneous</div>
	<div id="Miscellaneous" class="mL">
		<a class="mO" href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]Statistics.dna">Statistics</a>
		<a class="mO" href="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]databases.dna">Databases</a>
	</div></div></td>
		<td width="23" height="30" rowspan="2">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/BdyCornerLeft.jpg" width="23" height="30" alt=""></td>
		<td width="591" height="14" colspan="6">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/bodyTop.jpg" width="591" height="14" alt=""></td>
		<td width="44" height="30" colspan="3" rowspan="2">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/bdyBrdrTopRight.jpg" width="44" height="30" alt=""></td>
		<td width="1" height="14">
			<img src="[showif [url][from][/url]=[url]SecurityPages[/url]]../[/showif]imgs/spacer.gif" width="1" height="14" alt=""></td>
	</tr>
<!-- Body -->
	<tr valign="top">
		<td width="591" colspan="6" rowspan="3" bgcolor="#FFFFFF">
		<div id="maincontent">