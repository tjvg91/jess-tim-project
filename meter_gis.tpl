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


	<div class="scrollbar">
	[!]============content starts=================[/!]



<div style="padding:10px 0px;" class="printthis"></div>


<h1><i class="fa">&#xf278;</i> &nbsp; No Geographic Information System (GIS) Map Data</h1>

[search db=[fldr]/client/[theclient]/db/profile.db&eqlatdatarq=[blank]&eqgroupdatarq=comm&eqstatusdatarq=[blank]&concodesort=1&concodetype=number]
<table border=1 cellpading=4 cellspacing=0 style="border-collapse:collapse;">
[founditems]
<tr><td>[index]</td><td>
<a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a></td><td>[account_name]</td><td>

[search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&nesndata=[blank]&deins_datesort=1&ins_datetype=date&max=1]
	[founditems]
	[ins_date] -[brand]-[size]"-[sn][/founditems][/search] 
	
</td><td>[address]</td><td>
<i class="fa"><a href="https://gis.mcwater.services/arcgis/apps/webappviewer/index.html?id=b4d095e09a1443cda42158ab12412602&find=[concode]" [!]
[/!]target="arcgis" class="printable" title="ArcGIS">&#xf14c;</a></i>
</td>

[hideif "[thisline]"="line[index]"]
[hideif "[action]"="parse[index]"]
	<form method="post" action="[thispage]?[security]&ref_id=[ref_id]&action=parse[index]">
	<td>
	[showif "[thisline]"="[raw][thisline][/raw]"]
	<input type="text" name="coords" value="" style="width:310px;" autocomplete="off">
	[/showif]
	<button style="display:none;">Parse</button>
	</td>
	</form>
[/hideif]
[/hideif]


[showif "[action]"="parse[index]"]
[table name=coords&fields=lat,long]
[hideif [coords]=[raw][coords][/raw]][grep search=[,]&replace=	][grep search=[ ]&replace=][coords][/grep][/grep][/hideif]
[/table]
	<form method="post" action="[thispage]?[security]&save_coords=yes&ref_id=[ref_id]&thisline=line[index]">
	<td>
	[search table=coords&nelongdata=[blank]]
	[founditems]
	<input type="text" value="[lat]" name="lat" style="width:120px;"> ,<input type="text" value="[long]" name="long" style="width:120px;">
	<button>Save</button>
	[/founditems]
	[/search]
	</td>
	</form>
[/showif]

[showif "[thisline]"="line[index]"]
<td><a href="[thispage]?[security]" class="printable">OK Saved</a></td>
[/showif]

</tr>

[/founditems]
</table>
[/search]

[showif "[save_coords]"="yes"]
[replace db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]lat=[lat]&long=[long][/replace]
<a href="[thispage]?[security]" class="printable">Loading</a>

[/showif]

	[!]============content ends===================[/!]
	
	</div>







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