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


	[include [fldr]/inc/006_setup.txt]
	[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[!]<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>[/!]
	[/showif]
	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]

<div class="noprint">
<div style="padding:6px;"></div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[include [fldr]/inc/mssd/search.txt]
<hr>
</div>
</center>
</div>	

	<div style="[!]overflow-x:auto;[/!]">
	[!]============content starts=================[/!]

[table name=emps_pic&fields=filename][listfiles path=[fldr]/client/[theclient]/files/emp/]
[filename]
[/listfiles][/table]


[include [fldr]/inc/calendar_table.txt]

<div style="padding:0px 12px;">

[showif "[raw][emp_display][/raw]"="[emp_display]"]

	<h1>MSSD Employees Alpha List  
	[showif "[role]"="author"]
	<small>([if "[getdb]"="yes"][then]
	[text]temp_file=[math]{[date]}[/math][math]{[time]}[/math][/text]
	<a href="[fldr]/temp/[temp_file].xls" class="printable">download [temp_file].xls</a>	
[writefile [fldr]/temp/[temp_file].xls]seq	team_no	ot_date	start_hr	end_hr	emp_id	tran_no	remark
[search db=[fldr]/client/[theclient]/[theyear]/overtime.db&neseqdata=[blank]&seqsort=1&seqtype=number][founditems][seq]	[team_no]	[ot_date]	[start_hr]	[end_hr]	[emp_id]	[tran_no]	[remark]
[/founditems][/search][/writefile]
	[/then][else]
	<a href="[thispage]?[security]&getdb=yes" class="printable">export to excel file</a>	
	[/else][/if]
	)</small>
	[/showif]
	</h1>
	
	<div class="noprint">
	[!]==[thediv]==[/!]
	Filter: 
	[showif "[thediv]"="[raw][thediv][/raw]"]
	[text]thediv=eqdivdata=mssd[/text]
	[/showif]
	
	[if "[thediv]"="neemp_iddata=[blank]"][then]All[/then][else]
	<a href="[thispage]?[security]&thediv=neemp_iddata=[blank]" class="printable">All</a>
	[/else][/if]
	
	[if "[thediv]"="[raw][thediv][/raw]"][then]MSSD[/then][else]
		[if "[thediv]"="eqdivdata=mssd"][then]MSSD[/then][else]
		<a href="[thispage]?[security]&thediv=eqdivdata=mssd" class="printable">MSSD</a>
		[/else][/if]
	[/else][/if]
	
	[if "[thediv]"="eqdivdata=fab"][then]FAB[/then][else]
	<a href="[thispage]?[security]&thediv=eqdivdata=fab" class="printable">FAB</a>
	[/else][/if]
	
	
	<a href="[thispage]?[security]&add_mssd_emp=yes"><button><i class="fa">&#xf067;</i> Add</button></a>
	</div>

<p>
<select onChange="location=this.options[this.selectedIndex].value" class="noprint">

[search table=myyearfolder&neyr_folderdata=[blank]&deyr_foldersort=1&yr_foldertype=number]
[founditems]
<option value="[thispage]?[security]&theyear=[yr_folder]"[showif [yr_folder]=[theyear]] selected[/showif]>[yr_folder]</option>


[/founditems]
[/search]
</select>


[showif "[add_mssd_emp]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Add Employee</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				
					<table>
					<form method="post" action="[thispage]?[security]&add_mssd_emp=yes&save_new_emp=yes">
					<tr><td>ID No</td><td><input type="text" name="emp_id" required></td></tr>
					<tr><td>Division</td><td><input type="text" name="div" list="all_division" placeholder="(eq. mssd)">
					[search db=[fldr]/client/[theclient]/db/employees.db&neemp_iddata=[blank]&divsumm=t]
					<datalist id="all_division" size=50>
					[founditems]
					<option>[div]</option>
					[/founditems]
					</datalist>
					[/search]
					</td></tr>
					<tr><td>Restday 1</td><td>
					
		[!]===semana @ inc/calendar_table.TXT line 74 above====[/!]
		
		[search table=semana&neadlaw1data=[blank]&adlaw1sort=1]
		<select name="therest1">
		<option></option>
		[founditems]
		<option value="[adlaw1]">[capitalize][adlaw3][/capitalize]</option>
		[/founditems]
		</select>
		[/search]
		
					</td></tr>
					<tr><td>Restday 2</td><td>
					
							[search table=semana&neadlaw1data=[blank]&adlaw1sort=1]
							<select name="therest2">
							<option></option>
							[founditems]
							<option value="[adlaw1]">[capitalize][adlaw3][/capitalize]</option>
							[/founditems]
							</select>
							[/search]
					</td></tr>
					<tr><td>Surname</td><td><input type="text" name="surname" placeholder="Surname"></td></tr>
					<tr><td>First Name</td><td><input type="text" name="first_name" placeholder="First Name"></td></tr>
					<tr><td>Middle Name</td><td><input type="text" name="m_name" placeholder="Middle Name"></td></tr>
					<tr><td>Nick</td><td><input type="text" name="nick" placeholder="Nickname"></td></tr>
					<tr><td>Birth Day</td><td><input type="text" name="b_day" placeholder="mm/dd/yyyy" id="datepicker"></td></tr>
					</table>
					<button>Save</button>
					</form>
					
						
					[showif "[save_new_emp]"="yes"]
					
				
					[if [search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][numfound][/search]=0][then]
					
						[append db=[fldr]/client/[theclient]/db/employees.db][!]
						[/!]emp_id=[emp_id]&div=[div]&surname=[surname]&first_name=[first_name]&m_name=[m_name]&nick=[nick][!]
						[/!]&therest1=[therest1]&therest2=[therest2]&b_day=[!]
						[/!][hideif [countchars][b_day][/countchars]=0][!]
						[/!][format days_to_date %m/%d/%Y][math]{[b_day]}[/math][/format][!]
						[/!][/hideif][!]
						[/!][/append]

						[redirect url=[url][thispage]?[security][/url]]

						
					[/then][else]<h1>Employee ID No. [emp_id] already exist</h1>[/else][/if]
					[/showif]



					
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]
	
	<center>
	
	[search db=[fldr]/client/[theclient]/db/employees.db&[thediv]&surnamesort=1&first_namesort=2]

	<table border=1 cellpadding=7 cellspacing=0 style="border-collapse;collapse;">
	<tr><td align=center>#</td><td align=center>ID No.</td><td align=center>Div</td><td align=center>Name</td><td align=center colspan=4>Action</td><td>&nbsp;</td></tr>
	[founditems]
	
	<tr style="height:36px;"><td>[index].)</td><td align=center>[emp_id]</td><td>[div]</td>
	<td>
	[surname], [first_name]
	[hideif [countchars][m_name][/countchars]=0]
	<span title="[capitalize][m_name][/capitalize]">[capitalize][getchars start=1&end=1][m_name][/getchars].[/capitalize]</span>
	
	[/hideif]
	</td><td>
	<a href="[thispage]?[security]&emp_display=online&this_emp_id=[emp_id]" class="printable" title="Online Portal"><i class="fa">&#xf271;</i></a>

	</td><td>
	<a href="[thispage]?[security]&emp_display=calendar&this_emp_id=[emp_id]&theyear=[theyear]" class="printable" title="Calendar"><i class="fa">&#xf073;</i></a>
	</td><td>
	<a href="[thispage]?[security]&emp_forced_leave=yes&this_emp_id=[emp_id]&theyear=[theyear]" class="printable" title="Forced Leave"><i class="fa">&#xf273;</i></a>
	</td><td>
	<a href="[thispage]?[security]&thediv=[thediv]&emp_profile=yes&this_emp_id=[emp_id]" class="printable" title="Profile"><i class="fa">&#xf040;</i></a>
	</td><td style="width:200px;">&nbsp;</td></tr>
	[/founditems]
	</table>
	[/search]
	</center>
[/showif]

pax
[showif "[emp_forced_leave]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		ID [this_emp_id]</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=0 cellspacing=0>
		<tr><td style="padding:10px;" class="top">
		Forced Leave Reserved for Cancellation <b>ID#[this_emp_id]
		[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[this_emp_id]]
		[founditems][capitalize]
		[first_name][hideif [countchars][m_name][/countchars]=0]
		[getchars start=1&end=1][m_name][/getchars].
		[/hideif] [surname][/capitalize]
		[/founditems][/search]</b>
		</td></tr><tr><td>
			<table border=0><tr><td>
		
				<table border=0>
				<form method="post" action="[thispage]?[security]&emp_forced_leave=yes&this_emp_id=[this_emp_id]&theyear=[theyear]&encode_forced_leave=yes">
				[loop start=1&end=5]
				<tr><td>Day [index]</td><td><input name="fl_[index]" type="text" value="" id="datepicker[index]" Placeholder="Date"></td><td>
				<input type="text" name="tran_[index]" value="" Placeholder="Transaction No."></td></tr>
				[/loop]
				[!]==<tr><td>Day 1</td><td><input name="fl_1" type="date" value="04/06/2026"> [fl_1]</td></tr>
				<tr><td>&nbsp;</td><td colspan=2 align=center><button class="b3d green" style="width:100%;">Save</button></td></tr>
				</form>
				</table>
			</td><td valign=top>
			
				[search db=[fldr]/client/[theclient]/[theyear]/leave.db&eqemp_iddatarq=[this_emp_id]&eqleave_typedatarq=fl[!]
				[/!]&rnleave_datedatarq=01/01/[theyear] 12/31/[theyear]&leave_datesort=1&leave_datetype=date]
				[numfound] Forced Leaves<p>
				[founditems]
				[index] [leave_date]<br>
				[/founditems][/search]
			</td></tr></table>
		</td></tr></table>
		[showif "[encode_forced_leave]"="yes"]
[table name=prefill&fields=seq,fls,trann]
1	[fl_1]	[tran_1]
2	[fl_2]	[tran_2]
3	[fl_3]	[tran_3]
4	[fl_4]	[tran_4]
5	[fl_5]	[tran_5]
[/table]
		[text]start_fseq=[search db=[fldr]/client/[theclient]/[theyear]/leave.db&nerefdata=[blank]][max field=ref][/search][/text]
		[search table=prefill&neflsdata=[blank]&seqsort=1&seqtype=number]
		[founditems]
		[append db=[fldr]/client/[theclient]/[theyear]/leave.db]ref=[math][start_fseq]+[index][/math][!]
		[/!]&emp_id=[this_emp_id]&leave_type=fl&leave_date=[fls]&tran_no=[trann][/append]
		[/founditems]
		[/search]
		[redirect url=[url][thispage]?[security]&emp_forced_leave=yes&this_emp_id=[this_emp_id]&theyear=[theyear][/url]]
		[/showif]
		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]





[showif "[emp_display]"="online"]
	<center>
	<table cellpadding=4 cellspacing=0 border=0><tr><td>
	ID# [this_emp_id] - 
	[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[this_emp_id]]
	[founditems]
	[capitalize]
	[first_name][hideif [countchars][m_name][/countchars]=0]
		[getchars start=1&end=1][m_name][/getchars].
		[/hideif] [surname][/capitalize]
	[b_day]
	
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

	[/showif]
	
	
	[age] years old 
	

	[/founditems][/search]
	</td><td class="noprint">

	userid <input onClick="this.select();" type="text" value="[this_emp_id]">
	password <input onClick="this.select();" type="text" value="[format .2d][birthdatemonth][/format][!]
	[/!][format .2d][birthdateday][/format][birthdateyear]">
	</td><td align=right style="font-size:24px;">
	<a href="[thispage]?[security]" class="printable"><i class="fa">&#xf00d;</i></a></td></tr>
	<tr><td colspan=3>
	<iframe width="1050" height="600" frameborder="0" marginheight="0" marginwidth="0" [!]
	[/!]src="https://pay.mcwater.services/myaccess.php" style="background-color:#fff;"></iframe>
	</td></tr>
	</table> 
	</center>
[/showif]

[showif "[emp_display]"="calendar"]
	<center>
	<div style="padding:25px;"></div>
	<table cellpadding=0 cellspacing=0 border=0><tr><td style="font-size:28px;">
	ID# [this_emp_id] - 
	

	
	[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[this_emp_id]]
	[founditems]
	[first_name][hideif [countchars][m_name][/countchars]=0]
		[capitalize][getchars start=1&end=1][m_name][/getchars].[/capitalize]
		[/hideif] [surname]
	[/founditems][/search]
	</td><td align=right style="font-size:24px;">
	<a href="[thispage]?[security]&theyear=[theyear]" class="printable"><i class="fa">&#xf00d;</i></a>
	</td></tr>
	<tr><td colspan=2>
[table name=emp_calendar&fields=when,type,tran_no,ref_line,act_type,particular][!]
[/!][search db=[fldr]/client/[theclient]/[theyear]/overtime.db&eqemp_iddata=[this_emp_id]][founditems]
[ot_date]	ot	[tran_no]	[seq]	overtime	[!]
[/!][if [start_hr]>12][then][format .2d][math][start_hr]-12[/math][/format]pm[!]
					[/!][/then][else][format .2d][start_hr][/format]am[/else][/if][!]
					[/!]-[!]
					[/!][if [end_hr]>12][then][format .2d][math][end_hr]-12[/math][/format]pm[!]
					[/!][/then][else][format .2d][end_hr][/format]am[/else][/if][!]
[/!][/founditems][/search][search db=[fldr]/client/[theclient]/[theyear]/leave.db&eqemp_iddata=[this_emp_id]][founditems]
[leave_date]	lev	[tran_no]	[ref]	leave	[leave_type][/founditems][/search]
[/table]

	[text]howmany=30[/text]




	[search table=emp_calendar&newhendata=[blank]&dewhensort=1&whentype=date&max=[howmany]&startat=[starthere]]
<div style="padding:5px;">
Page: 
	
[shownext position=begin]
<a href="[thispage]?[security]&emp_display=calendar&this_emp_id=[this_emp_id]&starthere=[start]" class="printable">
[math]ceil([end]/[howmany])[/math]</a> |
[/shownext]

[shownext position=middle]
<b>[math]ceil([end]/[howmany])[/math]</b> |
[/shownext]

[shownext position=end]
<a href="[thispage]?[security]&emp_display=calendar&this_emp_id=[this_emp_id]&starthere=[start]" class="printable">[math]ceil([end]/[howmany])[/math]</a> |
[/shownext]
</div>

	<table border=1 cellpadding=7 cellspacing=0 style="border-collapse;collapse;width:100%;" >
	<tr><th width=140>Date</th><th width=100>Transaction No.</th><th>Particulars</th><th width=50 colspan=2>Action</th></tr>
	[founditems]

	[if "[interpret][edit_this_ot_[index]][/interpret]"="yes"][then]
		<form method="post" action="[thispage]?[security]&emp_display=[emp_display]&this_emp_id=[this_emp_id]&seq=[ref_line]&save_this_edit=yes">
		<tr><td style="padding-left:15px;">
		<input type="text" name="ot_date" value="[when]" id="datepicker"> 
		<input type="hidden" name="type" value="[type]">
		<input type="hidden" name="seq" value="[ref_line]">
		</td><td align=center>
		<input type="text" name="tran_no" value="[tran_no]" style="width:60px;text-align:center;">
		</td><td>[particular]
		</td><td align=center>
		[showif "[act_type]"="overtime"]
		<a href="[thispage]?[security]&emp_display=[emp_display]&this_emp_id=[this_emp_id]&seq=[ref_line]&delete_this_ot=yes" title="Delete">[!]
		[/!]<i class="fa" style="color:red">&#xf00d;</i></a>[/showif]
		</td><td align=center>
		<button style="cursor:pointer;">save</button>
		</td></tr>
		</form>
	[/then][else]
	
	<tr><td style="padding-left:15px;">
	<a href="mssd_leave.tpl?[security]&the_month=[format days_to_date %m][math]{[when]}[/math][/format][!]
	[/!]&the_year=[format days_to_date %Y][math]{[when]}[/math][/format]" class="printable">[when]</a>
	 ([format days_to_date %a][math]{[when]}[/math][/format])
	</td><td align=center>[tran_no]
	</td><td>[particular]
	</td><td align=center>
	[showif "[act_type]"="overtime"]
	
	<a href="[thispage]?[security]&emp_display=[emp_display]&this_emp_id=[this_emp_id]&seq=[ref_line]&delete_this_ot=yes" title="Delete">[!]
	[/!]<i class="fa" style="color:red">&#xf00d;</i></a>[/showif]
	</td><td align=center>
	<a href="[thispage]?[security]&emp_display=[emp_display]&this_emp_id=[this_emp_id]&edit_this_ot_[index]=yes" title="edit" class="printable">[!]
	[/!]<i class="fa">&#xf040;</i></a>

		 
		
	</td></tr>
	[/else][/if]
	
	[/founditems]
	</table>
	[/search]
	</td></tr>
	<tr><td colspan=2>
			[!]==dimension=[/!]
		<div class="noprint">
		<div class="nav_desktop"><div style="width:800px;"></div></div>
		<div class="nav_laptop"><div style="width:600px;"></div></div>
		</div>
		<div class="printthis" style="width:600px;"></div>
		</div>
	</td></tr></table>

	[showif "[save_this_edit]"="yes"]
	
		[if "[type]"="ot"][then]
			[replace db=[fldr]/client/[theclient]/[theyear]/overtime.db&eqseqdata=[seq]]ot_date=[ot_date]&tran_no=[tran_no][/replace]
		[/then][else]
			[replace db=[fldr]/client/[theclient]/[theyear]/leave.db&eqrefdata=[seq]]leave_date=[ot_date]&tran_no=[tran_no][/replace]
		[/else][/if]
	
	[redirect url=[url][thispage]?[security]&emp_display=calendar&this_emp_id=[this_emp_id][/url]]
	[/showif]
	
	
	[showif "[delete_this_ot]"="yes"]
	[delete db=[fldr]/client/[theclient]/[theyear]/overtime.db&eqseqdata=[seq]]
	[redirect url=[url][thispage]?[security]&emp_display=calendar&this_emp_id=[this_emp_id][/url]]
	[/showif]

[/showif]

</div>

	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]













[showif "[emp_profile]"="yes"]
<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
<center>
<div style="max-width:90%;">
 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
 <div style="overflow-x:auto;">
	<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
	ID# [this_emp_id]</td><td align=right>
	<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&thediv=[thediv]" [!]
	[/!]style="text-decoration:none;" class="printable">&times;</a></span>
	</td></tr>
	<tr><td colspan=2 style="padding:10px;" class="top">
		<table cellpadding=7 cellspacing=0 border=0><tr><td valign=top>
		[search table=emps_pic&bwfilenamedata=[this_emp_id]]
		[if [numfound]=0][then]
		<img src="[fldr]/id_photo/noavatar.jpg" style="border-radius:50%;width:120px;height:120px;">
		[/then][else]
		<img src="[fldr]/client/[theclient]/files/emp/[founditems][filename][/founditems]" style="border-radius:50%;width:120px;height:120px;">
		[/else][/if][/search]
		</td><td valign=top>
			[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[this_emp_id]]
			<table cellpadding=7 cellspacing=0 border=0>
			[founditems]
			

			
			
			
			[if "[role]"="author"][then]
			<form method="post" action="[thispage]?[security]&update_mssd_emp_div=yes&emp_profile=yes&this_emp_id=[emp_id]&thediv=[thediv]">
			<tr><td>First Name</td><td>:</td><td><input type="text" name="first_name" value="[first_name]" required></td></tr>
			<tr><td>Middle Name</td><td>:</td><td><input type="text" name="m_name" value="[hideif [countchars][m_name][/countchars]=0][m_name][/hideif]"></td></tr>
			<tr><td>Last Name</td><td>:</td><td><input type="text" name="surname" value="[surname]" required></td></tr>
			<tr><td>Nickname / Alias</td><td>:</td><td><input type="text" name="nick" value="[nick]" required> &nbsp;<i class="fa" title="Important">&#xf071;</i></td></tr>
			<tr><td>Birthday</td><td>:</td><td>
			<input type="text" name="b_day" value="[hideif [countchars][b_day][/countchars]=0][b_day][/hideif]" id="datepicker"> &nbsp;<i class="fa" title="Important">&#xf071;</i></td></tr>
			<tr><td>Division</td><td>:</td><td><input type="text" name="div" value="[div]"></td></tr>
			<tr><td colspan=3><button style="width:100%;">Save</button></td></tr>
			</form>
			[/then][else]
			<tr><td>Name</td><td>:</td><td>[first_name]  [surname]
			</td></tr>
			<tr><td>Birthday</td><td>:</td><td>[b_day]</td></tr>
			[/else][/if]

			
			[/founditems]
			</table>
			[/search]
			
		</td></tr></table>
	
	[showif "[update_mssd_emp_div]"="yes"]
	[replace db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[this_emp_id]]b_day=[b_day]&div=[div][!]
	[/!]&first_name=[first_name]&m_name=[m_name]&surname=[surname]&nick=[nick][/replace]
	[redirect url=[url][thispage]?[security]&emp_profile=yes&this_emp_id=[this_emp_id][/url]]
	[/showif]
	
	</td></tr></table>
</div>
</div>
</div>
</center>
</div>
[/showif]





</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>