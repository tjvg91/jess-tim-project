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

<script type="text/javascript" src="[fldr]/lib/sort-table.js"></script>

<body>
[include [fldr]/inc/005_timeout.txt]
<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]

<div style="padding:7px;">[!]========SPACER===========[/!]</div>
<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


[include [fldr]/inc/006_setup.txt]
[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>
[/showif]
[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
[/then][else]
<div style="overflow-x:auto;">



[!]============content starts=================[/!]

<div class="noprint">
[include [fldr]/inc/school/search.txt]
</div>








<video width="400" controls>
  <source src="[fldr]/client/[theclient]/files/video/ibong_adarna.mp4" type="video/mp4">
  
  Your browser does not support HTML video.
</video>

<p>

Ibong Adarna Aralin 11-20
(<a href="https://web.facebook.com/watch/?v=522026025643834" target="_blank">Source</a>)
</p>




















<div style="padding-bottom:100px;"></div>

[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]














</div></center>
</div>











<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>