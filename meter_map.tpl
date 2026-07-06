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
	[/!]



[showif "[show_letter]"="yes"]
[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
[founditems] Letter - [concode][/founditems][/search]
[/showif]

</title>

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


	
	[!]============content starts=================[/!]



	<div style="padding:5px 0px;" class="noprint">
	
	<table><tr>
	
	
	
	
	<form method="post"><td align=left>
	[!]===
	<input type="text" name="lat" value="" placeholder="Latitude">
	<input type="text" name="long" value="" placeholder="Longitude">
	===[/!]
	<input type="text" name="plot" value="[hideif '[raw][thisplot][/raw]'='[thisplot]'][thisplot][/hideif]" style="width:200px;" placeholder="Latitude [tab or comma] Longitude">
	
	<button>Find Coordinates</button></td>
	</form>
	
	<td align=left>
[text]thisplot=[grep search=,&replace=	][plot][/grep][/text]


[table name=plotter&fields=lat,long]
[thisplot]
[/table]

[search table=plotter&nelatdata=[blank]]
[founditems]


[text]lat=[grep search= &replace=][lat][/grep][/text]
[text]long=[grep search= &replace=][long][/grep][/text]

[/founditems]
[/search]
	
	[showif [math][if [countchars][hideif [raw][lat][/raw]=[lat]][lat][/hideif][/countchars]=0][then]0[/then][else]1[/else][/if]+[!]
	[/!][if [countchars][hideif [raw][long][/raw]=[long]][long][/hideif][/countchars]=0][then]0[/then][else]1[/else][/if][/math]=2]
	
	<i class="fa">&#xf14c;</i> &nbsp; 
	<a href="https://www.openstreetmap.org/export/embed.html?bbox=[long]%2C[lat]&amp;[!]
	[/!]layer=mapnik&amp;marker=[lat]%2C[long]" target=_blank><button style="cursor:pointer;">Open Street</button></a>
	
	[text]qrcode=http://www.google.com/maps/search/?api=1&query=[lat],[long][/text]
	
	<a href="[qrcode]" target=_blank><button style="cursor:pointer;">Google Map</button></a>
	[/showif]
	
	<a href="[thispage]?[security]"><button style="cursor:pointer;">Reset</button></a>
	</td><td align=right>
	

	
	<button onclick="document.getElementById('id01').style.display='block'" style="cursor:pointer;"><i class="fa">&#xf029;</i> QR Code</button>
	
	</td></tr></table>
	thisplot=[thisplot]
	</div>


  
[!]=====
  <div id="id01" class="w3-modal">

        
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Coordinates</td><td align=right>
				
				<span onclick="document.getElementById('id01').style.display='none'" style="font-size:48px;cursor:pointer;" class="printable">&times;</span>
				
	
				</td></tr>
				<tr><td colspan=2 style="padding:10px;text-align:center;" class="top">
				<script type="text/javascript" src="[fldr]\qrcode\qrcode.js"></script>
<center>
<div style=" width: 200px; padding: 5px; background-color: #fff;">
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
</center>

<h3>[lat],[long]</h3>

				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>     

  </div>
====[/!]





[if [math][if [countchars][hideif [raw][lat][/raw]=[lat]][lat][/hideif][/countchars]=0][then]0[/then][else]1[/else][/if]+[!]
[/!][if [countchars][hideif [raw][long][/raw]=[long]][long][/hideif][/countchars]=0][then]0[/then][else]1[/else][/if][/math]=2]
[then] 
	<div>
	<center>
	<div style="max-width:1050px;height:750px;position:relative;">
	
<div style="position:absolute;top:10px;right:10px;padding:5px 15px;border:1px solid #000;background:#fff;border-radius:5px;" class="effect2">
<script type="text/javascript" src="[fldr]\qrcode\qrcode.js"></script>
<center>
<div style=" width: 200px; padding: 5px; background-color: #fff;">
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
<div contenteditable="true" style="padding: 5px 2px; color: #000; border:1px solid #000;">Concode: </div>
</center>
</div>
			
	<iframe width="1200" height="380" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" [!]
	[/!]src="https://www.openstreetmap.org/export/embed.html?bbox=[long]%2C[lat]&amp;[!]
	[/!]layer=mapnik&amp;marker=[lat]%2C[long]" style="width:100%;height:100%;" class="top right bottom left">
	
	
			
	</iframe>
	</div>
	</center>	
	</div>
[/then][else]

[!]===
10.31672, 123.89071

123.88543660000005
10.3156992
10.31, 123.89
===[/!]
	<div>
	<center>
	<div style="max-width:1050px;height:750px;">


	<iframe src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d62801.94576141674!2d123.93160292821567!3d10.332151804032787!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sph!4v1702605367240!5m2!1sen!2sph" [!]
	[/!]width="1000" height="380" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade" class="top right bottom left"></iframe>
	

	</div>
	</center>	
	</div>
	
[/else][/if]
	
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