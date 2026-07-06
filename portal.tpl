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

	
	
	<table><tr><td valign=top>
	<h1><i class="fa">&#xf269;</i> Firefox Portal</h1>
		<table cellpadding=7 cellspacing=0>
		<tr><td>Portal</td><td>
		<input type="text" value="file://///172.168.100.23/orasource/HRIS.htm" size="45" onClick="return fieldtoclipboard.copyfield(event, this)"/>
		</td></tr>
		<tr><td>HRIS</td><td>
		<input type="text" value="wtr_mtr_maint_divm" size="20" onClick="return fieldtoclipboard.copyfield(event, this)"/>
		<input type="text" value="pd_dm_oic" size="20" onClick="return fieldtoclipboard.copyfield(event, this)"/>
		</td></tr>
		</table>
		<script src="[fldr]/lib/fieldtoclipboard.js"></script>
	</td><td valign=top>
		<iframe src="[fldr]/client/[theclient]/files/hris.htm" height="400" width="600">
	</td></tr>
	</table>
	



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