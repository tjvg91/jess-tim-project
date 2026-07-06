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


	[search db=[fldr]/client/[theclient]/db/tester.db&neiddata=[blank]&idsort=1]
	<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;">
	[founditems]
	<tr><td>[id]</td><td>
	
	
		[search db=[fldr]/client/[theclient]/db/settings.db&eqcatdata=tester]
		[founditems]
		
		[showif "[tester]"!"[entry]"]
		<a href="[thispage]?[security]&save_default_tester=yes&this_tester=[tester]" class="printable">[tester]</a>
		[/showif]
		[showif "[tester]"="[entry]"][tester] &nbsp; <span class="top right bottom left" style="border-radius: 15px;padding:2px 6px;">Default</span>[/showif]
		[/founditems]
		[/search]
	
	
	</td><td>[fullname]</td>
	<td>
	

	
	</td></tr>
	[/founditems]
	[/search]
	
	<tr><td colspan=4>
	<form method="post" action="[thispage]?[security]&append_new_tester=yes">
	<input name="the_tester" value="" placeholder="Alias eg: Winston">
	<input name="the_fullname" value="" placeholder="Complete Name">
	<button>Add</button>
	</form> 
	</td></tr>
	</table>





[showif "[save_default_tester]"="yes"]
[replace db=[fldr]/client/[theclient]/db/settings.db&eqcatdata=tester]entry=[this_tester][/replace]
[redirect url=[url][thispage]?[security][/url]]
[/showif]

[showif "[append_new_tester]"="yes"]
[append db=[fldr]/client/[theclient]/db/tester.db][!]
[/!]id=[search db=[fldr]/client/[theclient]/db/tester.db&neiddata=[blank]][math][max field=id]+1[/math][/search]&tester=[the_tester]&fullname=[the_fullname][!]
[/!][/append]
[redirect url=[url][thispage]?[security][/url]]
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