<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>


<title>[thislogo] Preventive Maintenance[!]
	[/!][search table=page_title&eqpage_filedata=[thispage]][!]
	[/!][hideif [numfound]=0] - [founditems][page_label][/founditems][/hideif][!]
	[/!][/search][!]
	[/!]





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

[include [fldr]/inc/006_setup.txt]
<center>




<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[include [fldr]/inc/mssd/search.txt]

<hr>
</div>
</center>
</div>






<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	<div class="scrollbar">
	[!]============content starts=================[/!]
	
<center>
<table border=0>
<tr><td>
<h1>[theyear] Small (&frac12;") Water Meter Preventive Maintenance Program</h1>
<script type="text/javascript" src="[fldr]/lib/xlsx.full.min.js"></script>
[include [fldr]/inc/mssd/prev_maint.txt]
</td></tr>
</table>
</center>


[!]======
[search db=[fldr]/client/[theclient]/[theyear]/small_prev.db&nerep_datedata=[blank]][numfound][/search]x
<table cellpadding=14 cellspacing=0 border=1 style="border-collapse:collapse;">
<tr><td>Job Orders</td><td align=center>
[search db=[fldr]/client/[theclient]/[theyear]/small_prev.db&neconcodedata=[blank]][numfound][/search]
</td></tr>
<tr><td>Replaced</td><td align=center>
[search db=[fldr]/client/[theclient]/[theyear]/small_prev.db&nesn_newdata=[blank]][numfound][/search]
</td></tr>
<tr><td>Acted</td><td align=center>
[search db=[fldr]/client/[theclient]/[theyear]/small_prev.db&nerep_datedatarq=[blank]&eqsn_newdatarq=[blank]][numfound][/search]
</td></tr>
<tr><td>Functional</td><td align=center>
[search db=[fldr]/client/[theclient]/[theyear]/small_prev.db&&netest_datedatarq=[blank]&eqremarksdatarq=[blank]&seqsort=1&seqtype=number]
[numfound][/search]
</td></tr>
</table>
======[/!]









	[!]============content ends===================[/!]
	
	</div>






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