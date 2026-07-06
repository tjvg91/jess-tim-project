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



<div style="padding:10px 0px;" class="printthis"></div>


<table border=1><tr><td valign=top>



</td><td valign=top>
	
	




</td></tr></table>

	[!]============content ends===================[/!]
	
	</div>


[!]=====action begins====[/!]
	<div class="noprint">

<a href="[thispage]?[security]&backup_leave=yes">Download LEAVE.db</a><p>

[showif "[backup_leave]"="yes"]
Dowload leave.DB

<p>

<pre>[search db=[fldr]/client/[theclient]/db/leave.db&nerefdata=[blank]&refsort=1&reftype=number]
ref	emp_id	leave_type	leave_date	tran_no
[founditems][ref]	[emp_id]	[leave_type]	[leave_date]	[tran_no]
[/founditems][/search]</pre>

[/showif]
<a href="[thispage]?[security]&backup=yes">Back-up</a>






[showif "[backup]"="yes"]


[writefile [fldr]/temp/vol_large.txt][!]
[/!][listfields db=[fldr]/client/[theclient]/db/vol_large.db][!]
[/!][fieldname][hideif [index]=5]	[/hideif][!]
[/!][/listfields]
[search db=[fldr]/client/[theclient]/db/vol_large.db&neskudata=[blank]&skusort=1&skutype=number][founditems][listfields db=[fldr]/client/[theclient]/db/vol_large.db][!]
[/!][interpret][[fieldname]][/interpret][hideif [index]=5]	[/hideif][!]
[/!][/listfields]
[/founditems][/search][!]
[/!][/writefile]
<br>
<a href="[fldr]/temp/vol_large.txt" download>download volume</a>  


[writefile [fldr]/temp/jobs.txt][!]
[/!][listfields db=[fldr]/client/[theclient]/db/jobs.db][!]
[/!][fieldname][hideif [index]=38]	[/hideif][!]
[/!][/listfields]
[search db=[fldr]/client/[theclient]/db/jobs.db&neskudata=[blank]&skusort=1&skutype=number][founditems][listfields db=[fldr]/client/[theclient]/db/jobs.db][!]
[/!][interpret][[fieldname]][/interpret][hideif [index]=38]	[/hideif][!]
[/!][/listfields]
[/founditems][/search][!]
[/!][/writefile]
<br>
<a href="[fldr]/temp/jobs.txt" download>download jobs</a>  
<a href="[thispage]?[security]&prep_download=yes">Exit</a>

[writefile [fldr]/temp/profile.txt][!]
[/!][listfields db=[fldr]/client/[theclient]/db/profile.db][!]
[/!][fieldname][hideif [index]=38]	[/hideif][!]
[/!][/listfields]
[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]&ref_idsort=1&ref_idtype=number][founditems][listfields db=[fldr]/client/[theclient]/db/profile.db][!]
[/!][interpret][[fieldname]][/interpret][hideif [index]=15]	[/hideif][!]
[/!][/listfields]
[/founditems][/search][!]
[/!][/writefile]
<br><a href="[fldr]/temp//profile.txt" download="profile.db">download profile</a>  
<a href="[thispage]?[security]&prep_download=yes">Close</a>


[/showif]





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