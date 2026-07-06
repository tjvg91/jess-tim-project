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

[include [fldr]/inc/005_timeout.txt]
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>






[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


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

<table><tr><td valign=top>

[include [fldr]/inc/school/table_all_studs.txt]
<span style="font-size:18px;">DepEd (LIS) Online System</span> &nbsp; 
[search table=all_studs&eqlatest_sydatarq=[theyear]&latest_grsort=1&latest_grtype=number[!]
[/!]&desexsort=2&lastnamesort=3firstnamesort=4]
([numfound] students)
<br>
<div style=" height: 400px;overflow-y: auto;">
	<table border=1 cellpadding=7 cellspacing=0 style="border-collapse:collapse;" class="js-sort-table">
	<tr><td class="js-sort-none">ID No.</th><td class="js-sort-none">LRN</th><th class="js-sort-string">Name</th><td>Sex</th>
	<th class="js-sort-none">School Year</th><th>Grade</th><th class="js-sort-none">History</th></tr>
	[founditems]
	<tr><td>
	<a href="main.tpl?[security]&theyear=[theyear]&school_action=search&q=[idno]" class="printable">[idno]</a>
	</td><td>[lrn]
	</td><td>[lastname], [firstname]</td><td>
	[sex]</td><td>[latest_sy]-[math][latest_sy]+1[/math]</td><td>
	[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latest_gr]]
	[founditems]
	[k12]
	[/founditems]
	[/search]
	</td><td>[new]
	
	</td></tr>
	[/founditems]
	</table>
</div>
[/search]


</td><td valign=top>

<a href="https://lis.deped.gov.ph" target=_blank>https://lis.deped.gov.ph</a><br>
<iframe src="https://lis.deped.gov.ph" title="LIS Enrollment" width="700" height="400"></iframe> 
</td></tr></table>

<hr>
  <link rel="stylesheet" href="[fldr]/lib/bar_linear/liner-bar.css">
  <div style="width: 100%; margin: auto;">
    <div id="liner-bar">
    </div>
  </div>
  <script src="[fldr]/lib/bar_linear/liner-bar.js"></script>
  <script>
    const lb = new LinerBar("#liner-bar", {
	title: "Enrollement",
	//dark:  true,
	items: [
	    { name: "One",   value: 20, color: "#6a329f" },
	    { name: "Two",   value: 80, color: "#6a649f" },
	    { name: "Three", value: 10, color: "#6a969f" },
	    { name: "Four",  value: 40, color: "#6ac89f" },
	    { name: "Five",  value: 40, color: "#6afb9f" }
	]
    });
    lb.render();
  </script>
<hr>




[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]










[showif "[thesite]"="demo"]
<h2>This is a Second Build. A Multi Client Version.</h2>
<ul>
<li> A Voucher system built for churches.</li>
<li> Progressive Web Application</li>
</ul>
[/showif]

[!]
[include [fldr]/inc/_library.txt]
[/!]




</div></center>
</div>





<div class="printthis">

<span class="fa">&#xf071;</span>&nbsp; Printed by: 
[search db=[fldr]/data/uid.db&equiddata=[uid]][founditems]
[capitalize][first_name] [middle_name] [last_name][/capitalize]
[/founditems][/search] 
on [date] @ [time format=%I:%M:%S %p] | 
[search db=[fldr]/tala/[session].dna&neuiddata=[blank]]
[founditems]using [the_os] ([screen]) with IP address: [the_ip]
[/founditems]
[/search]

</div>






<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>