<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>


<title>[thislogo] Work Leave[!]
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



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	<div class="scrollbar">
	[!]============content starts=================[/!]

[include [fldr]/inc/calendar_table.txt]



[table name=mssd_bday&fields=emp_id,b_day,buwan,adlaw,nick]
[search db=[fldr]/client/[theclient]/db/employees.db&neb_daydata=[blank]][founditems]
[emp_id]	[getchars start=1&end=5][b_day][/getchars]	[getchars start=1&end=2][b_day][/getchars]	[getchars start=4&end=5][b_day][/getchars]	[nick]
[/founditems][/search][/table]


<center>
<table cellpadding=0 cellspacing=7 border=0>
<tr><td class="for_desktop noprint" valign=top>

<div style="padding:35px;"></div>

[if "[edit_emp]"="yes"][then]
<a href="[thispage]?[security]&emp_id=[emp_id]">Close</a><p>
		[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]]
		<form method="post" action="[thispage]?[security]&emp_id=[emp_id]&save_empedit=yes">
		<table cellpadding=4 cellspacing=0 border=1 style="border-collapse;collapse;width:100%;">
		[founditems]
		<tr><td>ID No.</td><td>[emp_id]</td></tr>
		<tr><td>Name</td><td>[surname], [first_name]</td></tr>
		<tr><td>Birthdate</td><td><input type="date" name="b_day" value="[hideif [countchars][b_day][/countchars]=0][b_day][/hideif]" style="width:80px;"></td></tr>
		
		<tr><td>Restday 1</td><td>
		[search table=semana&neadlaw1data=[blank]&adlaw1sort=1]
		<select name="therest1">
		[founditems]
		<option value="[adlaw1]"[showif [rest1]=[adlaw1]] selected[/showif]>[capitalize][adlaw2][/capitalize]</option>
		[/founditems]
		</select>
		[/search]
		</td></tr>
		<tr><td>Restday 2</td><td>
		
		[search table=semana&neadlaw1data=[blank]&adlaw1sort=1]
		<select name="therest2">
		[founditems]
		<option value="[adlaw1]"[showif [rest2]=[adlaw1]] selected[/showif]>[capitalize][adlaw2][/capitalize]</option>
		[/founditems]
		</select>
		[/search]
		
		</td></tr>
		[/founditems]
		<tr><td colspan=2><button>Save</button></td></tr>
		</table>
		</form>
		[/search]


[/then][else]

	<table border=0 cellpadding=0 cellspacing=0 width=100%><tr>
		<form method="post" action="[thispage]?[security]">
	<td>
		<input type="text" list="personnel" name="emp_id" class="select" placeholder="Employee" autocomplete="off" style="width:93%;padding:4px;">
		<datalist id="personnel">
		[search db=[fldr]/client/[theclient]/db/employees.db&neemp_iddata=[blank]]
		[founditems]
		<option value="[emp_id]">[surname] [first_name]</option>
		[/founditems]
		[/search]
		</datalist>
	</td>
		
		</form>
	</tr>
	<tr><td align=center>
		
		[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]]
		<table cellpadding=4 cellspacing=0 border=1 style="border-collapse;collapse;width:100%;">
		[founditems]
		<tr><td>ID No.</td><td>[emp_id]
		
		<span style="float:right;"><a href="[thispage]?[security]&edit_emp=yes&emp_id=[emp_id]" class="printable">Edit</a></span>
		</td></tr>
		<tr><td>Name</td><td>[surname], [first_name]</td></tr>
		<tr><td>Restdays</td><td>[search table=semana&eqadlaw1data=[rest1]][founditems][capitalize][adlaw2][/capitalize][/founditems][/search], 		
		[search table=semana&eqadlaw1data=[rest2]][founditems][capitalize][adlaw2][/capitalize][/founditems][/search]</td></tr>
		<tr><td>Birthdate</td><td><input id="bday" type="text" value="[format days_to_date %m%d%y][math]{[b_day]}[/math][/format]" style="width:100px;">
	  


		</td></tr>
		<tr><td>Age</td><td>
	
	[math show=f]birthdatemonth=[getchars start=1&end=2][b_day][/getchars][/math]
	[math show=f]birthdateday=[getchars start=4&end=5][b_day][/getchars][/math]
	[math show=f]birthdateyear=[getchars start=7][b_day][/getchars][/math]
	[showif [date %m]>[birthdatemonth]]
	[math show=f]age=[date %Y]-[birthdateyear][/math]
	[/showif]
	[showif [date %m]<[birthdatemonth]]
	[math show=f]age=([date %Y]-[birthdateyear])-1[/math]
	[/showif]
	[showif [date %m]=[birthdatemonth]]
		[showif [date %d]=[birthdateday]]
		[math show=f]age=[date %Y]-[birthdateyear][/math]
		[/showif]
		[showif [date %d]>[birthdateday]]
		[math show=f]age=[date %Y]-[birthdateyear][/math]
		[/showif]
		[showif [date %d]<[birthdateday]]
		[math show=f]age=([date %Y]-[birthdateyear])-1[/math]
		[/showif]
		xxxx
	[/showif]
	
	
	[age] years old
		</td></tr>
		<tr><td colspan=2 align=center>
		<a href="https://bit.ly/mcwdportal" target=_blank class="printable"><button>Portal</button></a></td></tr>
		[/founditems]
		
		</table>
		
		[/search]
	</td></tr></table>
[/else][/if]
<p>




[showif "[the_year]"="[raw][the_year][/raw]"][text]the_year=[format days_to_date %Y][math]{[date]}[/math][/format][/text][/showif]



[showif "[the_month]"="[raw][the_month][/raw]"][text]the_month=[format days_to_date %m][math]{[date]}[/math][/format][/text][/showif]

Holidays:<br>
[search db=[fldr]/calen/cal_legal.db&eqbuwandatarq=[format .2d][the_month][/format]&adlawsort=1&adlawtype=number]
[founditems]
[format .2d][the_month][/format]/[adlaw]- [event]<br>
[/founditems]

Birthdays:<br>
[search table=mssd_bday&bwb_daydata=[format .2d][the_month][/format]&adlawsort=1&adlawtype=number]
[founditems]
[index].) [b_day]- [nick]<br>
[/founditems]
[/search]

<p>

<a href="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]&bulkleave=yes"><button>Bulk Leaves xx</button></a>
<P>
Regular<BR>
[MM-01-15-YYYY] - [MM-16-30-YYYY]<BR>
[themonth]/01/[theyear] - [themonth]/15/[theyear]<br>
[themonth]/16/[theyear] - 

[Math date]{[format .2d][math][themonth]+1[/math][/format]/01/[theyear]}-{00/01/0000}[/math]

<br><br>
Non-reg<BR>
[MM-11-25-YYYY] - [MM-26-10-YYYY]<br>
[!]==[format .2d][math][themonth]-1[/math][/format]/26/[theyear] - [themonth]/10/[theyear]<br>===[/!]
[themonth]/11/[theyear] - [themonth]/25/[theyear]*<br>
[themonth]/26/[theyear] - [format .2d][math][themonth]+1[/math][/format]/10/[theyear]
<p>
<a href="https://bit.ly/mcwdportal" target=_blank><button>IAR</button></a>
<p>






<select onChange="location=this.options[this.selectedIndex].value" class="noprint">

[search table=calendar&nebuwandata=[blank]&buwansort=1&buwantype=number]

[founditems]
<option value="[thispage]?[security]&the_month=[buwan]"[showif [the_month]=[buwan]] selected[/showif]>[m_full]</option>
[/founditems]
[/search]
</select>

<a href="[thispage]?[security]"><button style="cursor:pointer;">Reload</button></a>



</td><td valign=top>
[!]====start calendar===[/!]



		<table cellpadding=0 cellspacing=0 border=0 width=100%><tr><td>
		<h1><i class="fa">&#xf073;</i> <span class="nav_mobile">Leaves</span>[!]
		[/!]<span class="nav_desktop">MSSD Absence / Monitor</span>
		
		<span class="printthis">MSSD Calendar</span>
		</h1>
	
				
		</td><td align=right>
		
		<a href="[thispage]?[security]&dtr_error=yes&the_year=[the_year]&the_month=[the_month]" class="printable">
		<button style="cursor:pointer;"><i class="fa">&#xf02e;</i> Annotate Date</button></a>
		
[!]====<a href="[thispage]?[security]&createleave=yes"><button><i class="fa">&#xf0fe;</i> Create Leave</button></a>===[/!]
		&nbsp; 
		<span class='remarks'><span class='remarks_t' style="background:red;">Reserve Forced Leave</span></span>&nbsp;&nbsp;[!]
		[/!]<span class='remarks'><span class='remarks_t'>Approved / Filed</span></span>&nbsp;&nbsp;[!]
		[/!]<span class='remarks'><span class='remarks_t' [!]
		[/!]style="background: blue;">[!]
		[/!]<i style="color:#fff;">Absent / Pending</i></span></span> 
		
		</td></tr></table>

[showif "[dtr_error]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Date Error</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=0 cellspacing=0>
		<tr><td style="padding:10px;" class="top">
		
		[search db=[fldr]/client/[theclient]/[the_year]/dtr_error.db&neseqdata=[blank]]
		[if [numfound]=0][then]
		Create 1st date
		[/then][else]
		last_seq=[max field=seq]
		[/else]
		[/if]
		
		[/search]
		
			<table>
			<form method="post" action="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]&dtr_error=yes&save_date_error=yes">
			<tr><td>Date</td><td>
			<input type="text" name="error_date" value="" id="datepicker">
			</td></tr>
			<tr><td>Error</td><td><input name="error_name" type="text" value=""></td></tr>
			<tr><td colspan=2><button>Save</button></td></tr>
			</form>
			</table>
		
		</td></tr></table>

	[showif "[save_date_error]"="yes"]
	
	[append db=[fldr]/client/[theclient]/[the_year]/dtr_error.db][!]
	[/!]seq=[search db=[fldr]/client/[theclient]/[the_year]/dtr_error.db&neseqdata=[blank]][!]
	[/!][if [numfound]=0][then]1[/then][else][math][max field=seq]+1[/math][/else][/if][/search][!]
	[/!]&dtr_date=[error_date]&dtr_error=[error_name][!]
	[/!][/append] 
	[redirect url=[url][thispage]?[security]&the_month=[the_month]&the_year=[the_year][/url]]
	
	[/showif]

		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>

[/showif]


[include file=[fldr]/calen/calendar.inc&the_contents=[fldr]/calen/c_cell.inc&the_month=[the_month]&the_year=[the_year]]


[showif "[edit_date_error]"="yes"]
[!]==triggered from[ fldr]/calen/calendar.inc==[/!]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Edit Tagged Date</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">
		
		
		
		<table width=100% cellpadding=0 cellspacing=0>
		<tr><td style="padding:10px;" class="top">
		
		<h3>[the_month]/[the_day]/[the_year]</h3>
		<form method="post" action="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]&save_error_change=yes&this_seq=[seq]">
		[search db=[fldr]/client/[theclient]/[the_year]/dtr_error.db&eqdtr_datedata=[the_month]/[the_day]/[the_year]&dtr_datetype=date]
		[founditems]
		<input type="text" name="the_error" value="[dtr_error]" style="width:400px;padding:4px;">
		[/founditems]
		[/search]
		
		
		<button>Save</button>
		
		</form>
	
		</td></tr></table>

		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]
[showif "[save_error_change]"="yes"]
[replace db=[fldr]/client/[theclient]/[the_year]/dtr_error.db&eqseqdata=[this_seq]]dtr_error=[the_error][/replace]
[redirect url=[url][thispage]?[security]&the_month=[the_month]&the_year=[the_year][/url]]saving...
[/showif]

[!]====end calendar===[/!]
Printed: [date]
</td></tr>
</table>
</center>


[showif "[bulkleave]"="yes"]
[include [fldr]/inc/mssd/leave_bulk.txt]
[/showif]


	
[showif "[createleave]"="yes"]
[include [fldr]/inc/mssd/leave_create.txt]
[/showif]

[showif "[save_empedit]"="yes"]
[replace db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]]b_day=[b_day]&rest1=[therest1]&rest2=[therest2][/replace]
[redirect url=[url][thispage]?[security]&emp_id=[emp_id][/url]]
[/showif]











[!]==<a href="[thispage]?[security]&change_leave=yes">edit_leave</a>==[/!]
[showif "[change_leave]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Edit Leave &nbsp; | &nbsp; 
				<a href="https://pay.mcwater.services/myaccess.php" target=_blank class="printable"><button><i class="fa">&#xf073;</i> Leave/Overtime Portal</button></a>
				</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				
				<table cellpadding=0 cellspacing=7 border=0>
				<form method="post" action="[thispage]?[security]&change_leave=yes&update_tran=yes&thisref=[thisref]&the_month=[the_month]&the_year=[the_year]">
				[search db=[fldr]/client/[theclient]/[the_year]/leave.db&eqrefdata=[thisref]]
				[founditems]
				<tr><td>ID No.</td><td>[emp_id]
				
				[showif [countchars][tran_no][/countchars]=0]
				<a href="[thispage]?[security]&change_emp=yes&thisref=[thisref]&this_emp_id=[emp_id]&the_month=[the_month]&the_year=[theyear]&leave_date=[leave_date]" class="printable">[!]
				[/!]change</a>
				[/showif]
				</td></tr>
				[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][founditems]
				<tr><td>Name</td><td>[first_name] [surname]
				<a href="mssd_emp.tpl?[security]&emp_display=calendar&this_emp_id=[emp_id]" title="View Calendar"><i class="fa printable">&#xf073;</i></a>
				</td></tr>
				<tr><td>BirthPass</td><td>
				
				<input id="bday" type="text" value="[format days_to_date %m%d%y][math]{[b_day]}[/math][/format]" style="text-align:center;"> 
				&nbsp; <i class="fa" style="font-size:18px;">&#xf023;</i>

	

				</td></tr>
				[/founditems][/search]
				<tr><td>Leave Date</td><td>
				<input type="text" name="leave_date" value="[leave_date]" id="datepicker1" placeholder="Date of Leave" required autocomplete="off"> 
				</td></tr>
				<tr><td>Leave Type</td><td>
				<input type="text" name="leave_type" value="[leave_type]" placeholder="Leave Type" required> 
				</td></tr>
				
				<tr><td>Note / Hours</td><td>
				<input type="text" name="leave_det" value="[leave_det]" placeholder="Note"> 
				<input type="text" name="leave_hr" value="[leave_hr]" placeholder="Hours"> 
				</td></tr>
				
				
				<tr><td>Tran No.</td><td><input type="text" name="tran_no" value="[tran_no]" autocomplete="off"></td></tr>
				[/founditems]
				<tr><td colspan=2><button style="cursor:pointer;">Save</button></td></tr>
				[/search]		
				</table>
				</form>
				[showif "[update_tran]"="yes"]
				
				[replace db=[fldr]/client/[theclient]/[the_year]/leave.db&eqrefdata=[thisref]]leave_date=[leave_date][!]
				[/!]&leave_type=[leave_type]&tran_no=[tran_no]&leave_det=[leave_det]&leave_hr=[leave_hr][/replace]
				[redirect url=[url][thispage]?[security]&the_month=[the_month]&the_year=[the_year][/url]]saving...
				
				[/showif]
				</td></tr><tr><td align=right>
				
				<a href="[thispage]?[security]&thisref=[thisref]&the_month=[the_month]&the_year=[the_year]&deletethis=yes"><button style="cursor:pointer;background:#a20021;color:#fff;">Delete</button></a>
				</td></tr></table>
				<div>&nbsp;</div>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]


[showif "[change_emp]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Change Employee ID</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				[!]===========details start=========[/!]
				<form method="post" action="[thispage]?[security]&change_emp=yes&transfer_date_id=yes&thisref=[thisref]">
				<table cellpadding=7 cellspacing=0 border=0>
				<tr><td>Employee</td><td>:</td><td>
				<select name="emp_id" required[showif "[error]"="no_emp"] id="error"[/showif]>
				<option>Employee</option>
				[search db=[fldr]/client/50009/db/employees.db&neemp_iddata=[blank]&surnamesort=1]
				[founditems]
				<option value="[emp_id]"[showif [this_emp_id]=[emp_id]] selected[/showif]>[surname], [first_name]</option>
				[/founditems]
				[/search]
				</select></td></tr>
				<tr><td>Leave Date</td><td>:</td><td>
				<input type="text" name="leave_date" style="width:95%;text-align:center;" value="[leave_date]" id="datepicker1" placeholder="Date of Leave" required autocomplete="off"> 
				</td></tr>
				<tr><td colspan=3><button style="width:100%;">Update</button></td></tr>
				</form>
				</table>
				[!]===========details end=========[/!]
				</td></tr></table>
				
				[showif "[transfer_date_id]"="yes"]
				
				[replace db=[fldr]/client/[theclient]/[theyear]/leave.db&eqrefdata=[thisref]]emp_id=[emp_id]&leave_date=[leave_date][/replace]
				<a href=[thispage]?[security]&the_month=[format days_to_date %m][math]{[leave_date]}[/math][/format]">reload</a>
				[redirect url=[url][thispage]?[security]&the_month=[format days_to_date %m][math]{[leave_date]}[/math][/format][/url]]

				
				[/showif]
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]
	[!]============content ends===================[/!]
	
	</div>


[showif "[deletethis]"="yes"]
[delete db=[fldr]/client/[theclient]/[the_year]/leave.db&eqrefdata=[thisref]]
[redirect url=[url][thispage]?[security]&the_month=[the_month]&the_year=[the_year][/url]]Deleting...
[/showif]	

[!]=====action begins====[/!]
	<div class="noprint">






	</div>
[!]=====action ends====[/!]





</div></center>
</div>

[!]==
  <script>
    document.getElementById("bday").addEventListener("click", function() {
      this.select();
      document.execCommand("copy");
    
    alert("Value copied to clipboard!");
    });
  </script>
===[/!]	
  <script>
    document.getElementById("bday").addEventListener("click", function() {
      this.select();
      document.execCommand("copy");
    });
  </script>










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