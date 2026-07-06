<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]

[text]a4_landscape=yes[/text]

[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>[thislogo] Map[!]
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
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div>
</div>

</div>



<div class="noprint">
<div style="padding:10px;"></div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
<table width=100% cellpadding=2 c ellspacing=0 border=0><tr><td>
<table cellpadding=7 cellspacing=0 border=0>
	<tr><td style="font-size:28px;"><i class="fa">&#xf041;</i> Map</td>
	<form method="post" action="[thispage]?[security]&action=parse"><td>
	<input type="text" name="concode" value="" placeholder="Concode" required></td><td>
	Paste Coordinates</td><td><input type="text" name="coords" value="" style="width:310px;" required></td><td><button>Locate</button></td>
	</form></tr>
	</table>
</td><td align=right>
	<table><tr><td>
	A4 Size / Landscape <button onclick="window.print()" style="cursor:pointer;">Print</button> 
	
	</td><td>
	<a href="[thispage]?[security]" style="cursor:pointer;font-size:36px;text-decolration:none;" class="printable"><i class="fa">&#xf00d;</i></a>
	</td></tr></table>

</td></tr></table>
<hr>
</div></center>
</div>








<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

	[include [fldr]/inc/006_setup.txt]

	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]

	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]
	
	<div style="overflow-x:auto;">
	

	
	[!]============content starts=================[/!]

<center>

<div style="padding:10px;" class="printthis"></div>
<div style="padding:5px;"></div>
[if "[action]"="parse"][then]

[table name=coords&fields=lat,long]
[hideif [coords]=[raw][coords][/raw]][grep search=[,]&replace=	][grep search=[ ]&replace=][coords][/grep][/grep][/hideif]
[/table]
[search table=coords&nelongdata=[blank]]
[founditems][text]lat=[lat][/text][text]long=[long][/text][/founditems]
[/search]
[!]=========openmaps start=======[/!]

<table border=0 cellpadding=0 cellspacing=0>
<tr><td>


[text]qrcode=http://www.google.com/maps/search/?api=1&query=[lat],[long][/text]


<link rel="stylesheet" href="https://unpkg.com/leaflet@1.4.0/dist/leaflet.css"
  integrity="sha512-puBpdR0798OZvTTbP4A8Ix/l+A4dHDD0DGqYW6RQ+9jxkRFclaxxQb/SJAWZfWAkuyeQUytO7+7N4QKrDh+drA=="
  crossorigin=""/>
<script src="https://unpkg.com/leaflet@1.4.0/dist/leaflet.js"
  integrity="sha512-QVftwZFqvtRNi0ZyCtsznlKSWOStnDORoefr1enyq5mVL4tmKB3S/EnC3rRJcxCPavG10IcrVGSmPh6Qw5lwrg=="
  crossorigin=""></script>

<div id="mapid" style="width: 1020px; height: 700px; background:#eee; border:1px solid #000;z-index:2;position:relative;">

	<div style="position:absolute;top:10px;right:10px;padding:2px 15px;border:1px solid #000;[!]
	[/!]z-index:401;background:#fff;border-radius:5px;" class="effect2">
			
			<script type="text/javascript" src="[fldr]\qrcode\qrcode.js"></script>
			<div style=" width: 120px; padding: 5px; background-color: #fff;">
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
			
</div>

	[hideif "[off_url]"="yes"]
	<div style="position:absolute;bottom:1px;left:1px;padding:0px 5px;z-index:401;opacity:0.6;background:#fff;border-radius:15px;font-size:18px;">
	Concode: [concode]
	</div>
	[/hideif]
	
	[!]=====vertical====
	<div style="position:absolute;bottom:65px;left:-65px;padding:1px 5px;z-index:401;opacity:0.3;background:#fff;transform:rotate(-90deg);color:#222;">
	http://157.230.9.81/mssd &nbsp;</div>
	==============[/!]
	
</div>

<script>

	var mymap = L.map('mapid').setView([[lat], [long]], 20);

	L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
		maxZoom: 18,
		attribution: 'Map data &copy; <a href="https://www.openstreetmap.org/" target=_blank>OpenStreetMap</a> contributors, ' +
			'<a href="https://creativecommons.org/licenses/by-sa/2.0/" target=_blank>CC-BY-SA</a>, ' +
			'Imagery © <a href="https://www.mapbox.com/" target=_blank>Mapbox</a>',
		id: 'mapbox.streets'
	}).addTo(mymap);

	// MODIFIED LINE: Pop-up removed
	L.marker([[lat], [long]]).addTo(mymap); 

	var popup = L.popup();

	function onMapClick(e) {
		popup
			.setLatLng(e.latlng)
			.setContent("You clicked the map at " + e.latlng.toString())
			.openOn(mymap);
	}

	mymap.on('click', onMapClick);

</script>

</td></tr>
</table>


[!]=========openmaps ends========[/!]
[/then][else]


	<iframe src="https://maps.google.com/maps?width=1020px&amp;height=700&amp;hl=en&amp;q=%20Cebu%20City+(cebu)&amp;t=&amp;z=13&amp;ie=UTF8&amp;iwloc=B&amp;output=embed" style="width: 1020px; height: 700px;"></iframe>


[/else][/if]






	
	
	
</center>	
	
	
	
	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]










</div></center>
</div>



<div style="padding:25px;"></div>







<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>