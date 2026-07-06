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
<div id="container">[!]====container footer bottm-fix div===[/!]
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
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[!]============removed
============[/!]
	[include [fldr]/inc/006_setup.txt]
	[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[!]<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>[/!]
	[/showif]
	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]




<div claSS="noprint">
<div style="padding:6px;"></div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[include [fldr]/inc/mssd/search.txt]

<hr>
</div>
</center>
</div>	
	<div style="padding:20px;>[!]---spacer---[/!]</div>
	

	
	<div style="overflow-x:auto;padding:20px;background:pink;">

	[!]============content starts=================[/!]
<center>

<table border=0 cellpadding=0 cellspacing=0><tr><td valign=top style="padding:2px;width:200px;" class="noprint nav_laptop">
<div style="padding:0px 15px 0px 15px;">
	<div style="padding:7px;font-size:18px;text-align:center;" class="top right bottom left">Create Overtime</div>
	<p></p>
	
	<a href="[thispage]?[security]&add_overtime=yes&ot_mode=team"><button style="width:100%;padding:7px;cursor:pointer;">+ Team</button></a>
	<p></p>
	<a href="[thispage]?[security]&add_overtime=yes"><button style="width:100%;padding:7px;cursor:pointer;">+ Individual</button></a>
	
	<p>
	[!]====
	<div>
	[if "[ot_print_all]"="yes"][then]
	<a href="[thispage]?[security]" class="printable"><i class="fa" style="font-size:18px;">&#xf205;</i></a> Print First Item only
	[/then][else]
	<a href="[thispage]?[security]&ot_print_all=yes" class="printable"><i class="fa" style="font-size:18px;">&#xf204;</i></a> Print All Items
	[/else][/if]
	</div>
	=====[/!]
	<p>

	
</div>







</td><td valign=top>

[if "[get_myovertime]"="yes"][then]
			
			
			<table border=0 width=100% cellpadding=4 cellspacing=0 style="font-size:24px;"><tr><td>
			[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][founditems]
			[emp_id] - [first_name] [surname][/founditems][/search]</td><td align=right class="noprint">
			<a href="[thispage]?[security]" class="printable"><i class="fa">&#xf00d;</i></a>
			</td></tr></table>
						  
			[search db=[fldr]/client/[theclient]/[theyear]/overtime.db&emp_iddata=[emp_id]&deot_datesort=1&ot_datetype=date]
			
			<table border=1 width=100% cellpadding=4 cellspacing=0 style="border-collapse:collapse;">
			<tr><th>Date</th><th>Trans No.</th><th>Team No.</th><th>Hours</th><th colspan=2>Remarks</th></tr>
			[founditems]
			
			[if "[interpret][edit_[index]][/interpret]"="yes"][then]
			
			<tr><form method="post" action="[thispage]?[security]&emp_id=[emp_id]&get_myovertime=yes&seq=[seq]&savetransnumber=yes">
			<td><input type="text" name="ot_date" value="[ot_date]" id="datepicker">
			</td><td><input type="text" name="tran_no" value="[tran_no]" style="width:80px;"></td><td>[team_no]</td><td>
			
			<select name="start_hr">
			[loop start=1&end=24]
			[if [index]>12][then]
			<option value="[index]"[showif [index]=[start_hr]] selected[/showif]>[format .2d][math][index]-12[/math][/format]pm</option>
			[/then][else]
			<option value="[index]"[showif [index]=[start_hr]] selected[/showif]>[format .2d][index][/format]am</option>
			[/else][/if]
			[/loop]
			</select>
			

			<select name="end_hr">
			[loop start=1&end=24]
			[if [index]>12][then]
			<option value="[index]"[showif [index]=[end_hr]] selected[/showif]>[format .2d][math][index]-12[/math][/format]pm</option>
			[/then][else]
			<option value="[index]"[showif [index]=[end_hr]] selected[/showif]>[format .2d][index][/format]am</option>
			[/else][/if]
			[/loop]
			</select>
			

			

			
			
			</td><td>[remark]</td><td>
			<button>Save</button>
			</form>
			<a href="[thispage]?[security]&emp_id=[emp_id]&get_myovertime=yes" class="printable">close</a>
			</td></tr>
			
			[/then][else]
			<tr><td>[ot_date] ([format days_to_date %a][math]{[ot_date]}[/math][/format])
			</td><td>[tran_no]</td><td>[team_no]</td><td>
			[if [start_hr]>12][then][format .2d][math][start_hr]-12[/math][/format]pm[!]
			[/!][/then][else][format .2d][start_hr][/format]am[/else][/if][!]
			[/!]-[!]
			[/!][if [end_hr]>12][then][format .2d][math][end_hr]-12[/math][/format]pm[!]
			[/!][/then][else][format .2d][end_hr][/format]am[/else][/if]
			
			</td><td>[remark]</td><td>
			<a href="[thispage]?[security]&emp_id=[emp_id]&get_myovertime=yes&edit_[index]=yes" class="printable">edit</a>
			[showif "[interpret][edit_[index]][/interpret]"="yes"]ok[/showif]
			
			</td></tr>
			[/else][/if]
			[/founditems]
			</table>
			[/search]
					[!]==dimension=[/!]
		<div class="noprint">
		<div class="nav_desktop"><div style="width:800px;"></div></div>
		<div class="nav_laptop"><div style="width:600px;"></div></div>
		</div>
		<div class="printthis" style="width:600px;"></div>
		</div>
		[showif "[savetransnumber]"="yes"]
		[replace db=[fldr]/client/[theclient]/[theyear]/overtime.db&eqseqdata=[seq]]ot_date=[ot_date]&tran_no=[tran_no]&start_hr=[start_hr]&end_hr=[end_hr][/replace]
		[redirect url=[url][thispage]?[security]&emp_id=[emp_id]&get_myovertime=yes[/url]]
		[/showif]

[/then][else]
	<div style="display:block;">
	<div style="max-width:800px;">[include [fldr]/inc/mssd/ot_accordion.txt]</div>
	<p></p>
	</div>
[/else][/if]

</td></tr></table>
</center>

[include [fldr]/inc/mssd/ot_function.txt]

	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]

</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>