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






[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[!]============removed
============[/!]
	[include [fldr]/inc/006_setup.txt]
	[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[!]<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>[/!]
	[/showif]
	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]
	
	<div style="overflow-x:auto;">
	
	<div style="padding:20px;"></div>
	
<table cellpadding=2 cellspacing=0 border=0 WIDTH=100%><tr><td class="noprint" valign=top>

<style>
.po_form {width:270px;}
</style>

<a href="[thispage]?[security]"><button>Reset</button></a>
	<table border=1>
	<form method="post" action="[thispage]?[security]">
	<tr><td colspan=2>Vendor / seller</td></tr>
	<tr><td>Line 1</td><td><input type="text" class="po_form" name="vendor1" 
	value="[if "[vendor1]"="[raw][vendor1][/raw]"][then]Cebu Rufrance Multigas Corp.[/then][else][vendor1][/else][/if]">
	</td></tr>
	<tr><td>Line 2</td><td><input type="text" class="po_form" name="vendor2" 
	value="[if "[vendor2]"="[raw][vendor2][/raw]"][then]C. Padilla St., Cebu City[/then][else][vendor2][/else][/if]"></td></tr>
	<tr><td>Line 3</td><td><input type="text" class="po_form" name="vendor3" value="[hideif "[vendor3]"="[raw][vendor3][/raw]"][vendor3][/hideif]"></td></tr>
	<tr><td>Line 4</td><td><input type="text" class="po_form" name="vendor4" value="[hideif "[vendor4]"="[raw][vendor4][/raw]"][vendor3][/hideif]"></td></tr>
	<tr><td>Line 5</td><td><input type="text" class="po_form" name="vendor5" value="[hideif "[vendor5]"="[raw][vendor5][/raw]"][vendor5][/hideif]"></td></tr>
	
	<tr><td colspan=2>Buyer / Contact</td></tr>
	<tr><td>Line 1</td><td><input type="text" name="buyer1" 
	value="[if "[buyer1]"="[raw][buyer1][/raw]"][then]Redeemer's Covenant Baptist Church[/then][else][buyer1][/else][/if]" class="po_form"></td></tr>
	<tr><td>Line 2</td><td><input type="text" name="buyer2" 
	value="[if "[buyer2]"="[raw][buyer2][/raw]"][then]formerly:Sovereign Grace Bible Church[/then][else][buyer2][/else][/if]" class="po_form"></td></tr>
	<tr><td>Line 3</td><td><input type="text" name="buyer3" 
	value="[if "[buyer3]"="[raw][buyer3][/raw]"][then]contact: Jess Villamor / 0922-455-6265[/then][else][buyer3][/else][/if]" class="po_form"></td></tr>
	<tr><td>Line 4</td><td><input type="text" name="buyer4" 
	value="[if "[buyer4]"="[raw][buyer4][/raw]"][then]P. Abella St., Labangon, Cebu City (sketch below)[/then][else][buyer4][/else][/if]" class="po_form"></td></tr>
	<tr><td>Line 5</td><td><input type="text" name="buyer5" 
	value="[if "[buyer5]"="[raw][buyer5][/raw]"][then]Landmark: Court of Appeals[/then][else][buyer5][/else][/if]" class="po_form"></td></tr>
	
	<tr><td>Latitude</td><td><input type="text" name="lat" value="10.305527" class="po_form"></td></tr>
	<tr><td>Longitude</td><td><input type="text" name="long" value="123.877449" class="po_form"></td></tr>
	<tr><td colspan=2><button style="width:100%;padding:4px;cursor:pointer;">Load</button>
[text]parameters=vendor1=[vendor1][!]
[/!]&vendor2=[vendor2][!]
[/!]&vendor3=[vendor3][!]
[/!]&vendor4=[vendor4][!]
[/!]&vendor5=[vendor5][!]
[/!]&buyer1=[buyer1][!]
[/!]&buyer2=[buyer2][!]
[/!]&buyer3=[buyer3][!]
[/!]&buyer4=[buyer4][!]
[/!]&buyer5=[buyer5][!]
[/!]&lat=[lat][!]
[/!]&long=[long][/text]

	
	</td></tr>
	</form>
[if [math][if "[raw][lat][/raw]"="[lat]"][then]0[/then][else]1[/else][/if]+[!]
[/!][if "[raw][long][/raw]"="[long]"][then]0[/then][else]1[/else][/if][/math]=2][!]
[/!][then]
[text]showmap=yes[/text]
[/then][else]
[text]showmap=no[/text]
[/else][/if]

[text]qrcode=http://www.google.com/maps/search/?api=1&query=[lat],[long][/text]
<script type="text/javascript" src="[fldr]\qrcode\qrcode.js"></script>

[showif "[showmap]"="yes"]

	<tr><td colspan=2 align=center>
	
[showif "[hide_in_map]"="yes"]
<a href="[thispage]?[security]&[parameters]" class="printable">Show QR in map</a>
<p>
<div style="width:200px; padding: 5px; background-color: #fff;">
<a href="[qrcode]" target=_blank alt="View map"><div id="address"></div></a>
</div>
<script type="text/javascript">
var qrcode = new QRCode("address", {
	text: "[qrcode]",
	width: 200,
	height: 200,
	colorDark : "#000000",
	colorLight : "#ffffff",
	correctLevel : QRCode.CorrectLevel.H
});
</script>	
[/showif]
	</td></tr>
	<tr><td colspan=2 align=center>
	<input type="text" onClick="this.select();" value="[qrcode]" style="width:90%;padding:2px;">

	</td></tr>
[/showif]
	</table>



[!]====
[lat],[long]
[text]lat=10.305527[/text]
[text]long=123.877449[/text]
Jess
lat=10.305157
long=123.878212

====[/!]


</td><td style="padding:0px; 20px;background:#fff;width:780px;" align=center>
	
	<div style="padding:10px;" class="noprint"></div>
	
	<div style="background:#fff;color:#000;">
	<table cellpadding=0 cellspacing=0 width=728 border=0>
	
	<tr><td class="b2" colspan=2 style="padding:10px 0px;">
		<table border=0 cellpadding=0 cellspacing=0 width=100%>
		<tr><td>
		[!]===<span style="font-weight:bold;font-size:24px; border:1px solid #000; [!]
		[/!]border-radius: 4px;padding-left:6px;padding-right:6px;padding-top:2px; padding-bottom:2px;">[thislogo]</span>===[/!]
		<span style="font-size:32px;font-weight:bold;border:1px solid #000;padding:4px;border-radius:15px;">&nbsp;[!]
		[/!]<span class="noprint" style="color:gray;">Editable </span>Purchase Order&nbsp;</span>
		</td><td align=right>
		<div style="padding:10px;">Date: <span contenteditable="true">[format days_to_date %d %B, %Y][math]{[date]}[/math][/format]</span>
		<span class="noprint" style="color:gray;"><br>(some parts of this form will not be printed)</span>
		</div>
		
		
		</td></tr></table>
	
	</td></tr>
[!]=======
	<tr><td class="b2">
	<div style="padding:10px 0px;">
	<span style="font-size:32px;font-weight:bold;border:1px solid #000;padding:4px;border-radius:15px;">&nbsp;Purchase Order&nbsp;</span>
	</div>
	</td><td align=right class="b2">
	<div style="padding:10px;">Date: <span contenteditable="true">[format days_to_date %d %B, %Y][math]{[date]}[/math][/format]</span></div>
	</td></tr>
===[/!]
	<tr><td colspan=2><div style="padding:2px 0px;"></div></td></tr>
	<tr><td width=50%>
	<fieldset style="border:1px solid #000;">
	<legend style="padding:7px;background-color:#fff;">Supplier Vendor / Shipper</legend>
	

		<table width=100%>
		[loop start=1&end=5]
		<tr><td style="border-bottom:1px solid #000;" contenteditable="true">
		[if "[interpret][vendor[index]][/interpret]"="[vendor[index]]"][then]&nbsp;[/then][else]
		[interpret][vendor[index]][/interpret]
		[showif [countchars][interpret][vendor[index]][/interpret][/countchars]=0]&nbsp;[/showif]
		[/else][/if]
		</td></tr>
		[/loop]
		</table>
	</fieldset>
	</td><td width=50%>
	<fieldset style="border:1px solid #000;">
	<legend style="padding: 7px;background-color:#fff;">Buyer / Deliver to</legend>
		<table width=100%>
		[loop start=1&end=5]
		<tr><td style="border-bottom:1px solid #000;" contenteditable="true">
		[if "[interpret][buyer[index]][/interpret]"="[buyer[index]]"][then]&nbsp;[/then][else]
		[interpret][buyer[index]][/interpret][/else][/if]
		</td></tr>
		[/loop]
		</table>
	</fieldset>	
	
	
	</td></tr>
	<tr><td colspan=2 style="padding:2px;">
	
		<table width=100% cellpadding=7 cellspacing=0 border=1>
		<tr><td align=center class="l1 b1 t1">Quantity</td><td align=center class="l1 b1 t1">Description</td>
		<td align=center class="l1 b1 t1">Unit Price</td><td align=center class="l1 b1 t1 r1">Amount</td></tr>
		
		<tr><td align=center class="l1" contenteditable="true">1 Lot</td>
		<td class="l1" contenteditable="true">Ruffrance LPG Contents 50kg (50D) (07/15/2023)</td>
		<td align=right class="l1" contenteditable="true">3,436.00</td><td align=right class="l1 r1" contenteditable="true">3,436.00</td></tr>
		
		<tr><td align=center class="l1" contenteditable="true">&nbsp;</td>
		<td class="l1" contenteditable="true">Phoenix, green&nbsp;</td>
		<td align=right class="l1" contenteditable="true">&nbsp;</td><td align=right class="l1 r1" contenteditable="true">&nbsp;</td></tr>

		<tr><td align=center class="l1" contenteditable="true">&nbsp;</td>
		<td class="l1" contenteditable="true">&nbsp;</td>
		<td align=right class="l1" contenteditable="true">&nbsp;</td><td align=right class="l1 r1" contenteditable="true">&nbsp;</td></tr>

		<tr><td align=center class="l1" contenteditable="true">&nbsp;</td>
		<td class="l1" contenteditable="true">&nbsp;</td>
		<td align=right class="l1" contenteditable="true">&nbsp;</td><td align=right class="l1 r1" contenteditable="true">&nbsp;</td></tr>

		<tr><td align=center class="l1" contenteditable="true">&nbsp;</td>
		<td class="l1" contenteditable="true">&nbsp;</td>
		<td align=right class="l1" contenteditable="true">&nbsp;</td><td align=right class="l1 r1" contenteditable="true">&nbsp;</td></tr>

		<tr><td align=center class="l1" contenteditable="true">&nbsp;</td>
		<td class="l1" contenteditable="true">&nbsp;</td>
		<td align=right class="l1" contenteditable="true">&nbsp;</td><td align=right class="l1 r1" contenteditable="true">&nbsp;</td></tr>

		
		<tr><td align=right colspan=3 class="l1 b1 t1">TOTAL</td><td align=right class="l1 t1 b1 r1" contenteditable="true">&nbsp;</td></tr>
		
		
		</table>
	</td></tr>
	<tr><td colspan=2 align=center>
	<div style="padding:2px;"></div>


[!]===========leaflet============[/!]

<link rel="stylesheet" href="https://unpkg.com/leaflet@1.4.0/dist/leaflet.css"
  integrity="sha512-puBpdR0798OZvTTbP4A8Ix/l+A4dHDD0DGqYW6RQ+9jxkRFclaxxQb/SJAWZfWAkuyeQUytO7+7N4QKrDh+drA=="
  crossorigin=""/>
<script src="https://unpkg.com/leaflet@1.4.0/dist/leaflet.js"
  integrity="sha512-QVftwZFqvtRNi0ZyCtsznlKSWOStnDORoefr1enyq5mVL4tmKB3S/EnC3rRJcxCPavG10IcrVGSmPh6Qw5lwrg=="
  crossorigin=""></script>  


[!]== inc/mssd/01_job_order==
[map_desc]
==[/!]

<div id="mapid" style="width: 99%; height: 578px; border:1px solid #000;z-index:2;position:relative;">

[showif "[showmap]"="yes"]


[!]============QR code=======[/!]
[hideif "[hide_in_map]"="yes"]
<div style="position:absolute;top:10px;right:10px;z-index:401;padding:5px 15px;border:1px solid #000;[!]
[/!]background:#fff;border-radius:5px;" class="effect2">
<span style="float:right;" class="noprint"><a href="[thispage]?[security]&hide_in_map=yes&[parameters]" [!]
				[/!]style="text-decoration:none;color:#000;">&times; close</a></span>
	<div style="width:120px; padding: 5px; background-color: #fff;">
		<a href="[qrcode]" target=_blank alt="View map"><div id="address"></div></a>
	</div>
<script type="text/javascript">
var qrcode = new QRCode("address", {
	text: "[qrcode]",
	width: 120,
	height: 120,
	colorDark : "#000000",
	colorLight : "#ffffff",
	correctLevel : QRCode.CorrectLevel.H
});
</script>	
SCAN HERE
</div>
[/hideif]

[!]=============qr code ends===[/!]

	[!]=====
	[hideif "[off_url]"="yes"]
	<div style="position:absolute;bottom:1px;left:1px;padding:0px 5px;z-index:401;opacity:0.6;background:#fff;">
	http://157.230.9.81/mssd &nbsp;
	</div>
	[/hideif]
	=========[/!]
	
	[!]=====vertical====
	<div style="position:absolute;bottom:65px;left:-65px;padding:1px 5px;z-index:401;opacity:0.3;background:#fff;transform:rotate(-90deg);color:#222;">
	http://157.230.9.81/mssd &nbsp;</div>
	==============[/!]
	
</div>

<script>

	var mymap = L.map('mapid').setView([[lat], [long]], 20);

	L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
		maxZoom: 18,
		attribution: 'Map data &copy; <a href="https://www.openstreetmap.org/">OpenStreetMap</a> contributors, ' +
			'<a href="https://creativecommons.org/licenses/by-sa/2.0/">CC-BY-SA</a>, ' +
			'Imagery © <a href="https://www.mapbox.com/">Mapbox</a>',
		id: 'mapbox.streets'
	}).addTo(mymap);

	L.marker([[lat], [long]]).addTo(mymap)
		.bindPopup("[map_desc]").openPopup();

	var popup = L.popup();

	function onMapClick(e) {
		popup
			.setLatLng(e.latlng)
			.setContent("You clicked the map at " + e.latlng.toString())
			.openOn(mymap);
	}

	mymap.on('click', onMapClick);

</script>
	[!]===========leaflet============[/!]
	
[/showif]


	</td></tr>

	</table>
	<div style="text-align:left;margin-left:10px;width:728px;">
	A4 Paper Size
	</div>

	<div style="padding:10px;" class="noprint"></div>
	</div>
</td></tr>
</table>

	
	[!]============content starts=================[/!]





	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]












</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>