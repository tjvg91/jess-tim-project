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



<div style="padding:30px 0px;" class="printthis">&nbsp;</div>

<center>
<table><tr><td>

<h1><i class="fa">&#xf0e4;</i> Water Meter Size Schedule</h1>

[!][sched][/!]
<p>

[showif "[sched]"="sched_size"]
[search db=[fldr]/client/[theclient]/db/sizes.db&nesizedata=[blank]&sizesort=1]



<table border=1 cellpadding=20 cellspacing=0 style=border-collapse:collapse;">

<tr>
<td colspan=2 align=center>Meter Size</td>

<td rowspan=2 align=center>Accuracy<br>Testing Fee</td>
<td rowspan=2 align=center>Minimum<br>Water Fee<br>
first 10 cbm<br>(per cubic meter)</td>
<td colspan=2 align=center>Term (in years)<br>preventive maintenance cycle</td>

</tr>
<tr>
<td align=center>
<small><i>inside diameter</i></small><br>(inches)</td><td align=center><small><i>outside diameter</i></small><br>(mm)</td>



<td align=center>Previous Original<br>setup</td><td align=center>Current Adjusted<br>Frequency</td>
</tr>



<tr><td align=center>½"<br>Recon</td><td align=center>15 mm</td><td align=center>&#151;</td><td align=center>&#151;</td><td align=center>7 yrs.</td><td align=center>7 yrs.</td></tr>

[founditems]
<tr><td align=center>[sign]"</td><td align=center>[mm] mm</td><td align=right>

[format thousands .2f][test_fee][/format]</td><td align=right>[format thousands .2f][fees][/format]</td><td align=center>[jam]

[hideif [countchars][jam][/countchars]=0]
[if [jam]>1][then] yrs.[/then][else]yr.&nbsp;[/else][/if]
[/hideif]


</td>
<td align=center>



[if [math][term]-[jam][/math]<0][then]<i class="fa">&#xf063;</i>[/then][else]&nbsp;&nbsp;[/else][/if][!]
[/!]&nbsp;[term][!]
[/!][hideif [countchars][term][/countchars]=0][if [term]>1][then] yrs.[/then][else] yr.&nbsp;[/else][/if][/hideif]


</td></tr>
[/founditems]
</table>
[/search]
[/showif]

</td></tr></table>
</center>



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