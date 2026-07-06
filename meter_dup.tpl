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





	<h1>Duplicate Serial No.</h1>
	
[table name=all_active_meter&fields=ref_id,concode,group,ins_date,sn,size,brand,status][!]
[/!][search db=[fldr]/client/[theclient]/db/profile.db&eqstatusdatarq=[blank]][founditems]
[ref_id]	[concode]	[group]	[!]
		[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
		[/!][founditems][!]
		[/!][ins_date]	[sn]	[size]	[brand][!]
		[/!][/founditems][!]
		[/!][/search]	[status][!]
[/!][/founditems][/search]
[/table]

[table name=detect_duplicate&fields=ref_id,concode,group,brand,size,sn,concode_count][!]
[/!][search table=all_active_meter&nesndatarq=[blank]][founditems]
[ref_id]	[concode]	[group]	[brand]	[size]	[sn]	[!]
[/!][search table=all_active_meter&eqsndata=[sn]][numfound][/search][!]
[/!][/founditems][/search]
[/table]

[search table=detect_duplicate&grconcode_countdatarq=1&eqgroupdatarq=comm&snsumm=t]
[showif [numfound]=0]
<center>
<div style="height: 100px;"></div>
<i class="fa" style="font-size: 148px;">&#xf118;</i><p>
<h1>Limpyoha sa records ahh! walay duplicate!</h1>
</center>
[/showif]

[hideif [numfound]=0]
<table border=1>
[founditems]
<tr><td>[index]</td><td>[brand] ([size]) - 
<a href="meter_sn.tpl?[security]&sn=[sn]" class="printable">[sn]</a></td><td>[concode_count]</td><td>
[search table=all_active_meter&eqsndata=[sn]][founditems]
<a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a>[hideif [index]=[numfound]], [/hideif][/founditems][/search]
</td>
</tr>
[/founditems]
</table>
[/hideif]

[/search]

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