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




<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
[founditems]
<h1>[title] 
<span class="printthis">
<span style="border:1px solid #000;padding:4px;border-radius:15px;float:right;">&nbsp;CONFIDENTIAL&nbsp;</span></h1>
</span>
[/founditems][/search]
<hr>
</div></center>
</div>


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

<br>Editor = [showif "[coa]"="edit"]Edit COA [/showif]

[!]============content starts=================[/!]

<h1>Sandbox</h1>
 <a href="[thispage]?[security]">Refresh</a>
<p>
[!]mass update
search enrolled what_yr & what_grade
replace found:
char
present[/!]

[showif "[what_sy]"="[raw][what_sy][/raw]"]
[text]what_sy=[theyear][/text]
[text]what_grade=105[/text]
[/showif]


<form method="post" action="[thispage]?[security]">

[search db=[fldr]/client/[theclient]/school_enroll.db&nesyeardata=accr]
<select name="what_sy" style="padding:2px;">
<option></option>
[loop start=[min field=syear]&end=[max field=syear]]
<option value="[index]"[showif [index]=[what_sy]] selected[/showif]>[index]-[math][index]+1[/math]</option>
[/loop]
</select>
[/search]

[search db=[fldr]/client/[theclient]/school_levels.db&neseqdata=[blank]&seqsort=1&seqtype=number]
<select name="what_grade" style="padding:2px;">
<option value="">All Grades</option>
[founditems]
<option value="[seq]"[showif [seq]=[what_grade]] selected[/showif]>[k12]</option>
[/founditems]
</select>
[/search]

<select name="custom_display" style="padding:2px;">
<option value="">Update</option>
<option value="birthday_tab">Birthday</option>
<option value="class_tab"[showif "[custom_display]"="class_tab"] selected[/showif]>Class Cards</option>
<option value="character_tab"[showif "[custom_display]"="character_tab"] selected[/showif]>Character Grade</option>
<option value="present_tab"[showif "[custom_display]"="present_tab"] selected[/showif]>Days Present</option>
<option value="enroll_tab"[showif "[custom_display]"="enroll_tab"] selected[/showif]>Enroll</option>
</select>

<button style="cursor:pointer;padding:2px;">Go</button>
</form>
&eqsyeardatarq=[what_sy]&eqleveldatarq=[what_grade]

[search db=[fldr]/client/[theclient]/school_enroll.db&eqschooldatarq=clf&eqsyeardatarq=[what_sy]&eqleveldatarq=[what_grade]]
[!][numfound] studs<br>[/!]

[table name=stud_list&fields=seq,class,idno,lrn,lastname,firstname,mdlname,extn,sex,bmn,bdy,byr]
[founditems][!]
[/!][index]	[class]	[idno]	[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]][founditems][!]
[/!][lrn]	[lastname]	[firstname]	[mdlname]	[extn]	[sex]	[bmn]	[bdy]	[byr][!]
[/!][/founditems][/search]
[/founditems]
[/table]

[/search]

		




[search table=stud_list&neseqdata=[blank]&desexsort=1&lastnamesort=2&firstnamesort=3]


[numfound]
<form method="post" action="[thispage]?[security]&what_sy=[what_sy]&what_grade=[what_grade]&bulk_update=yes">
<table border=1>
[founditems]
<tr><td>[index]</td><td>[idno]</td><td>[lrn]</td><td>
[lastname], [firstname] [mdlname] [extn] [!]===		[sex]	[bmn]	[bdy]	[byr]====[/!]
</td>

	[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][founditems]
	<td>[present]</td><td>
	<input type="text" name="this_[class]" value="[present]" size="2" style="text-align:center;width:40px;" step="0.5" min="1" [!]
		[/!]max="[search db=[fldr]/client/[theclient]/calendar.db&eqsyearsdata=[what_sy]][!]
		[/!][founditems][sdays][/founditems][/search]" class="no_spin"></td>
	[/founditems][/search]

</tr>


[/founditems]
</table>
<button>Bulk Update</button>
</form>
[/search]




[showif "[bulk_update]"="yes"]
<hr>


[search db=[fldr]/client/[theclient]/school_enroll.db&neclassdatarq=[blank]&eqsyeardatarq=[what_sy]&eqleveldatarq=[what_grade]]
[replacefounditems]present=[interpret][this_[class]][/interpret][/replacefounditems]
[/search]
[redirect url=[url][thispage]?[security]&what_sy=[what_sy]&what_grade=[what_grade][/url]]
<a href="[thispage]?[security]&what_sy=[what_sy]&what_grade=[what_grade]">Loading</a>
<hr>
[/showif]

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