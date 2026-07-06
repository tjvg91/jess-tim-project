<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>[thislogo] Bible</title>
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
<div style="padding-bottom:43px;background-color:#[if "[t]"="d"][then]191919[/then][else]fff[/else][/if];"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>

[!]===from form in directory.txt===[/!]
[showif "[assist_bk_id]"="yes"]
[search db=[fldr]/inc/bible/data/bk_id.db&eqbk_iddata=[this_bk_id]]
[founditems]
[text]book=[book][/text]
[text]bk_id=[bk_id][/text]
[text]thischapter=1[/text]
[/founditems]
[/search]
[/showif]



<style>
.bibledrop {
    position: relative;
    display: inline-block;
    font-family: sans-serif;
    font-size: 12px;
}

.bibledropping:hover {background-color:red;}


.bibledrop-content {
    display: none;
    position: absolute;
    right: 0;
    background-color: [if "[t]"="d"][then]#999999[/then][else]#f9f9f9[/else][/if];
    min-width: 160px;
    box-shadow: 0px 8px 16px 0px rgba(0,0,0,0.2);
}
.bibledrop-content a {
    color: #000;
    text-decoration: none;
    [!]display: block;[/!]
}

.bibledrop:hover .bibledrop-content {
    display: block;
}

@media (max-width: 718px) {
  .hide_bible {
    display: none;
  }
}
</style>


<div style="position:fixed;width:100%; z-index: 11;background-color:#[if "[t]"="d"][then]191919[/then][else]fff[/else][/if];">
<div style="padding:7px;"></div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">





<table width=100% border=0 cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" width=20%>
<span class="hide_bible">Bible: </span><small>NASB</small></td><td style="font-size:24px;" width=60% align=center>

	[hideif [view]=[raw][view][/raw]]
	<span class="mobile">

	<div class="bibledrop top right bottom left" style="border-radius:30px;padding:2px 10px;cursor:pointer;font-size:18px;">
		[search db=[fldr]/inc/bible/data/bk_id.db&eqbk_iddata=[bk_id]][founditems]
		[capitalize][book][/capitalize][/founditems][/search]
		<div class="bibledrop-content" style="font-size:14px;text-align:left;right:0;min-width:200px;overflow: auto;height:300px;border:1px solid #ccc;z-index:200;">
		[search db=[fldr]/inc/bible/data/bk_id.db&nebk_iddata=[blank]&bk_idsort=1&bk_idtype=number]
		<table cellpadding=0 cellspacing=0 border=0 width=100%>
		[founditems]
		<tr><td class="bibledropping" style="[showif [bk_id]=[this_bk_id]]background:#5f7d8e;[/showif]padding:4px;">
		<a href="[thispage]?[security]&view=directory&book=[book]&bk_id=[bk_id]&this_bk_id=[bk_id]&thischapter=1" class="printable">[book]</a>
		</td></tr>
		[/founditems]
		</table>
		[/search]
		</div>
	</div>
	<div class="bibledrop top right bottom left" style="border-radius:30px;padding:2px 20px;cursor:pointer;font-size:18px;">
		[thischapter]
		<div class="bibledrop-content" style="font-size:14px;text-align:center;left:0;min-width:100px;overflow: auto;height:300px;border:1px solid #ccc;z-index:200;">
		[search db=[fldr]/inc/bible//toc.db&eqbk_iddata=[bk_id]&chaptersort=1&chaptertype=number&chaptersumm=t]
		
		<table cellpadding=0 cellspacing=0 border=0 width=100%>
		[founditems]
		<tr><td class="bibledropping" style="[showif [thischapter]=[chapter]]background:#5f7d8e;[/showif]padding:4px;">
		<a href="[thispage]?[security]&view=directory&book=[book]&bk_id=[bk_id]&this_bk_id=[bk_id]&thischapter=[chapter]" class="printable" style="text-decoration:none;">[chapter]</a>
		
		</td></tr>
		[/founditems]
		</table>
		[/search]
		</div>
	</div>
	
	
	
	[hideif "[the_verse]"="[raw][the_verse][/raw]"]
	<div class="bibledrop top right bottom left" style="border-radius:30px;padding:2px 20px;cursor:pointer;font-size:18px;">
	v[the_verse]
	</div>[/hideif]
	
	</span>
	
	<span class="full">
	[search db=[fldr]/inc/bible/data/bk_id.db&eqbk_iddata=[bk_id]][founditems]
	[capitalize][book][/capitalize][/founditems][/search] [thischapter][hideif "[the_verse]"="[raw][the_verse][/raw]"]:[the_verse][/hideif]
	
	[!]verse=[verse] line=[line][/!]
	</span>

	[/hideif]


</td><td align=right width=20%>

[hideif [view]=[raw][view][/raw]]
<table cellpadding=0 cellspacing=0 border=0>
<tr><td class="bibledrop" style="cursor:pointer;font-size:14px;">
	<i class="fa">&#xf078;</i>
	<div class="bibledrop-content" style="right:0;min-width:300px;overflow: auto;height:auto;z-index:200;bacKground-color:transparent;">
	<center style="padding:15px;">
	<div style="padding:15px;background:#ccc;color:#000;font-size:12px;">
	<table cellpadding=0 cellspacing=0 border=0><tr><td><input type="range" id="sizeSlider" min="10" max="48" value="12"></td><td valign=center><span id="currentSize">12</span>px</td></tr></table>
	</div>
	</center>
	</div>
</td><td><div style="padding:7px;"></div></td><td>
<a href="[thispage]?[security]" class="printable"><i class="fa" style="font-size:24px;">&#xf00d;</i></a>
</td></tr></table>
[/hideif]


</tr></tr></table>
<hr>
</div></center>
</div>

<div style="padding:30px;">[!]====sapcer====[/!]</div>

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

	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]
	
	<div style="overflow-x:auto;">


	
	[!]============content starts=================[/!]

[!]=========Determine bible version==================[/!]
[search db=[fldr]/inc/bible/data/settings.db&eqOptiondata=version]
[founditems]
[text]version=[default][/text]
[/founditems]
[/search]

[!]=========Determine access history==================[/!]
[search db=[fldr]/inc/bible/pers/hist.db&neseqdata=0]
[text]history=[if [numfound]=0][then][!]
[/!]Start @ Gen 1:1[/then][else][!]
[/!]Last opened is Seq=[max field=seq][/else][/if][!]
[/!][/text]
[/search]



[showif [view]=[raw][view][/raw]]
[include [fldr]/inc/bible/main.txt]

[/showif]

[showif "[view]"="directory"]
[include [fldr]/inc/bible/directory.txt]

[/showif]













	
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