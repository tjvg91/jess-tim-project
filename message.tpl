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


[include [fldr]/inc/007_banner.txt]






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

	



[include [fldr]/id_photo/id_pic_dir.txt]


<div style="padding:5px;"></div>

<center>
<div style="padding:5px; max-width: 800px; overflow-x:auto;">

<table border=0 cellpadding=15 cellspacing=0 style="border-radius:10px;" class="top right bottom left">






<tr><td class="bottom">
	<table width=100%><tr><td width=100>
	Your Message</td>
		<form method="post" action="[thispage]?[security]&post_message=yes">
		
		<input type="hidden" name="whosaid" value="[uid]">
		<input type="hidden" name="this_ip" value="[ipaddress]">
		<script>
		// This script sets OSName variable as follows:
		// "Windows"    for all versions of Windows
		// "MacOS"      for all versions of Macintosh OS
		// "Linux"      for all versions of Linux
		// "UNIX"       for all other UNIX flavors 
		// "Unknown" indicates failure to detect the OS
		var OSName="unknown";
		if (navigator.appVersion.indexOf("Win")!=-1) OSName="windows";
		if (navigator.appVersion.indexOf("Mac")!=-1) OSName="macos";
		if (navigator.appVersion.indexOf("X11")!=-1) OSName="unix";
		if (navigator.appVersion.indexOf("Linux")!=-1) OSName="linux";
		if (navigator.appVersion.indexOf("Android")!=-1) OSName="android";
		document.write('<input type=hidden name=os_name type=text value='+OSName+'>');
		</script>
		<input type="hidden" name="stamp_date" value="[math]{[date]}[/math]">
		<input type="hidden" name="stamp_time" value="[math]{[time]}[/math]">
	<td style="border-radius: 15px; padding: 0px 10px; background-color: #fff;" class="top right bottom left">
		<input type="text" name="mymsg" style="width: 90%; padding: 7px; border: none;">
	</td><td align=left>
		<button class="fa printable" style="font-size: 18px; border: none; background: none;">&#xf1d9;</button></td>
		</form>
	
		
[showif "[post_message]"="yes"]
[append db=[fldr]/client/[theclient]/messg.db][!]
[/!]sku=[search db=[fldr]/client/[theclient]/messg.db&neskudata=[blank]][!]
[/!][if [numfound]=0][then]1[/then][else][math][max field=sku]+1[/math][/else][/if][/search][!]
[/!]&this_ip=[this_ip]&whosaid=[whosaid]&os_name=[os_name]&stamp_date=[stamp_date]&stamp_time=[stamp_time]&mymsg=[url][mymsg][/url][!]
[/!][/append]
[redirect url=[url][thispage]?[security][/url]]
[/showif]
	</td></tr>
	</table>
</td></tr>





<tr><td>



	[search db=[fldr]/client/[theclient]/messg.db&neskudata=[blank]&destamp_datesort=1&stamp_date=number&destamp_timesort=2&stamp_time=number]
	[if [numfound]=0][then]No Message<br>[/then][else]
	<table cellpadding=5 cellspacing=0 border=0 width=100%>
	[founditems]
	<tr><td align="[if [uid]=[whosaid]][then]right[/then][else]left[/else][/if]" style="padding:10px 10px;" valign=top>

		[if [uid]=[whosaid]][then]
			<table width=80%><tr>
			<td align=right valign=top>
			<div>
				<table style="text-align:right;"><tr>
				<td class="top right bottom left" style="padding:2px 10px;border-radius:15px;">[mymsg]</td></tr></table>
			</div>		
			<div style="padding: 5px;">
			<a href="[thispage]?[security]&delete_msg=yes&del_sku=[sku]" class="printable" title="Delete this message"><i class="fa">&#xf014;</i></a>
			[math date][stamp_date][/math] @ 
			[format seconds_to_time %I:%M %p][stamp_time][/format]
			
			[search db=[fldr]/data/os_name.db&eqos_namedata=[os_name]]
			[founditems]<a href="[this_ip]" target=_blank class="printable" title="IP Adrress: [this_ip]"><i class="fa">[os_sym]</i></a>[/founditems][/search]
			</div>
			
			</td><td valign=top width=40 align=center>
			<img src="[fldr]/id_photo/[!]
			[/!][if [search table=id_photo&neseqdata=[blank]][numfound][/search]=0][then][!]
				[/!][search db=[fldr]/data/uid.db&equiddata=[whosaid]][founditems][!]
				[/!][if [countchars][sex][/countchars]=0][then]noavatar.jpg[/then][else][!]
				[/!][if "[sex]"="f"][then]female.png[/then][else]male.png[/else][/if][/else][/if][!]
				[/!][/founditems][/search][!]
			[/!][/then][else][!]
			[/!][search table=id_photo&neseqdata=[blank]&max=1][founditems][photo][/founditems][/search][!]
			[/!][/else][/if]" width=32 height=32 border=0 style="border:1px solid #999;vertical-align: middle;border-radius:50%;">
			</td></tr>
			</table>
		[/then][else]
			<table width=80%><tr><td valign=top style="padding-right:10px;" width=40>
			
			<span  style="position: relative;display: inline-block;">[!]
			[/!][search table=id_pic&bwfilenamedata=[whosaid]][!]
			[/!][if [numfound]=0][then][!]
			[/!]<img src="[fldr]/id_photo/[search db=[fldr]/data/uid.db&equiddata=[whosaid]][!]
				[/!][if [numfound]=0][then]noavatar.jpg[/then][else][!]
				[/!][founditems][!]
				[/!][if [countchars][sex][/countchars]=0][then]noavatar.jpg[/then][else][!]
				[/!][if "[sex]"="f"][then]female.png[/then][else]male.png[/else][/if][/else][/if][!]
				[/!][/founditems][!]
				[/!][/else][/if][/search]" width=32 height=32 border=0 style="border:1px solid #999;vertical-align: middle;border-radius:50%;">[!]
			[/!][/then][else][!]
			[/!][founditems][!]
			[/!]<img src="[fldr]/id_photo/[filename]" width=32 height=32 border=0 style="border:1px solid #999;vertical-align: middle;border-radius:50%;">[!]
			[/!][/founditems][/else][/if][!]
			[/!][/search][!]
			
			[/!][hideif [search table=uid_online&eqall_uidsdata=[whosaid]][numfound][/search]=0][!]
			[/!]<span style="position: absolute;bottom: 0px;right: -5px;border-radius: 50%;border:1px solid #fff;background-color:#31a24c;width:12px;height:12px;"></span>[!]
			[/!][/hideif][!]
			[/!]</span>
			

			</td><td>
			<div>[capitalize][search db=[fldr]/data/uid.db&equiddata=[whosaid]][founditems]
			[if [countchars][nick][/countchars]=0][then][!]
			[/!][if [countchars][first_name][/countchars]=0][then][last_name][/then][else][first_name][/else][/if][!]
			[/!][/then][else][nick][/else][/if]
			[/founditems][/search][/capitalize]</div>
			
			<div>
				<table><tr>
				<td class="top right bottom left" style="padding:2px 10px;border-radius:15px;">[mymsg]</td></tr></table>
			</div>
			
			<div>[math date][stamp_date][/math] @ 
			[format seconds_to_time %I:%M %p][stamp_time][/format]
			
			[search db=[fldr]/data/os_name.db&eqos_namedata=[os_name]]
			[founditems]<a href="[this_ip]" target=_blank class="printable" title="IP Adrress: [this_ip]"><i class="fa">[os_sym]</i></a>[/founditems][/search]
			[showif "[role]"="author"]
			<a href="[thispage]?[security]&delete_msg=yes&del_sku=[sku]" class="printable" title="Delete this message"><i class="fa">&#xf014;</i></a>
			[/showif]
			
			</div>
			</td></tr>
			</table>
		[/else][/if]
	
	</td></tr>
	[/founditems]
	</table>
	[/else][/if]
	
	[/search]

</td></tr>
</table>
</div>
</center>

[showif "[role]"="author"]
<a href="https://messages.google.com/web" target=_blank class="printable"><button>Google Messages</button></a>
[/showif]

<div style="padding:5px;"></div>
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]






[showif "[delete_msg]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Delete this message?</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				<div style="width:80%;padding:10px;border-radius:15px;" class="top right bottom left">
				[search db=[fldr]/client/[theclient]/messg.db&eqskudata=[del_sku]]
				[founditems][mymsg][/founditems][/search]
				</div>
				<div style="text-align:center;padding:10px;">
				<a href="[thispage]?[security]&confirm_del_msg=yes&delete_msg=yes&del_sku=[del_sku]"><button>Yes</button></a>
				
				&nbsp; 
				<a href="[thispage]?[security]"><button>No</button></a>
				</div>
				
				[showif "[confirm_del_msg]"="yes"]
				<h1>Deleting...[del_sku]</h1>
				[delete db=[fldr]/client/[theclient]/messg.db&eqskudata=[del_sku]] 
				[redirect url=[url][thispage]?[security][/url]]
				[/showif]
				
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]




</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>