<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]





[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>


<title>Coordinates[!]
	[/!][search table=page_title&eqpage_filedata=[thispage]][!]
	[/!][hideif [numfound]=0] - [founditems][page_label][/founditems][/hideif][!]
	[/!][/search][!]
	[/!]



[showif "[show_letter]"="yes"]
[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
[founditems] Letter - [concode][/founditems][/search]
[/showif]

</title>

[include [fldr]/inc/003_darktheme.txt]

[text]a4_landscape=yes[/text]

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
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div>
</div>




[!]===REMOVE? FOR ontainer footer bottm-fix div==== </div>====[/!]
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



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	<div>
	[!]============content starts=================[/!]


[!]============


frame dimension
width="1050" height="750"

<iframe width="1050" height="750" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" [!]
[/!]src="https://bit.ly/mcwdassets" style="border: 1px solid black;  -webkit-transform-origin: 0 0;
  transform-origin: 0 0;
  -webkit-transform: scale(.6) translate(-50%); /* Scaled down for a better Try-it experience (change to 1 for full scale) */
  transform: scale(.6) translate(-50%); /* Scaled down for a better Try-it experience (change to 1 for full scale) */"></iframe>

<iframe width="1050" height="750" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" [!]
[/!]src="https://bit.ly/mcwdassets" style="border: 1px solid black;"></iframe>
 <div style="width:1050px;height:50px;background-color:red;">hello</div>
<br>

<iframe width="1050" height="750" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" [!]
[/!]src="https://bit.ly/mcwdassets" style="border: 1px solid black;" id="arcgis"></iframe>
============[/!]



<div class="nav_desktop">

<table width=100% cellpadding=7 cellspacing=0 border=0 class="noprint"><tr><td>
<button onclick="openFullscreen();" style="cursor:pointer;"><i class="fa">&#xf0b2;</i> Open map in Fullscreen Mode</button>
(<strong>Tip:</strong> Press the "Esc" key to exit full screen.)
</td><td>

<a href="https://gis.mcwater.services/arcgis/home/" class="printable" target=_blank>MCWD ArcGIS Service</a>
&nbsp; <i class="fa">&#xf14c;</i> &nbsp;  <span id="close1">
<a href="javascript:ReverseContentDisplay('close1'); ReverseContentDisplay('open1');" [!]
[/!]class="fa printable" style="text-decoration:none;font-size:16px;">&#xf070;</a>
xxxxxxxxx xxxxxxxxx
</span>

<span id="open1" style="display:none;">
<a href="javascript:ReverseContentDisplay('close1'); ReverseContentDisplay('open1');" [!]
[/!]class="fa printable" style="text-decoration:none;font-size:16px;">&#xf06e;</a>
creadviewer : mcwd12345
</span>


</td>



<td>
<form method="post" action="[thispage]?[security]&render_qr_code=yes" target="frame_qr">
<input type="text" name="coords" value="[hideif "[coords]"="[raw][coords][/raw]"][coords][/hideif]"></td><td width=100><button>Render QR</button>
</form>
</td>


</td><td align=right>




[showif "[render_qr_code]"="yes"]




[table name=coords&fields=lat,long]
[hideif [coords]=[raw][coords][/raw]][grep search=[,]&replace=	][grep search=[ ]&replace=][coords][/grep][/grep][/hideif]
[/table]
[search table=coords&nelatdata=[blank]][founditems]
[text]qrcode=http://www.google.com/maps/search/?api=1&query=[lat],[long][/text]
[/founditems][/search]
[/showif]

[hideif "[a4_landscape]"="[raw][a4_landscape][/raw]"]
[!]see entry @ top[/!]
[showif "[a4_landscape]"="yes"]<button onclick="window.print()" style="cursor:pointer;">Print</button> A4 Landscape</span>[/showif]
[/hideif]
</td></tr></table>
</div>


<script type="text/javascript" src="[fldr]\qrcode\qrcode.js"></script>

<div style="padding:5px;"></div>


<center style="width:100%;">
<div style="max-width:1050px;height:750px;position:relative;">



[showif "[render_qr_code]"="yes"]
<div style="position:absolute;top:45px;left:10px;padding:5px 15px;border:1px solid #000;[!]
	[/!]z-index:189;background: #fff;border-radius:5px;" class="effect2" id="this_qr">
	<div id="address" style="z-index:190;padding:7px;"></div>
	<div contenteditable="true" style="color: #000;">Concode: </div>
</div>
[/showif]




<iframe src="https://bit.ly/mcwdassets" style="width:100%;border:none;height:100%;position:relative;" id="arcgis" [!]
[/!]frameborder="0" scrolling="no" marginheight="0" marginwidth="0"></iframe>

<div style="position:absolute;bottom:1px;left:200px;bottom:5px;width:150px;padding:5px 5px;z-index:401;opacity:0.6;background:#000;color:#fff;">
	http://157.230.9.81/mssd
	
	</div>

</div>
</center>

<script type="text/javascript">
var qrcode = new QRCode("address", {
	text: "[qrcode]",
	width: 160,
	height: 160,
	colorDark : "#000000",
	colorLight : "#ffffff",
	correctLevel : QRCode.CorrectLevel.H
});
</script>

<script>
var elem = document.getElementById("arcgis");
function openFullscreen() {
  if (elem.requestFullscreen) {
    elem.requestFullscreen();
  } else if (elem.webkitRequestFullscreen) { /* Safari */
    elem.webkitRequestFullscreen();
  } else if (elem.msRequestFullscreen) { /* IE11 */
    elem.msRequestFullscreen();
  }
}
</script>

	[!]============content ends===================[/!]
	












</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>



<span class="noprint"><button onclick="topFunction()" id="myBtn" title="Go to top">Top</button></span>


[!]====container footer bottm-fix div===[/!]</div>

<div id="togglefooter"></div>
<script>

//gototop
var mybutton = document.getElementById("myBtn");

// When the user clicks on the button, scroll to the top of the document
function topFunction() {
  document.body.scrollTop = 0;
  document.documentElement.scrollTop = 0;
}

//footer
var endfooter = document.getElementById("togglefooter");

// When the user scrolls down 20px from the top of the document, show the button
window.onscroll = function() {scrollFunction()};

function scrollFunction() {
  if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
    endfooter.style.display = "block";
  } else {
    endfooter.style.display = "none";
  }
    if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
    mybutton.style.display = "block";
  } else {
    mybutton.style.display = "none";
  }
}

</script>

</body>
</html>