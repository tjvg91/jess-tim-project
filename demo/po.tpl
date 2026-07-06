<!HAS_WEBDNA_TAGS>


<!--
[text]t=d[/text]
[text]fldr=../[if [ipaddress]=127.000.000.001 ][then]webdna[/then][else]chron[/else][/if][/text]

[text]theclient=50001[/text]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[!]==detect if safari===[/!]

[text]safari_ver=[showif [findstring source=[browsername]&find=safari]>0][!]
[/!][showif [findstring source=[browsername]&find=Version/]>0][!]
[/!][getchars start=[findstring source=[math][browsername]&find=version/]+7[/math]&end=[math][browsername]&find=version/]+7[/math]][browsername][/getchars][!]
[/!][/showif][!]
[/!][/showif][/text]
-->


<!DOCTYPE html>


<html>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="dark light">





[text]themonth=[!]
[/!][showif [theyear]=[format days_to_date %Y][math]{[date]}[/math][/format]][format days_to_date %m][math]{[date]}[/math][/format][/showif][!]
[/!][showif [theyear]<[format days_to_date %Y][math]{[date]}[/math][/format]]12[/showif][!]
[/!][/text]

<title>Demo</title>



<link rel="shortcut icon" type="image/x-icon" href="img/favicon.ico">
<link rel="stylesheet" href="[fldr]/css/font-awesome.min.css">



[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]

<style>


/* Medium devices (tablets, 768px and up) The navbar toggle appears at this breakpoint */
@media (min-width: 100px) {
.fs_border_scale {}
.font_scale {font-size:18px;}
.notes {display:none;}
}

/* Large devices (laptop, 992px and up) */
@media (min-width: 750px) {
.fs_border_scale {border:1px solid [if "[t]"="d"][then] #ccc[/then][else] #000[/else][/if];}
.font_scale {font-size:2.5vw;}
.notes {display:block;}
}

</style>


<body topmargin=0 leftmargin=0 rightmargin=0 bottommargin=0 bgcolor=#212121>

[text]keywordLength=128[/text]
[text]chars=abcdefghijkmprstuvwxyz0123456789~@$^*ABCDEFGHJKLMNPQRSTUVWXYZ[/text]
[text]max=[countchars][chars][/countchars][/text]
[text]key=[/text]
[loop start=1&end=[keywordLength]]
  [text]X=[math]ceil([random format=float]*[max])[/math][/text]
  [text]key=[key][getchars start=[X]&end=[X]][Chars][/getchars][/text]
[/loop]

[text]security=[key][/text]

<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include demo/inc/navmobile.txt]</div>
<div class="nav_tab">[include demo/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>





<div style="padding:5px;">&nbsp;</div>



<center>
<div style="padding-bottom:25px;overflow-x:auto;">

<table style="background:#fff;color:#000;">
<tr><td style="padding:10px;wdith:728px;">
[include demo/po.txt]
</td></tr></table>
</div>
	
</div>
</center>


<div style="padding:25px;" class="noprint">

&nbsp;

</div>


<div class="noprint">
[include demo/inc/footer.txt]
</div>
</body>
</html>