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


<table><tr><td valign=top>

<a href="[thispage]?[security]&action=newicon">Create New Icon</a>

	[search db=[fldr]/client/[theclient]/db/label.db&nerefdata=[blank]&refsort=1&reftype=number]
	<table border=0 cellpadding=2 cellspacing=0>
	[founditems]
	<tr><td>[ref]</td><td class="fa" align=center>[fa_icon]</td><td>
	<a href="[thispage]?[security]&option=editicon&ref=[ref]" class="printable">[label]</a>
	</td></tr>
	[/founditems]
	</table>
	[/search]

</td><td valign=top>

[showif "[option]"="editicon"]
	<form method="post" action="[thispage]?[security]&save_label=yes&ref=[ref]">
	[search db=[fldr]/client/[theclient]/db/label.db&eqrefdata=[ref]]
	<table border=0 cellpadding=2 cellspacing=0>
	[founditems]
	<tr><td>Icon Code</td><td width=70><input type=text name="fa_icon" size=20 value="&amp;[getchars start=2&end=8][fa_icon][/getchars]"></td>
	<td align=left><span class="fa">[fa_icon]</span></td></tr>
	<tr><td>Label</td><td colspan=2><input name="label" size=50 value="[label]"></td></tr>
	[/founditems]
	</table>
	[/search]
	<button>Save</button>
	</form>
[/showif]

[showif "[save_label]"="yes"]
[replace db=[fldr]/client/[theclient]/db/label.db&eqrefdata=[ref]]fa_icon=[url][fa_icon][/url]&label=[label][/replace]
[redirect url=[url][thispage]?[security][/url]]
[/showif]


[showif "[action]"="newicon"]
New Icon 


<form method="post" action="[thispage]?[security]&add_label=yes&ref=[ref]">
<table>
<tr><td>Icon Code</td><td><input name="fa_icon"></td></tr>
<tr><td>Label</td><td><input name="label"></td></tr>
<tr><td>&nbsp;</td><td><input type="submit" value="Save"> <a href="[thispage]"><button>Cancel</button></a></td></tr>

</form> 



[/showif]

[showif "[add_label]"="yes"]

[append db=[fldr]/client/[theclient]/db/label.db][!]
[/!]ref=[math][search db=[fldr]/client/[theclient]/db/label.db&nerefdata=[blank]][max field=ref][/search]+1[/math][!]
[/!]&fa_icon=[url][fa_icon][/url]&label=[label][!]
[/!][/append]
[redirect url=[url][thispage]?[security][/url]]
[/showif]


</td></tr></table>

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