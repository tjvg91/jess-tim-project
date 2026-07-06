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
	[/!]



[showif "[show_letter]"="yes"]
[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
[founditems] Letter - [concode][/founditems][/search]
[/showif]

</title>

[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]
</head>
<body>
<div id="container">[!]====container footer bottm-fix div===[/!]
[include [fldr]/inc/005_timeout.txt]
<div class="noprint">
	<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
		<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
		<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
	</div>
	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div>
</div>




[!]===REMOVE? FOR ontainer footer bottm-fix div==== </div>====[/!]
</div>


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


	<div class="scrollbar">
	[!]============content starts=================[/!]

[text]lastyear=[format days_to_date %Y][math]{[date]}-{00/00/0001}[/math][/format][/text]
[text]thisyear=[format days_to_date %Y][math]{[date]}[/math][/format][/text]
[text]nextyear=[format days_to_date %Y][math]{[date]}+{00/00/0001}[/math][/format][/text]
[text]thismonth=[format days_to_date %m][math]{[date]}[/math][/format][/text]


<div style="padding:10px 0px;" class="printthis"></div>


	[include [fldr]/inc/mssd/meter_parameter.txt]
	







<a href="[thispage]?[security]&export_excel=yes&thisparameter=[parameter]" class="printable">Exports to Excel</a>




	<table border=0 cellpadding=4 cellspacing=0 class="right top" width=100% id="tblData">


	<thead><tr><th class="left bottom">&nbsp;
	</th><th class="left bottom">Map</th><th class="left bottom">Concode</th>
	<th class="left bottom noprint">Group</th><th class="left bottom noprint">Status</th>
	<th class="left bottom" width=100>JO #</th><th class="left bottom">Zone</th>
	<th class="left bottom">Account Name</th><th class="left bottom">Addr</th>
	<th class="left bottom">Brand-Size</th><th class="left bottom">Serial No.</th><th class="left bottom">Condition</th>
	<th class="left bottom">Installation</th>
	
	</tr></thead>
		
	[include [fldr]/inc/mssd/all_meter.txt]
		
	<tr><td colspan=13 align=center class="left bottom">
	End of list.
	
	</td></tr>
	</table>




parameter=[thisparameter]

[showif "[export_excel]"="yes"]<pre>*writefile [fldr]/temp/xxx.xls][!]
[/!]#	concode	zone	account name	address	Brasd/size	serial	condition	installed	due date[!]
[/!][search table=all_meter&neseqdatarq=[blank][thisparameter]][founditems]
[index]	x[concode]	[hideif [zone]=0][format .2d][zone][/format][/hideif]	[!]
[/!][search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][!]
[/!][founditems][account_name]	[unurl][address][/unurl][/founditems][/search]	[brand]-[size]	[sn]	[uppercase][cond][/uppercase]	[ins_date]	[last_due]
[/founditems][/search][/writefile*</pre>
[/showif]

	[!]============content ends===================[/!]
	
	</div>


[!]=====action begins====[/!]
	<div class="noprint">






	</div>
[!]=====action ends====[/!]





</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>



<span class="noprint"><button onclick="topFunction()" id="myBtn" title="Go to top">Top</button></span>


[!]====container footer bottm-fix div===[/!]</div>

<div id="togglefooter"></div>
<script>

//gototop
var mybutton = document.getElementById("myBtn");

// When the user clicks on the button, scroll to the top of the document
function topFunction() {
  document.body.scrollTop = 0;
  document.documentElement.scrollTop = 0;
}

//footer
var endfooter = document.getElementById("togglefooter");

// When the user scrolls down 20px from the top of the document, show the button
window.onscroll = function() {scrollFunction()};

function scrollFunction() {
  if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
    endfooter.style.display = "block";
  } else {
    endfooter.style.display = "none";
  }
    if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
    mybutton.style.display = "block";
  } else {
    mybutton.style.display = "none";
  }
}

</script>

</body>
</html>