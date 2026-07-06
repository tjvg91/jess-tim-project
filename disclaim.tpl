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
[!]
[include [fldr]/inc/005_timeout.txt]
[/!]

<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>



[!]=====
<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
<h1>Disclaimer</h1>
<hr>
</div></center>
</div>

<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
====[/!]



<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


[!]*-------
[include [fldr]/inc/006_setup.txt]
----*[/!]



<div style="overflow-x:auto;">
<p>





[!]============CONTENT STARTS=============[/!]



<div style="display: table; width: 100%;">
	<div class="col" align=right><h1>General Disclaimer of Liability:</h1></div>
	<div class="col">
	<div style="line-height:200%;">[include [fldr]/inc/disclaim.txt]</div>
	</div>
</div>

[!]============CONTENT ENDS=============[/!]

</div></center>
</div>












[include [fldr]/inc/footer.txt]
</body>
</html>