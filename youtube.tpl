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





<div style="padding:5px;"></div>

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

<center>
<table border=0 cellpadding=4 cellspacing=0><tr>
<form id="purchaseOrderForm" action="[thispage]?[security]" method="POST">
<td><input style="padding:7px;font-size:18px;width:500px;" type="text" name="youtube_url" value="[!]
[/!][hideif '[youtube_url]'='[raw][youtube_url][/raw]'][youtube_url][/hideif]" 
placeholder="Paste Youtube URL here"></td><td><button class="b3d blue">Watch</button></td>
</form></tr>
</table>
</center>

[showif "[youtube_url]"="[raw][youtube_url][/raw]"]
[text]youtube_url=https://www.youtube.com/watch?v=2dJFlVEjAac[/text]
[/showif]


<hr>
youtube_url=[youtube_url]<br>
<br>
<a href=[thispage]?[security]&youtube_url=[url]https://www.youtube.com/watch?v=ok3HnpZMW9k[/url]">Cruystal Music</a><br>

<a href=[thispage]?[security]&youtube_url=[url]https://www.youtube.com/watch?v=T4zyHYZ9TPs[/url]">Enya</a><br>



<br>
<center>
<iframe src="https://www.youtube.com/embed/[getchars start=33&end=43][youtube_url][/getchars]?autoplay=1" [!]
[/!]frameborder="0" style="width: 672px;height: 520px;" allowfullscreen class="top right bottom left"></iframe>
</center>

<div style="padding:15px;"></div>

[!]

450:?		
16:9 	9/16	56.25% x 450 = 253.125
or 450 x .5625 = 253, so 450 x 253

Aspect Ratio,Ratio Calculation (H/W),Padding-bottom (%),Use For
16:9,9÷16,56.25%,"Most common (Modern, HD videos)."
4:3,3÷4,75%,"Older, Standard Definition (SD) content."
9:16,16÷9,177.78%,Vertical/Portrait videos (YouTube Shorts).


<div style="position: relative; width: 100%; padding-bottom: 56.25%; height: 0; overflow: hidden; max-width: 450px; margin: 0 auto;">
<iframe src="https://www.youtube.com/embed/[getchars start=33&end=43][youtube_url][/getchars]" [!]
[/!]frameborder="0" style="position: absolute;top: 0;left: 0;width: 100%;height: 100%;" allowfullscreen ></iframe>
</div>

https://www.youtube.com/watch?v=2dJFlVEjAac
2dJFlVEjAac

https://www.youtube.com/watch?v=zZfd_2i60dg

youtube-nocookie.com
[/!]
	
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