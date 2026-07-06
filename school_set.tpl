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

<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>






[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>

<br>Editor = [showif "[coa]"="edit"]Edit COA [/showif]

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
<div style="">



[!]============content starts=================[/!]

<div class="noprint" style="overflow-x:auto;">
[include [fldr]/inc/school/search.txt]
</div>


<style>
.tab_holder {background: linear-gradient(to bottom, #444 0%, black 100%);}
</style>

<div class="noprint" style="overflow-x:auto;">
[showif "[display_set]"="[raw][display_set][/raw]"][text]display_set=homeroom[/text][/showif]
<table cellpadding="0" cellspacing=0 border=0 width=100%><tr>
<td class="bottom" style="padding:7px;font-size:24px;"><i class="fa nav_desktop">&#xf013;</i>
School Settings</td>

<td class="bottom">&nbsp;</td>


[text]profile_tab=padding:7px;width:70px;text-align:center;font-weight:bold;[/text]

<td class="left top right[hideif "[display_set]"="school_profile"] bottom tab_holder[/hideif]" style="[profile_tab]" title="School Profile">[!]
[/!]<a href="[thispage]?[security]&display_set=school_profile" style="text-decoration:none;" class="printable">School<br>Profile</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[display_set]"="school_staff"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Staff">[!]
[/!]<a href="[thispage]?[security]&display_set=school_staff" style="text-decoration:none;" class="printable">Staff<br>Contractor</a>
</td>


<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[display_set]"="class_sched"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Class Schedule">[!]
[/!]<a href="[thispage]?[security]&display_set=class_sched" style="text-decoration:none;" class="printable">Class<br>Schedule</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[display_set]"="dbase"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Record Maintenance">[!]
[/!]<a href="[thispage]?[security]&display_set=dbase" style="text-decoration:none;" class="printable">Database</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[display_set]"="score"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Grade Calculator">[!]
[/!]<a href="[thispage]?[security]&display_set=score" style="text-decoration:none;" class="printable">Grade<br>Calculator</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[display_set]"="school_grades"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Grades Spreadsheet">[!]
[/!]<a href="[thispage]?[security]&display_set=school_grades" style="text-decoration:none;" class="printable">Grades<br>Sheet</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[display_set]"="homeroom"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Homeroom">[!]
[/!]<a href="[thispage]?[security]&display_set=homeroom" style="text-decoration:none;" class="printable">Homeroom</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="left top right[hideif "[display_set]"="school_days"] bottom tab_holder[/hideif]" style="[profile_tab]" title="School Days">[!]
[/!]<a href="[thispage]?[security]&display_set=school_days" style="text-decoration:none;" class="printable">School<br>Days</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="left top right[hideif "[display_set]"="school_tuition"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Tuition">

[if "[clf_bill_view]"="y"][then]
<a href="[thispage]?[security]&display_set=school_tuition" style="text-decoration:none;" class="printable">Tuition</a>
[/then][else]
<strike class="disallow">Tuition</strike>[/else][/if]
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="left top right[hideif "[display_set]"="school_subject"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Subjects">
<a href="[thispage]?[security]&display_set=school_subject" style="text-decoration:none;" class="printable">Subjects</a>
</td>


<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="left top right[hideif "[display_set]"="school_awards"] bottom tab_holder[/hideif]" style="[profile_tab]" title="Awards">
<a href="[thispage]?[security]&display_set=school_awards" style="text-decoration:none;" class="printable">Awards<br>Phrases</a>
</td>

<td class="bottom" width=5><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="bottom" style="padding:7px;"> &nbsp;</td>
</tr></table>
<div style="padding:4px;"></div>
</div>





[!]===============start of tabs============[/!]<div style="overflow-x:auto;">
<style>
input::-webkit-outer-spin-button,
input::-webkit-inner-spin-button {
    -webkit-appearance: none;
    margin: 0;
}
input[type=number]{
    -moz-appearance: textfield;
}
</style>

[showif "[display_set]"="school_profile"]
[include [fldr]/inc/school/school_profile.txt]
[/showif]




[showif "[display_set]"="school_staff"]
[include [fldr]/inc/school/school_staff.txt]
[/showif]



[showif "[display_set]"="class_sched"]

[include [fldr]/inc/school/class_sched.txt]

[/showif]

[showif "[display_set]"="class_sched_new"]

[include [fldr]/inc/school/class_sched_new.txt]

[/showif]


[showif "[display_set]"="dbase"]

<table border=1><tr><td valign=top>
<li> <a href="[thispage]?[security]&display_set=[display_set]&reveal_unusedclass=yes" class="printable">Unused Class #</a>
<li> <a href="[thispage]?[security]&display_set=[display_set]&reveal_duplicateclass=yes" class="printable">Multiple Class #</a>
<li> Unused ID#
</td><td valign=top>

[showif "[reveal_duplicateclass]"="yes"]

[table name=duplicateclass_id&fields=class,pila][search db=[fldr]/client/[theclient]/school_enroll.db&neclassdata=[blank]&classsort=1&classtype=number][founditems]
[class]	[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][numfound][/search][/founditems]
[/search][/table]

[search table=duplicateclass_id&nepiladata=1&classsumm=t]
[numfound] duplicates<br>
<table border=1>
[founditems]

<tr><td valign=top>[index]</td><td valign=top>[class]</td><td valign=top>[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][numfound] copies
</td><td>
[founditems]
<a href="student.tpl?[security]&theyear=[theyear]&idno=[idno]&school_action=form137" target=_blank class="printable">[idno] ([syear]
[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]][founditems][grade][/founditems][/search])</a>[!]
[/!][hideif [index]=[numfound]]<br>[/hideif]
[/founditems]
[/search]</td></tr>
[/founditems]
</table>
[/search]

[/showif]


[showif "[reveal_unusedclass]"="yes"]
[search db=[fldr]/client/[theclient]/school_enroll.db&neclassdata=[blank]][numfound], next=
[math][max field=class]+1[/math]
[/search] class ID's
<p>

[table name=unsusedclass_id&fields=class][loop [search db=[fldr]/client/[theclient]/school_enroll.db&neclassdata=[blank]]start=[min field=class]&end=[max field=class][/search]]
[showif [search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[index]][numfound][/search]=0][index][/showif][/loop][/table]

[search table=unsusedclass_id&neclassdata=[blank]&classsort=1&classtype=number]
[founditems]
[index]. [class]<br>
[/founditems]
[/search]

[/showif]

</td></tr></table>





[/showif]

[showif "[display_set]"="school_awards"]



<form method="post" action="[thispage]?[security]&display_set=[display_set]&save_award_title=yes">
				Append Award: 
<input type="text" name="award_label" value="" size="50" list="awards_list" placeholder="Award Title" autocomplete="off">
[search db=[fldr]/client/[theclient]/award_title.db&neaward_codedata=[blank]&award_labelsort=1]
<datalist id="awards_list">[founditems]
<option>[award_label]</option>[/founditems]</datalist>
[/search]
<button>Add & Save</button></form>

[showif "[save_award_title]"="yes"]
[append db=[fldr]/client/50008/award_title.db][!]
[/!]award_code=[search db=[fldr]/client/[theclient]/award_title.db&neaward_codedata=[blank]][math][max field=award_code]+1[/math][/search][!]
[/!]&award_label=[url][award_label][/url][!]
[/!][/append] 

[redirect url=[url][thispage]?[security]&display_set=[display_set][/url]]

[/showif]
				


[search db=[fldr]/client/50008/award_title.db&neaward_codedata=[blank]&award_codesort=1&award_codetype=number]
<table border=1><tr><th>Code</th><th>Award Title</th><th><strike>Action</strike></th></tr>
[founditems]
<tr><td>[award_code]</td><td>


[if "[interpret][edit_[award_code]][/interpret]"="yes][then]
<form method="post" action="[thispage]?[security]&display_set=[display_set][!]
[/!]&award_code=[award_code]&update_award_label=yes">

<input type="text" name="award_label" value="[award_label]">
<button>Save</button>
				</form>

				[/then][else][award_label][/else][/if]



</td><td align=center>

[if "[interpret][edit_[award_code]][/interpret]"="yes][then]
<a href="[thispage]?[security]&display_set=[display_set]">Cancel</a>[/then][else]
<a href="[thispage]?[security]&display_set=[display_set]&edit_[award_code]=yes">Edit</a>
[/else][/if]
</td></tr>
[/founditems]
</table>
[/search]

[showif "[update_award_label]"="yes"]
[replace db=[fldr]/client/50008/award_title.db&eqaward_codedata=[award_code]]award_label=[url][award_label][/url][/replace]
[redirect url=[url][thispage]?[security]&display_set=[display_set][/url]]
[/showif]
			
[/showif]


[showif "[display_set]"="score"]
	
	<table><tr><td valign=top>
		<h1>Transmutation Table</h1>
		[search db=[fldr]/client/[theclient]/transmute.db&negradodata=[blank]&degradosort=1&gradotype=number]
		<table border=1 cellpadding=7 cellspacing=0 style="border-collapse:collapse;">
		[founditems]
		<tr><td>[grado]%<//td>
		<td>[10]</td>
		<td>[15]</td>
		<td>[20]</td>
		<td>[25]</td>
		<td>[30]</td>
		<td>[35]</td>
		<td>[40]</td>
		<td>[45]</td>
		<td>[50]</td>
		<td>[60]</td>
		<td>[70]</td>
		<td>[80]</td>
		<td>[90]</td>
		<td>[100]</td>
		</tr>
		[/founditems]
		</table>
		[/search]
	</td><td valign=top>
	<h1>Grade Calculator</h1>
		<table><tr><td>
			<table cellpadding=7 cellspacing=0 border=0>
			<form method="post" action="[thispage]?[security]&display_set=[display_set]">
			<tr><td>Earned Score</td><td>
			<input type="number" name="earned_score" value="[hideif [earned_score]=[raw][earned_score][/raw]][earned_score][/hideif]" required [!]
			[/!]style="width:40px;height:30px;text-align:center;font-size:18px;[showif [earned_score]>[total_score]]background:red;color:#fff;[/showif]" min="1" max="100"></td></tr>
			<tr><td>Total Score</td><td>
			<input type="number" name="total_score" value="[hideif [total_score]=[raw][total_score][/raw]][total_score][/hideif]" required style="width:40px;height:30px;text-align:center;font-size:18px;" min="1" max="100"></td></tr>
			<tr><td colspan=2>
			<button style="width:100%;cursor:pointer;">Calculate</button></td></tr>
			</form>
			<tr><td colspan=2>
			<a href="[thispage]?[security]&display_set=[display_set]"><button style="width:100%;cursor:pointer;">Reset</button></a>
			 
			 </td></tr>
			</table>


		</td><td valign=top>
	
		<div style="padding:25px;">
		[if [earned_score]>[total_score]][then]
		<span style="font-size:24px;">Error:<br>Earned score is higher than total score</span>[/then][else]
		[!]====[hideif [earned_score]=[raw][earned_score][/raw]][earned_score][/hideif] 
		/ [hideif [total_score]=[raw][total_score][/raw]][total_score][/hideif]===[/!]
		[search db=[fldr]/client/[theclient]/transmute.db&ge[total_score]data=[earned_score]&[total_score]sort=1&[total_score]type=number&max=1]
		<span style="font-size:48px;">[founditems]= [grado] %	[/founditems]</span>
		[/search]
		[/else][/if]
		</div>
		</td></tr></table>
	</td></tr></table>


[/showif]


[showif "[display_set]"="school_grades"]


[showif "[activateunusedclass]"="yes"]
[table name=unsusedclass_id&fields=class][loop [search db=[fldr]/client/[theclient]/school_enroll.db&neclassdata=[blank]]start=[min field=class]&end=[max field=class][/search]]
[showif [search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[index]][numfound][/search]=0][index][/showif][/loop][/table]
<br>
[search table=unsusedclass_id&neclassdata=[blank]&classsort=1&classtype=number][!]
[/!][founditems][class]<br>[/founditems][/search]

[/showif]


[include [fldr]/inc/school/table_school_profile.txt]

<table cellpadding=7 cellspacing=0 border=0><tr><td valign=top>



    
[table name=totit&fields=yearly][listfiles path=[fldr]/client/[theclient]/grades/]
[getchars start=1&end=4&][filename][/getchars] 
[/listfiles][/table]


<fieldset>
<legend>teacher Totit's yearly spreadsheet as source for grades:<br></legend>
[search table=totit&neyearlydata=[blank]&yearlysort=1&yearlytytpe=number]


[showif "[raw][totit_spreadsheet][/raw]"="[totit_spreadsheet]"]
[text]totit_spreadsheet=[max field=yearly][/text]
[/showif]


[founditems]
<a href="[thispage]?[security]&display_set=school_grades&totit_spreadsheet=[yearly]">
<button style="[if [totit_spreadsheet]=[yearly]][then]border:4px solid #fd6564;[/then][else]cursor:pointer;[/else][/if]">[yearly]</button></a>
[/founditems]
[/search]
</fieldset>
<p>
sample screen shot:<br>
<img src=[fldr]/client/[theclient]/files/totit_grades.png>	
</td><td valign=top>

		
		[search db=[fldr]/client/[theclient]/grades/[totit_spreadsheet].db&neseqdata=[blank]&seqsort=1&seqtype=number]
		[text]thelimit=[numfound][/text]
		[thelimit] lines 
		
		<button onclick="exportTableToExcel('tblData')" class="noprint">Export To Excel File</button>
		<script type="text/javascript" src="[fldr]/lib/sort-table.js"></script>
		<p>
		[showif "[role]"="custom"] disabled[/showif]
		<table border=1  id="tblData">
		<tr><th>Seq</th><th>Parsed ID</th><th>Action</th><th>Matched ID</th><th>Student Name / Labels</th><th>Grade</th><th>Enroll Status</th></tr>
		<form method="post" action="[thispage]?[security]&display_set=school_grades&multi_save=yes">
		<input type="hidden" name="totit_spreadsheet" value="[totit_spreadsheet]">
		[founditems]
		
		<tr[showif [index]=[interpret][activeline[index]][/interpret]] bgcolor=red[/showif]><td>[seq]</td><td>
		<a href="student.tpl?[security]&idno=[idno]&school_action=getprofile" class="printable">[idno]</a> 
		</td><td>
		

			<input type="checkbox" name="option[index]" value="[seq]"[showif "[role]"="custom"] disabled class="disallow"[/showif]>
			<input name="this[index]idno" type="text" value="[search table=school_profile&waquerydata=[names]][!]
			[/!][showif [numfound]=1][founditems][idno][/founditems][/showif][/search]" size="5"[showif "[role]"="custom"] disabled class="disallow"[/showif]>

		
		</td><td>
		[search table=school_profile&waquerydata=[names]][founditems]
		
		<a href="student.tpl?[security]&idno=[idno]&school_action=getprofile" class="printable">[idno]</a> 
		[/founditems][/search]
		
		</td><td>
		[names]</td><td>[uppercase][grade][/uppercase]</td><td>
		
		

		
		[hideif [search db=[fldr]/client/[theclient]/grades/[totit_spreadsheet].db&eqidnodata=[idno]][!]
		[/!][if [idno]=11111][then]0[/then][else][numfound][/else][/if][/search]=0]
			[search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqleveldatarq=[!]
			[/!][search db=[fldr]/client/[theclient]/school_levels.db&eqgradedata=[grade]][founditems][seq][/founditems][/search][!]
			[/!]&eqsyeardatarq=[totit_spreadsheet]][!]
			[/!]
			
			[founditems][class]
				[!]===option to delete due to case: kaur enrolled without year level====[/!]
				[!]===from school_levels.db&eqgradedata=[grade] to school_levels.db&eqk12data=[grade]====[/!]
				[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
					[showif [countchars][founditems][level][/founditems][/countchars]=0]
					<a href="[thispage]?[security]&display_set=[display_set]&totit_spreadsheet=[totit_spreadsheet]&deletenolevelclass=yes&thisclass=[class]">[!]
					[/!]Del</a>
					[/showif]
				[/search]
			[/founditems]
	
			[showif [numfound]=0]
			<a href="[thispage]?[security]&display_set=[display_set]&totit_spreadsheet=[totit_spreadsheet][!]
			[/!]&idno=[idno]&level=[!]
			[/!][search db=[fldr]/client/[theclient]/school_levels.db&eqk12data=[grade]][founditems][seq][/founditems][/search][!]
			[/!]&school_subaction=registerthis_[index]&enroll_year=[totit_spreadsheet]&activateunusedclass=yes">enroll</a>[/showif][/search][!]
		[/!][/hideif]

			<a href="#ref[index]" name="ref[index]" id="ref[index]"></a> 
		








 [!]
 <a href="[thispage]?[security]&display_set=[display_set]&totit_spreadsheet=[totit_spreadsheet][showif [index]>4]#ref[math][index]-14[/math][/showif]">go</a>
 <a href="[thispage]?[security]&display_set=[display_set]&totit_spreadsheet=[totit_spreadsheet]&activeline[index]=[index]">get</a>
 
 [/!]
 
 
 
[showif "[school_subaction]"="registerthis_[index]"]


[append db=[fldr]/client/[theclient]/school_enroll.db]class=[!]
[/!][if [search table=unsusedclass_id&neclassdata=[blank]][numfound][/search]=0][then][!]
[/!][search db=[fldr]/client/[theclient]/school_enroll.db&neclassdata=[blank]][math][max field=class]+1[/math][/search][!]
[/!][/then][else][!]
[/!][search table=unsusedclass_id&neclassdata=[blank]&classsort=1&classtype=number&max=1][!]
[/!][founditems][class][/founditems][/search][!]
[/!][/else][/if][!]
[/!]&idno=[idno]&syear=[enroll_year]&level=[level]&school=clf[/append]

[redirect url=[url][thispage]?[security]&display_set=[display_set]&totit_spreadsheet=[totit_spreadsheet][!]
[/!]&activeline[index]=[index][showif [index]>14]#ref[math][index]-14[/math][/showif][/url]]

[/showif]

		</td></tr>
		
		[/founditems]
		
		
		</table>
		
		<button[showif "[role]"="custom"] disabled class="disallow"[/showif]>Save</button>
		</form>
		[/search]
		
		
		[showif "[multi_save]"="yes"]
		[loop start=1&end=[thelimit]&advance=1] 
		[hideif [interpret][option[index]][/interpret]=[option[index]]]

		[replace db=[fldr]/client/[theclient]/grades/[totit_spreadsheet].db&eqseqdata=[interpret][option[index]][/interpret]][!]
		[/!]idno=[interpret][this[index]idno][/interpret][/replace]
		
		<br>
		
		
		[/hideif]
		[/loop]
		<hr>
		saving...
		
		[redirect url=[url][thispage]?[security]&display_set=school_grades&totit_spreadsheet=[totit_spreadsheet][/url]]
		
		[/showif]

</td></tr></table>
[/showif]




[showif "[deletenolevelclass]"="yes"]


[delete db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[thisclass]]
[redirect url=[url][thispage]?[security]&display_set=school_grades&totit_spreadsheet=[totit_spreadsheet][/url]]
[/showif]












[showif "[display_set]"="school_subject"]


[showif "[editthisgradesubject]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Edit Subject Titles:
				[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[thisseq]]
				[founditems][k12][/founditems]
				[/search]</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&display_set=school_subject" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				
				[search db=[fldr]/client/[theclient]/subjects.db&nelinedata=[blank]&linesort=1&linetype=number]
				<table border=1 style="border-collapse:collapse;" cellpadding=2 cellspacing=0>
				[founditems]
				
				<tr><td>[line]</td><td width=250>
				
			
				[if [openthisline]=[line]][then]
				<form method="post" action="[thispage]?[security]&display_set=school_subject&editthisgradesubject=yes&thisseq=[thisseq][!]
				[/!]&whatline=[line]&savethissubjectline=yes">
				<input type="text" value="[interpret][!]
				[/!][[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[thisseq]][founditems][grade][/founditems][/search]][!]
				[/!][/interpret]" name="thissubjectline">
				<button>Save</button>
				</form>
				[/then][else]
				
				[interpret][!]
				[/!][[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[thisseq]][founditems][grade][/founditems][/search]][!]
				[/!][/interpret]
				
				[/else][/if]
				
				</td><td>
				[if [openthisline]=[line]][then]
				<a href="[thispage]?[security]&display_set=school_subject&editthisgradesubject=yes&thisseq=[thisseq]"><button>Cancel</button></a>
				[/then][else]
				<a href="[thispage]?[security]&display_set=school_subject&editthisgradesubject=yes&thisseq=[thisseq]&openthisline=[line]" class="printable">edit</a> 
				[/else][/if]
				</td></tr>

				[/founditems]
				</table>
				[/search]
				
				
				[showif "[savethissubjectline]"="yes"]
				
				[replace db=[fldr]/client/[theclient]/subjects.db&eqlinedata=[whatline]][!]
				[/!][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[thisseq]][founditems][grade][/founditems][/search]=[thissubjectline][!]
				[/!][/replace]
				
				[redirect url=[url][thispage]?[security]&display_set=school_subject&editthisgradesubject=yes&thisseq=[thisseq][/url]]
				[/showif]
				

				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]

<table border=1 cellpadding=2 cellspacing=0 style="border-collapse:collapse;">


[search db=[fldr]/client/[theclient]/school_levels.db&neseqdata=[blank]&seqsort=1&seqtype=number]

<tr><td>Line</td>[founditems]
<td>[grade]

<a href="[thispage]?[security]&display_set=school_subject&editthisgradesubject=yes&thisseq=[seq]" style="text-decoration:none;" class="printable">[!]
[/!]<i class="fa">&#xf040;</i></a>

</td>
[/founditems]
</tr>
[/search]


[search db=[fldr]/client/[theclient]/subjects.db&nelinedata=[blank]&linesort=1&linetype=number]
[founditems]
<tr><td>[line]</td>


<td>[td]</td>
<td>[pg]</td>
<td>[k1]</td>
<td>[k2]</td>
<td>[g1]</td>
<td>[g2]</td>
<td>[g3]</td>
<td>[g4]</td>
<td>[g5]</td>
<td>[g6]</td>
<td>[g7]</td>
<td>[g8]</td>
<td>[g9]</td>
<td>[g10]</td>
<td>[g11]</td>
<td>[g12]</td>
</tr>

[/founditems]
</table>
[/search]

[/showif]

[showif "[display_set]"="school_tuition"]
<h1>Tuition</h1>
[search db=[fldr]/client/[theclient]/tuition.db&neseqdata=[blank]&seqsort=1&seqtype=number]
<table border=1>
<tr><th>Particulars</th><th>PG</th><th>K1</th><th>K2</th><th>G1</th><th>G2</th><th>G3</th><th>G4</th><th>G5</th><th>G6</th><th>G7</th><th>G8</th><th>G9</th>
<th>G10</th><th>G11</th></tr>

[founditems]
<tr><td>[particulars]</td>
<td align=right>[format thousands 0.2f][pg][/format]</td>
<td align=right>[format thousands 0.2f][k1][/format]</td>
<td align=right>[format thousands 0.2f][k2][/format]</td>
<td align=right>[format thousands 0.2f][g1][/format]</td>
<td align=right>[format thousands 0.2f][g2][/format]</td>
<td align=right>[format thousands 0.2f][g3][/format]</td>
<td align=right>[format thousands 0.2f][g4][/format]</td>
<td align=right>[format thousands 0.2f][g5][/format]</td>
<td align=right>[format thousands 0.2f][g6][/format]</td>
<td align=right>[format thousands 0.2f][g7][/format]</td>
<td align=right>[format thousands 0.2f][g8][/format]</td>
<td align=right>[format thousands 0.2f][g9][/format]</td>
<td align=right>[format thousands 0.2f][g10][/format]</td>
<td align=right>[format thousands 0.2f][g11][/format]</td>

</tr>
[/founditems]
</table>
[/search]


[/showif]

[showif "[display_set]"="school_days"]


	[search db=[fldr]/client/[theclient]/calendar.db&nesyearsdata=[blank]&desyearssort=1&syeartype=number]
		
	<div id="close_year">
	[if "[clf_school_days]"="y"][then]
	<a href="javascript:ReverseContentDisplay('close_year'); ReverseContentDisplay('add_year');"><button>Add School Year 
	[math][max field=syears]+1[/math]-[math][max field=syears]+2[/math]</button</a>
	[/then][else]Add Year [math][max field=syears]+1[/math][/else][/if]
	</div>
	<div id="add_year" style="display:none;">
	<a href="javascript:ReverseContentDisplay('close_year'); ReverseContentDisplay('add_year');" class="printable">
	Adding SY [math][max field=syears]+1[/math]-[math][max field=syears]+2[/math]</a><br>
	<form method="post" value="[thispage]?[security]&display_set=[display_set]">
	<input type="hidden" name="addthiscalsyear" value="yes">
	<input type="text" name="sdays" value="" placeholder="No. of School Days"> school days
	<button>Save</button>
	</form>
	</div>
	[showif "[addthiscalsyear]"="yes"]
	[append db=[fldr]/client/[theclient]/calendar.db]syears=[math][max field=syears]+1[/math]&sdays=[sdays][/append]
	[redirect url=[url][thispage]?[security]&display_set=[display_set][/url]]
	[/showif]
	
	
	
	<table border=1>
	[founditems]
	

	[if [editsyear]=[syears]][then]
	<form method="post" action="[thispage]?[security]&display_set=[display_set]&save_calen_days=yes">
	<tr><td>[syears]</td><td>
	<input type="hidden" name="syears" value="[syears]">
	
	<input type="text" name="sdays" value="[sdays]" size="4"></td><td>
	<input type="text" name="detect_d" value="[detect_d]" size="7"></td><td>
	<input type="text" name="enrolled" value="[enrolled]" size="4"></td><td>
	<input type="text" name="en_count" value="[en_count]" size="7"></td><td>
	<input type="text" name="start" value="[start]" size="9" placeholder="Start" id="datepicker"></td><td>


	<input type="text" name="end" value="[end]" size="9" placeholder="End" id="datepicker1">
	<button style="display:none;">save</button>
	</td></form><td>
	<a href="[thispage]?[security]&display_set=[display_set]"><button>Cancel</button>
	</td>
	</tr>
	
	[/then][else]
	<tr><td>[syears]</td><td>
	[sdays]</td><td>[detect_d]</td><td>[enrolled]</td><td>[en_count]</td><td>[start]</td><td>[end]
	</td><td>
		[if "[clf_school_days]"="y"][then]
		<a href="[thispage]?[security]&display_set=[display_set]&editsyear=[syears]" class="printable">edit</a>
		[/then][else]edit[/else][/if]
	
	</td></tr>	
	[/else][/if]
	[/founditems]
	</table>
xxxx
	[/search]
[/showif]

[showif "[save_calen_days]"="yes"]

[replace db=[fldr]/client/[theclient]/calendar.db&eqsyearsdata=[syears]][!]
[/!]sdays=[sdays]&detect_d=[detect_d]&enrolled=[enrolled]&en_count=[en_count]&start=[start]&end=[end][/replace]
[redirect url=[url][thispage]?[security]&display_set=[display_set][/url]]

[/showif]


[showif "[display_set]"="homeroom"]
<div class="noprint">
[search db=[fldr]/client/[theclient]/adviser.db&neyeardata=[blank]&deyearsort=1&yeartype=number]

[if "[clf_homeroom]"="y"][then]
<a href="[thispage]?[security]&create_adviser_year=yes"><button style="cursor:pointer;">Create [math][max field=year]+1[/math]</button></a>
[/then][else]<button class="disallow">Create [math][max field=year]+1[/math]</button>[/else][/if]

[showif "[create_adviser_year]"="yes"]
[append db=[fldr]/client/[theclient]/adviser.db]year=[math][max field=year]+1[/math][/append]
[redirect url=[url][thispage]?[security][/url]]
<a href="[thispage]?[security]">Loading</a>
[/showif]
</div>


<button onclick="exportTableToExcel('tblData')">Export Table Data To Excel File</button>

<button onclick="exportTableToExcel('tblData', 'members-data')">Export Table Data To Excel File</button>

<table border=1 id="tblData" style="font-size:12px;">
<tr><th>Year</th>
	[search db=[fldr]/client/[theclient]/school_levels.db&neseqdata=[blank]&seqsort=1&seqtype=number][founditems]
	<th width=100 align=center>[k12]</th>[/founditems][/search]
</tr>
[founditems]
<tr><td>[year]</td>
[search db=[fldr]/client/[theclient]/school_levels.db&neseqdata=[blank]&seqsort=1&seqtype=number][founditems]
<td valign=bottom align=center style="padding:7px;">

	[search db=[fldr]/client/[theclient]/homeroom.db&eqroom_iddata=[interpret][[seq]][/interpret]]
	[founditems]
	[advisername]
	
		[showif "[clf_homeroom]"="y"]
		<span class="noprint">
		<br><br>
		<a href="[thispage]?[security]&manage_adviser=yes&angyear=[year]&angseq=[seq]&theroom_id=[room_id]" class="printable">[!]
		[/!]<span class="left top right bottom" style="padding:2px 6px;border-radius:12px;">Manage</span></a>
		</span>
		[/showif]
	[/founditems]
	
		[showif "[clf_homeroom]"="y"]
		<span class="noprint"><br>
		[showif [numfound]=0]
		<a href="[thispage]?[security]&manage_adviser=yes&angyear=[year]&angseq=[seq]" class="printable">[!]
		[/!]<span class="left top right bottom" style="padding:2px 6px;border-radius:12px;">Add</span></a>
		[/showif]
		</span>
		[/showif]
	
	[/search]
</td>
[/founditems][/search]
</tr>
[/founditems]
</table>




[/search]
[/showif]


[!]---modal actions---[/!]

[showif "[manage_adviser]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:800px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>Manage Adviser
		[+add]
		
		SY = [angyear] Grade [search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[angseq]]
		[founditems][k12][/founditems][/search]
		
		
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
        <div style="overflow:auto;height:300px;">
	
	
	
<div id="manage_home">
<a href="javascript:ReverseContentDisplay('manage_home'); ReverseContentDisplay('add_home');" class="printable">Add Homeroom</a>
		<form method="post" action="[thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq]&sethomeroom=yes" class="printable">
		[search db=[fldr]/client/[theclient]/adviser.db&eqyeardata=[angyear]]
		[founditems]
			<select name="homeroom">
			<option value=""></option>
			[search db=[fldr]/client/[theclient]/homeroom.db&neroom_iddata=[blank]&advisernamesort=1]
			[founditems]
			<option value="[room_id]"[showif [room_id]=[theroom_id]] selected[/showif]>[advisername]</option>
			[/founditems]
			[/search]
			</select>
		[/founditems]
		[/search]
		<button>Set Homeroom Teacher</button>
		</form>
		


<div id="edit_hr_hroom">
<a href="javascript:ReverseContentDisplay('edit_hr_hroom'); ReverseContentDisplay('edit_hr');" class="printable">Edit Name</a></div>
<div id="edit_hr" style="display:none;">
<a href="javascript:ReverseContentDisplay('edit_hr_hroom'); ReverseContentDisplay('edit_hr');" class="printable">Close</a><br>

<form method="post" action="[thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq]&edit_homeroom_name=yes">
			[search db=[fldr]/client/[theclient]/homeroom.db&eqroom_iddata=[theroom_id]]
			
			<input type="hidden" value="[theroom_id]" name="theroom_id">
			[founditems]
			<input type="text" name="thisadvisername" value="[advisername]">
			[/founditems]
			[/search]
<button>Save</button>
</form>
		
</div>

</div>

[showif "[edit_homeroom_name]"="yes"]
[replace db=[fldr]/client/[theclient]/homeroom.db&eqroom_iddata=[theroom_id]]advisername=[thisadvisername][/replace]
[redirect url=[url][thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq]&theroom_id=[theroom_id][/url]]
[/showif]



<div id="add_home" style="display:none;">
<a href="javascript:ReverseContentDisplay('manage_home'); ReverseContentDisplay('add_home');">Manage Homeroom</a><br>
<form method="post" action="[thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq]&addhomeroom=yes">
Adviser Name<input type="text" name="new_homeroom" value="">
<button>Add</button>
</form>
</div>

[showif "[addhomeroom]"="yes"]

[append db=[fldr]/client/[theclient]/homeroom.db][!]
[/!]room_id=[math][search db=[fldr]/client/[theclient]/homeroom.db&neroom_iddata=[blank]][max field=room_id][/search]+1[/math][!]
[/!]&advisername=[new_homeroom][!]
[/!][/append]
<p>
[redirect url=[url][thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq][/url]]
Added: <a href="[thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq]">"[new_homeroom]"...</a>

[/showif]	
		
[showif "[sethomeroom]"="yes"]
[replace db=[fldr]/client/[theclient]/adviser.db&eqyeardata=[angyear]][angseq]=[homeroom][/replace]
		
		
[redirect url=[url][thispage]?[security][/url]]
<a href="[thispage]?[security]&manage_adviser=yes&angyear=[angyear]&angseq=[angseq]">Loading...</a>
		
		
[/showif]
		
		</div>
        </td></tr>
        </table>
        <br><br>
	</div>
	</center>
	</div>
[/showif]

</div>[!]=====end of tabs=====[/!]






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





[!]===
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
====[/!]





<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>