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


<div id="container"[showif "[landing]"="custom"] style="[!]
[/!]background-image: url([fldr]/client/[theclient]/files/bg/custom_main.jpg);[!]
[/!]background-repeat: no-repeat; background-size: cover; background-attachment: fixed;"[/showif]>

[!]====container footer bottm-fix div===[/!]





[include [fldr]/inc/005_timeout.txt]
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>


[!]===============<div>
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
</div>==============================[/!]



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


[include [fldr]/inc/calendar_table.txt]




[if "[landing]"="custom"][then]
[!]----<h1>role = [role], [landing]</h1> style="background-color:red;padding:14px;color:#fff;"---[/!]
<div class="scrollbar">[!]===mssd===[/!]
[include [fldr]/client/[theclient]/inc/main.txt]
</div>

[/then][else]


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
	
		<div style="padding:7px;">[!]========SPACER===========[/!]</div>
		
		
		

		
		[!]============content starts=================[/!]
					
		
		[if "[landing]"="template"][then]

				[showif "[role]"="author"]look for dashboard @ [theclient] folder[/showif]
				<div class="scrollbar">[include [fldr]/inc/school/search.txt]</div>
				<div style="padding:10px;"></div>
							[if "[school_action]"="search"][then]
							<div style="min-height:300px;padding:10px;" class="scrollbar">
							[include [fldr]/inc/school/result.txt]
							</div>
							[/then][else]
							<div class="scrollbar">[include [fldr]/inc/dashboard_school.txt]</div>
							[/else][/if]
		[/then][else]
				<div class="scrollbar">[include [fldr]/inc/dashboard.txt]</div>


		[/else][/if]
		[!]============content ends===================[/!]
		
		
	[/else][/if]
	[/hideif]

[/else][/if]




<div style="padding:20px;">[!]========SPACER===========[/!]</div>





</div></center>
</div>











<div class="noprint" id="footer">

[include [fldr]/inc/footer.txt]

</div>





</body>
</html>