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
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>










<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	[include [fldr]/inc/006_setup.txt]
	[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[!]<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>[/!]
	[/showif]
	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]
	
	<div>
	


	
	[!]============content starts=================[/!]




[!]

[include [fldr]/inc/notes/sermon_note.txt]

[/!]
<div style="padding:10px;"></div>
<h2>Sermon Notes / Qualifications /</h2>
<table border=1 style="border-collapse:collapse;" cellpadding=7 cellspacing=0><tr><td valign=top width=12%>

<a href="[thispage]?[security]&get_sermon=qualif_elder" class="printable">Qualification of Elders</a>
<p>
<a href="[thispage]?[security]&get_sermon=qualif_deacon" class="printable">Qualification of Deacons</a>

<p>
<small>https://word2cleanhtml.com/</small>
<p>
Test MySword:<br>
[!]<a href="mysword://bibleref/1Ti/3/8" class="printable">1 Tim 3:8</a>[/!]
<p>
<a href="https://mysword.info/b?r=1Ti_3_8" class="printable">1 Tim 3:8</a>
<p>
[!]====
mysword://bibleref/XXX/chap/verse or r=XXX_chap_verse



=====[/!]
<p>
<a href="intent://bibleref/1Ti/3/8#Intent;scheme=mysword;package=com.riversoft.android.mysword;end">Open in MySword</a>

</td><td valign=top>

[if "[get_sermon]"="[raw][get_sermon][/raw]"][then]

[include [fldr]/client/[theclient]/sermon_notes/qualif_elders.htm]
[/then][else]

[showif "[get_sermon]"="qualif_elder"][include [fldr]/client/[theclient]/sermon_notes/qualif_elders.htm][/showif]
[showif "[get_sermon]"="qualif_deacon"][include [fldr]/client/[theclient]/sermon_notes/qualif_deacons.htm][/showif]

[/else][/if]

</td></tr>
</table>
	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]











</div></center>
</div>


	






<div class="noprint" id="footerOFF">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>