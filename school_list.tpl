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

<script type="text/javascript" src="[fldr]/lib/sort-table.js"></script>

<body>
[include [fldr]/inc/005_timeout.txt]
<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>


[!]==== 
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
=======[/!]

[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]

<div style="padding:7px;">[!]========SPACER===========[/!]</div>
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



[table name=folder&fields=folder][listfiles path=[fldr]/client/[theclient]/files/photo_stud/]
[hideif [isfolder]=f][filename][/hideif]
[/listfiles][/table]





[!]============content starts=================[/!]

<div class="noprint" style="overflow-x:auto;">
[include [fldr]/inc/school/search.txt]
</div>







[include [fldr]/inc/school/table_all_studs.txt]
[include [fldr]/inc/school/table_school_cards.txt]
[showif "[listing]"="[raw][listing][/raw]"]
[text]listing=current[/text]
[/showif]

[table name=nso&fields=nsoname][listfiles path=[fldr]/client/[theclient]/files/nso/]
[filename]
[/listfiles][/table]

<div style="">

<table cellpadding=0 cellspacing=0 border=0 width="100%"><tr><td width=30>

	<div class="optiondown" style="cursor:pointer;padding:5px 2px;">
	
	<i class="fa" style="font-size:24px;">&#xf0c9;</i>
	<div class="optiondown-content" style="text-align:left;left:0;min-width:200px;margin-top:5px;border:1px solid #ccc;z-index:200;">
	<a href="[thispage]?[security]&listing=current" class="printable"><i class="fa">&#xf0ce;</i> &nbsp; Current Listing</a> 
	<a href="[thispage]?[security]&listing=current&tab=new" class="printable"><i class="fa">&#xf234;</i> &nbsp; New Students</a>
	<a href="[thispage]?[security]&listing=stud_id" class="printable"><i class="fa">&#xf2c3;</i> &nbsp; School ID System</a>
	
	
	<a href="[thispage]?[security]&listing=req_letter" class="printable"><i class="fa">&#xf003;</i> &nbsp; Request Letters</a>
	<hr>
	 <a href="[thispage]?[security]&listing=all" class="printable"><i class="fa">&#xf0c0;</i> &nbsp; All Listing</a> 
	</div></div>
</td><td>

	<table cellpadding=0 cellspacing=0 border=0><tr>
	<td style="font-size:24px;">

	<span class="nav_tab">
	[if "[listing]"="current"][then]
	[theyear] Student Listing:
	[/then][else]
	Student[showif "[listing]"="stud_id"] ID [/showif]Listing:
	[/else][/if] &nbsp; 
	</span>
	</td>
	<form method="post" action="[thispage]?[security]&listing=all">
	<td>
	
	[!]=================all listing parameter starts===[/!]
	
	[search db=[fldr]/client/[theclient]/school_enroll.db&nesyeardata=accr]
	<select name="what_sy" style="padding:2px;">
	<option></option>
	[loop start=[min field=syear]&end=[max field=syear]]
	<option value="[index]"[!]
	[/!][if "[what_sy]"="[raw][what_sy][/raw]"][then][!]
	[/!][showif [index]=[theyear]] selected[/showif][!]
	[/!][/then][else][showif [index]=[what_sy]] selected[/showif][!]
	[/!][/else][/if]>[index]-[math][index]+1[/math]</option>
	[/loop]
	</select>
	[/search]
	
	[search db=[fldr]/client/[theclient]/school_levels.db&neseqdata=[blank]&seqsort=1&seqtype=number]
	<select name="what_grade" style="padding:2px;">
	<option value="">All Grades</option>
	[founditems]
	<option value="[seq]"[!]
	[/!][if "[what_grade]"="[raw][what_grade][/raw]"][then][!]
	[/!][showif [seq]=[subtab]] selected[/showif][/then][else][!]
	[/!][showif [seq]=[what_grade]] selected[/showif][/else][/if]>[k12]</option>
	[/founditems]
	</select>
	[/search]
	
	<select name="custom_display" style="padding:2px;">
	<option value="">Custom</option>
	<option value="birthday_tab">Birthday</option>
	<option value="class_tab"[showif "[custom_display]"="class_tab"] selected[/showif]>Class Cards</option>
	<option value="character_tab"[showif "[custom_display]"="character_tab"] selected[/showif]>Character Grade</option>
	<option value="present_tab"[showif "[custom_display]"="present_tab"] selected[/showif]>Days Present</option>
	<option value="enroll_tab"[showif "[custom_display]"="enroll_tab"] selected[/showif]>Enroll</option>
	<option value="grade_tab"[showif "[custom_display]"="grade_tab"] selected[/showif]>Grade</option>
	<option value="photo_tab"[showif "[custom_display]"="photo_tab"] selected[/showif]>Latest Photo</option>
	
	<option value="parent_tab"[showif "[custom_display]"="parent_tab"] selected[/showif]>Parent Data</option>
	<option value="nso_tab"[showif "[custom_display]"="nso_tab"] selected[/showif]>Birth Cert</option>
	</select>
	
	<button style="cursor:pointer;">Go</button>
	
	[!]=================all listing parameter ends===[/!]
	</td></form></tr></table>
</td><td>
[showif "[listing]"="all"]
<button onclick="exportTableToExcel('tblData')" class="noprint remarks"><span class="for_laptop for_desktop">Export </span><span>XLS</span></button>
[/showif]
</td>

<td align=right>
		
		<table border=0 cellpadding=2 cellspacing=0 class="top right bottom left"><tr><td>
		<a href="https://lis.deped.gov.ph/[!]
		[/!][hideif "[listing]"="all"]enrolment/masterlist/104375[!]
		[/!][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[subtab]][founditems][term_id][!]
		[/!][/founditems][/search]?sy=[theyear][/hideif][!]
		[/!]" target="_blank" style="text-decoration:none;" title="View [!]
		[/!][hideif "[listing]"="all"][!]
		[/!][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[subtab]][founditems][grade][!]
		[/!][/founditems][/search] Masterlist [/hideif]LIS">[!]
		[/!]<table border=0 cellpadding=0 cellspacing=0 style="font-size:16px;font-family:arial;color:#fff;font-weight:bold;" class="top right bottom left">[!]
		[/!]<tr><td align=center valign=center style="padding:2px 7px;background:#919191;">L</td>[!]
		[/!]<td align=center valign=center style="padding:2px 7px;background:#818183;">I</td>[!]
		[/!]<td align=center valign=center style="padding:2px 7px;background:#727272;">S</td>[!]
		[/!]</tr></table></a></td></tr></table>
</td></tr>
</table>
</div>


<div style="overflow-x:auto;">

	[showif "[listing]"="current"]
	[include [fldr]/inc/school/list_current.txt]
	[/showif]

	[showif "[listing]"="all"]
	[include [fldr]/inc/school/list_all.txt]
	[/showif]
	
	[showif "[listing]"="stud_id"]
	[include [fldr]/inc/school/list_id.txt]
	[/showif]
		
	[showif "[listing]"="req_letter"]
	
	<center>
	<div style="text-align:left;display: inline-block;">
	<h1><i class="fa">&#xf1d8;</i> [theyear] Request Letters to other schools</h1>
	
	
	
	[search db=[fldr]/client/[theclient]/form137_req.db&nereqdata=[blank]&dereq_datesort=1&req_datetype=date]
	<table id="myTable" cellpadding=10 cellspacing=0 border=1 style="border-collapse:collapse;">
	
	<tr><th>&nbsp;</th><th style="padding:0px 0px 0px 7px;background:#eee;">
	<input type="text" id="myInput" onkeyup="myFunction()" placeholder="Filter by name.." title="Type in a name" style="border:none;width:95%;background:#eee;">
	</th><th>&nbsp;</th></tr>
	[founditems]
	<tr><td>[req_date]</td><td>
		[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]][founditems]
		<a href="student.tpl?[security]&theyear=[theyear]&idno=[idno]&school_action=req_ltr" class="printable">[lastname], [firstname] [mdlname]</a>
		[/founditems][/search], 
						[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[!]
				[/!][search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodata=[idno]&delevelsort=1&leveltype=number&max=1][!]
				[/!][founditems][level][/founditems][/search]]
				[founditems][grade][/founditems][/search]
	</td><td>
	[search db=[fldr]/client/[theclient]/school_names.db&eqschool_iddata=[school_id]][founditems]
	[school_name]
	[/founditems][/search]
	</td></tr>
	[/founditems]
	</table>
	[/search]

<script>
function myFunction() {
  var input, filter, table, tr, td, i, txtValue;
  input = document.getElementById("myInput");
  filter = input.value.toUpperCase();
  table = document.getElementById("myTable");
  tr = table.getElementsByTagName("tr");
  for (i = 0; i < tr.length; i++) {
    td = tr[i].getElementsByTagName("td")[1];
    if (td) {
      txtValue = td.textContent || td.innerText;
      if (txtValue.toUpperCase().indexOf(filter) > -1) {
        tr[i].style.display = "";
      } else {
        tr[i].style.display = "none";
      }
    }       
  }
}
</script>
	</div>
	</center>
	[/showif]












[!]===&lastnamesort=1&firstnamesort=2&desexsort=3===[/!]










<div style="padding-bottom:100px;"></div>

[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]














</div></center>
</div>











<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>