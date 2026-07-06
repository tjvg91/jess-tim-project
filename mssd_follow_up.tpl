<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>[thislogo][!]
[/!][search table=page_title&eqpage_filedata=[thispage]][!]
[/!][hideif [numfound]=0] - [founditems][page_label][/founditems][/hideif][!]
[/!][/search][!]
[/!]</title>
[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]
</head>
<body>
<div id="container">[!]====container footer bottm-fix div===[/!]
[include [fldr]/inc/005_timeout.txt]

<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
	<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>




<div claSS="noprint">
<div style="padding:6px;"></div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[include [fldr]/inc/mssd/search.txt]
<hr>
</div>
</center>
</div>




<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">




	
	
	<div style="overflow-x:auto;">
	

	
	[!]============content starts=================[/!]

	<h1 class="noprint">Job Order Overlay Generator</h1>


<table border=0 cellpadding=0 cellspacing=0>
<tr class="noprint"><td></td><td>&nbsp;</td><td class="bottom"></td><td class="bottom">
<div class="noprint">
Use this form to add follow-up instructions to an existing <u>Meter Complaint Job Order</u>.<br>
The details entered below will be formatted to print directly over the physical form for the Meter Maintenance team.
</div>
</td><td class="bottom"><div style="width:7px;"></div></td></tr>
<tr><td valign=top class="noprint" style="padding:5px;">


<form method="post" action="[thispage]?[security]&the_tool=[the_tool]&theyear=[theyear]&render_fup=yes" enctype="application/x-www-form-urlencoded">
<input type="text" name="msg_from" value="[hideif "[raw][msg_from][/raw]"="[msg_from]"][msg_from][/hideif]" placeholder="Contact"[!]
[/!][hideif "[raw][msg_from][/raw]"="[msg_from]"] style="background-color:#ccc;" [/hideif]required>
<input type="text" name="concode" value="[hideif "[raw][concode][/raw]"="[concode]"][concode][/hideif]" placeholder="Concode"[!]
[/!][hideif "[raw][concode][/raw]"="[concode]"] style="background-color:#ccc;" [/hideif]required><br>

<textarea name="follow_msg" placeholder="Message" rows="10" cols="40"[!]
[/!][hideif "[raw][follow_msg][/raw]"="[follow_msg]"] style="background-color:#ccc;" [/hideif]>[hideif "[raw][follow_msg][/raw]"="[follow_msg]"][follow_msg][/hideif]</textarea><br>

<table cellpadding=7 cellspacing=0><tr><td>
<button>Submit</button></form>
</td><td>
<a href="[thispage]?[security]&theyear=[theyear]" class="printable"><i class="fa">&#xf021;</i></a>
</td></tr></table>

</td><td class="noprint">


</td><td class="right noprint"></td><td valign=top>

[if "[render_fup]"="yes"][then]

	<center>
	<div class="printthis" style="height:215px;background:transparent;">&nbsp;</div>
	<span style="font-size:24px;"><span contenteditable=true>Follow-up</span> <small class="noprint"><i class="fa">&#xf040;</i></small></span>
	</center>
	
[!]===========adjustable top spacer=========[/[/!]
<div class="noprint" style="padding:10px;background:#414141;text-align:center;border-radius:15px;" class="top right bottom left">
Height: <span id="heightVal">300</span>px &nbsp; 
<input type="range" id="heightSlider" min="0" max="600" value="300" 
    style="width: 300px;"
    oninput="updateHeight(this.value)">
    <button onclick="updateHeight(300)">Reset (300px)</button>
    <button onclick="updateHeight(400)">Medium (400px)</button>
    <button onclick="updateHeight(600)">Max (600px)</button>
</div>
<div id="resizableDiv" style="height: 300px; display: flex;align-items: center; justify-content: center;color:#414141;
    text-align:center;vertical-align:center;"><h1 class="noprint">&#9650;<br>(Adjustable Top Spacer)<br>&#9660;</h1> 
</div>
<script>
  function updateHeight(val) {
    const target = document.getElementById('resizableDiv');
    const slider = document.getElementById('heightSlider');
    const display = document.getElementById('heightVal');

    // Update the height
    target.style.height = val + 'px';
    
    // Sync the slider position and text display
    slider.value = val;
    display.innerText = val;
  }
</script>
[!]===========adjustable top spacer=========[/[/!]
	

	
	
	
	<table border=0 style="padding-left:140px;"><tr><td width=330 valign=top>
		<table width=100% border=0 cellpadding=0 cellspacing=0 class="bottom"><tr><td contenteditable=true>
		[hideif "[raw][msg_from][/raw]"="[msg_from]"][msg_from][/hideif]
		</td><td contenteditable=true align=center>FOLLOW-UP</td><td align=right>[date] @[time format= %I:%M %p]</td></tr></table><br>
		[hideif "[raw][follow_msg][/raw]"="[follow_msg]"]
		
		<div class="left" style="padding-left:5px; overflow:auto; width:380px;">
		<pre style="font-family: arial, sans-serif; overflow: hidden; text-overflow: ellipsis; margin: 0;" contenteditable="true">[unurl][follow_msg][/unurl]</pre>
		</div>
		
		[/hideif]
	</td><td style="width:3px;"></td><td align=center width=150>
	
	[if "[raw][concode][/raw]"="[concode]"][then]
	<div style="height:150px;width:150px;background-color:#666;"></div>[/then][else]
	<small>Login to ArcGIS before scanning</small><br>
	<script type="text/javascript" src="[fldr]\qrcode\jquery.min.js"></script>
	<script type="text/javascript" src="[fldr]\qrcode\qrcode.js"></script>
	<div style=" width: 150px; padding: 5px; background-color: #fff;">
	<a href="https://gis.mcwater.services/arcgis/apps/webappviewer/index.html?id=b4d095e09a1443cda42158ab12412602&find=[concode]" target=_blank><div id="urladdress"></div></a>
	</div>
	<script type="text/javascript">
	var qrcode = new QRCode("urladdress", {
		text: "https://gis.mcwater.services/arcgis/apps/webappviewer/index.html?id=b4d095e09a1443cda42158ab12412602&find=[concode]",
		width: 150,
		height: 150,
		colorDark : "#000000",
		colorLight : "#ffffff",
		correctLevel : QRCode.CorrectLevel.H
	});
	</script>
	Concode: [concode]
	[/else][/if]

	</td></tr>
	</table>

[/then][else]
<center>
<img src=[fldr]/client/[theclient]/files/fup_jo.jpg align=center style="padding:7px;">
</center>
[/else][/if]

</td><td class="right noprint">&nbsp;
</td></tr>

<tr class="noprint"><td >&nbsp;</td><td>&nbsp;</td><td class="top" colspan=3>&nbsp;</td></tr>
</table>
	
	[!]============content ends===================[/!]
	
	</div>







</div></center>
</div>







<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>