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
<div style="padding:0px;"></div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
[founditems]
<h1>[title] 
<span class="printthis">
<span style="border:1px solid #000;padding:4px;border-radius:15px;float:right;">&nbsp;CONFIDENTIAL&nbsp;</span></h1>
</span>
[/founditems][/search]
<hr>
</div></center>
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
	
	
	[!]============content starts=================[/!]





	<h1><i class="fa">&#xf114;</i> Common Folder (experimental) <a href="[thispage]?[security]"><button><i class="fa">&#xf021;</i> Refresh</button></a></h1>

<hr>


[table name=uploaded_files&fields=filename,moddate,size][listfiles path=[fldr]/share/]
[filename]	[moddate]	[size][/listfiles]
[/table]




<table><tr><td valign=top>

<iframe src="upload_file.dna?[security]&theclient=[theclient]&t=[t]" name="upload_frame" scrolling="no" [!]
[/!]width=400 height=150 class="top right bottom left" style="background:[if "[t]"="d"][then]#191919[/then][else]#fff[/else][/if];overflow:hidden;"></iframe>
<br>


<a href="[thispage]?[security]&delete_all=yes" class="printable">Delete All</a> 
[showif "[delete_all]"="yes"]
[listfiles path=[fldr]/share/] 
[deletefile file=[fldr]/share/[filename]]
<a href="[thispage]?[security]">All deleted!</a> 
[/listfiles] 
[/showif]

<br><strike>2mb (200kb)</strike> file limit per <a href="https://webmin.com" target=_blank class="printable">Webmin</a><br>
or get "Internal Server Error" (not working @ 130kb)

<p>



</td><td valign=top>


[table name=ext_icon&fields=the_ext	the_icon]
txt	&#xf0f6;
doc	&#xf1c2;
pdf	&#xf1c1;
xls	&#xf1c3;
jpg	&#xf1c5;
png	&#xf1c5;
gif	&#xf1c5;
[/table]

<table border=1 cellpadding=7 cellspacing=0 style="border-collapse:collapse;width:500px;">
<tr><th>&nbsp;</th><th align=center colspan=2>Filename</th><th align=center>Date</th><th align=center>File Size<br>(130kb limit)</th><th align=center>Action


<a href="sharefolder.tpl?[security]" class="printable"><i class="fa">&#xf021;</i></a>

</th></tr>


[search table=uploaded_files&nefilenamedata=[blank]&demoddatesort=1&moddatetype=date]
[founditems]
<tr><td>[index]</td><td align=center>



	[if [findstring source=[filename]&find=.]=0][then]
	&nbsp;
	[/then][else]
	[search table=ext_icon&bwthe_extdata=[!]
	[/!][getchars start=[math][findstring source=[filename]&find=.]+1[/math]&end=[math][countchars][filename][/countchars]-1[/math]][filename][/getchars]]
	[showif [numfound]=1][founditems]<i class="fa">[the_icon]</i>[/founditems][/showif]
	
	[/search]
	[/else][/if]

</td><td>
<a href="[fldr]/share/[filename]" target=_blank Title="Right-click to download" class="printable">[filename]</a> </td>
<td> [moddate]</td><td>[format thousands .0f][math][size]/1000[/math][/format]k</td><td>
<a href="[thispage]?[security]&del_file=[filename]" class="printable">Delete</a>

[showif "[del_file]"="[filename]"]

[deletefile file=[fldr]/share/[filename]]

[redirect url=[url][thispage]?[security][/url]]

[/showif]


</td></tr>
[/founditems]
[/search]
</table>
</td></tr></table>



<hr>
	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]




[showif "[role]"="author"]
	<h1>bottom-fix footer</h1>
storage folder

	<a href="[thispage]?[security]&showit=yes">Show</a> | <a href="[thispage]?[security]">Hide</a>
	[showif "[showit]"="yes"]
	<ol type=1>
	<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
	<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
	<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
	</ol>
	[/showif]



	<a href="[thispage]?[security]&modal=yes">moda</a>
	[showif "[modal]"="yes"]
				<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
				[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
				<center>
				<div style="max-width:90%;">
				 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
				 <div style="overflow-x:auto;">
					<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
					Edit Sunday Hymns</td><td align=right>
					<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
					[/!]style="text-decoration:none;" class="printable">&times;</a></span>
					</td></tr>
					<tr><td colspan=2 style="padding:10px;" class="top">
					<h1>occupies 80% of width responsive / max width of 600px</h1>
					
					<div style="width:500px;background:blue;">overflow 500px</div>
					</td></tr></table>
				</div>
				</div>
				</div>
				</center>
				</div>
	[/showif]
end
[/showif]



</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>