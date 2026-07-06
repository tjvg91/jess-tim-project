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



<title>Check Writer</title>




<link rel="shortcut icon" type="image/x-icon" href="[search table=files&eqfilenamedata=favicon.ico][!]
[/!][if [numfound]=0][then][fldr]/img/favicon.ico[!]
[/!][/then][else][fldr]/client/[theclient]/files/favicon.ico[!]
[/!][/else][/if][!]
[/!][/search]">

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

[showif "[display_fs]"="[raw][display_fs][/raw]"]
[text]display_fs=poster[/text]
[/showif]


<div class="noprint">	
	<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include inc/navmobile.txt]</div>
	<div class="nav_tab">[include inc/navdesk.txt]</div>
	</div>
	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>




[text]theyear=2023[/text]
[text]themonth=12[/text]


[search db=[fldr]/data/client.db&eqclient_iddata=[theclient]]
[founditems]
[text]c=[public_id][/text]
[/founditems]
[/search]





<div style="padding:5px;" class="noprint">&nbsp;</div>



<center>





<div style="overflow-x:auto;" class="noprint">[include inc/cheque.txt]</div>



<div style="width:765px;height:250px;position: relative;" class="printthis">
[hideif "[payee]"="[raw][payee][/raw]"]
	[showif "[check_action]"="cross"]
	<div id="acct_payee_bg"><div id="acct_payee_text" style="top: 35px; left: 0px;">&nbsp; &nbsp;A/C PAYEE ONLY &nbsp; &nbsp; </div></div>
	[/showif]
	
	<div style="position: absolute;top: 47px; left: 580px; font-size:12px;">[!]
	[/!][uppercase][format days_to_date %B %d, %Y][math]{[check_date]}[/math][/format][/uppercase]</div>
	
	<div style="position: absolute;top: 78px; left: 120px; font-size:12px;">***[uppercase][payee][/uppercase]***</div>
	
	<div style="position: absolute;top: 75px; left: 570px; font-size:12px;">***[format thousands 0.2f][check_amt][/format]***</div>
	
	<div style="position: absolute;top: 110px; left: 100px; font-size:12px;">
	[if "[whole_no].[dec_no]"="[check_amt]"][then]
	***[uppercase][english][/uppercase][if [dec_no]=0][then] PESO[showif [check_amt]>1]S[/showif] ONLY.[/then][else] PESO[showif [whole_no]>1]S[/showif] & [dec_no]/100 ONLY.[/else][/if]***
	[/then][else]&nbsp;Error[/else][/if]
	</div>
[/hideif]
	
</div>


</center>


<div style="padding:25px;" class="noprint">
&nbsp;</div>


<div class="noprint">
[include inc/footer.txt]
</div>
</body>
</html>