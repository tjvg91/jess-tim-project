
<table border="1" cellpadding=7 cellspacing=0 style=border-collapse:collapse;">
<tr><td colspan="7" align=center style="padding:15px;font-size:24px;">

<a href="[thispage]?[security][!]
[/!][if [the_month]=1][then][!]
[/!]&the_month=12[!]
[/!]&the_year=[math][the_year]-1[/math][!]
[/!][/then][else][!]
[/!]&the_month=[math][the_month]-1[/math]&the_year=[the_year][!]
[/!][/else][/if]" class="printable">
<i class="fa">&#xf104;</i></a>

<b>
[lookup db=[fldr]/calen/months.db&lookinfield=number&value=[format f][the_month][/format]&returnfield=name&notfound=month] [the_year]</b>

<a href="[thispage]?[security][!]
[/!][if [the_month]=12][then][!]
[/!]&the_month=1&the_year=[math][the_year]+1[/math][!]
[/!][/then][else][!]
[/!]&the_month=[math][the_month]+1[/math]&the_year=[the_year][!]
[/!][/else][/if]" class="printable"><i class="fa">&#xf105;</i></a>

</td></tr>

<tr>
[search db=[fldr]/calen/days.db&neskipdata=find_all&asskipsort=1]
[founditems]
<td align="center" style="width:105px;"><b>[day]</b></td>
[/founditems]
[/search]
</tr>

<tr>

[loop start=1&end=[lookup db=[fldr]/calen/days.db&lookinfield=number&value=[math]({[the_month]/1/[the_year]})%7[/math]&returnfield=skip]]
<td></td>
[/loop]

[loop start=1&end=[math]{[math date]{[the_month]/1/[the_year]}+{1/0/0000}[/math]}-{[the_month]/1/[the_year]}[/math]]

	<td valign="top" style="height:90px;position:relative;">


[!]==

[showif [math date]{[date]}[/math]=[math date]{[!]
	[/!][include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]]}[/math]][!]
	[/!]background-color:[if "[t]"="d"][then]#444;[/then][else]#ccc;[/else][/if][!]
	[/!][/showif]
	
	[include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]&the_dow=[lookup db=[fldr]/calen/days.db&lookinfield=number&value=[math]({[the_month]/[index]/[the_year]})%7[/math]&returnfield=number&notfound=-1]&the_person=[p_id]]
===[/!]


		<table border=0 cellpadding=0 cellspacing=0 width=100%>
		<tr><td style="padding-top:4px;">
		
		[if "[math date]{[date]}[/math]"="[math date]{[!]
		[/!][include file=[the_contents]&the_month=[format .2d][the_month][/format]&the_day=[math][index][/math]&the_year=[the_year]]}[/math]"][then]
		<b style="border-radius:50%;padding:2px 3px;" class="top right bottom left">[format .2d][index][/format]</b>[/then][else]
		<b style="border-radius:50%;padding:2px 3px;">[format .2d][index][/format]</b>
		[/else][/if]



		[search db=[fldr]/calen/cal_legal.db&eqbuwandatarq=[format .2d][the_month][/format]&eqadlawdatarq=[format .2d][index][/format]]
		[hideif [numfound]=0]<i class="fa" title="[founditems][event][/founditems]">&#xf0a2;</i>[/hideif][/search]
		
		[search db=[fldr]/calen/cal_local.db&eqbuwandatarq=[format .2d][the_month][/format]&eqadlawdatarq=[format .2d][index][/format]]
		[hideif [numfound]=0]<i class="fa" title="[founditems][event][/founditems]">&#xf0a2;</i>[/hideif][/search]
	
		[search db=[fldr]/calen/cal_variable.db&eqchinesedata=[the_month]/[index]/[the_year]&chinesetype=date]
		[hideif [numfound]=0]<i class="fa" title="Chinese New Year">&#xf0a2;</i>[/hideif][/search]
		
		[search db=[fldr]/calen/cal_variable.db&eqmaundydata=[the_month]/[index]/[the_year]&maundytype=date]
		[hideif [numfound]=0]<i class="fa" title="Maundy Thursday">&#xf0a2;</i>[/hideif]
		[/search]
		
		[search db=[fldr]/calen/cal_variable.db&eqmaundydata=[the_month]/[math][index]-1[/math]/[the_year]&maundytype=date]
		[hideif [numfound]=0]<i class="fa" title="Good Friday">&#xf0a2;</i>[/hideif]
		[/search]
		
		[search db=[fldr]/calen/cal_muslim.db&buwandatarq=[the_month]&adlawdatarq=[format .2d][index][/format]&tuigdatarq=[the_year]]
		[hideif [numfound]=0]<i class="fa" title="[founditems][event][/founditems]">&#xf0a2;</i>[/hideif][/search]


			
	[search db=[fldr]/client/[theclient]/[the_year]/dtr_error.db&eqdtr_datedata=[the_month]/[index]/[the_year]&dtr_datetype=date]
	[hideif [numfound]=0]
	<a href="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]&the_day=[index]&edit_date_error=yes&seq=[founditems][seq][/founditems]" class="printable">[!]
	[/!][founditems]<i class="fa" title="[dtr_error]" style="cursor:pointer;">&#xf02e;</i>[/founditems]</a>
	[/hideif]
	[/search]
		
		[hideif [search table=mssd_bday&eqb_daydata=[format .2d][the_month][/format]/[format .2d][index][/format]][numfound][/search]=0]
		<i class="fa" title="[search table=mssd_bday&eqb_daydata=[format .2d][the_month][/format]/[format .2d][index][/format]][!]
		[/!][founditems][nick][hideif [index]=[numfound]], [/hideif][/founditems][/search]">&#xf1fd;</i>
		[/hideif]

[!]===	[showif [math date]{[date]}[/math]=[math date]{[!]
		[/!][include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]]}[/math]]
		<span style="font-size:18px;" class="fa">&#xf111;</span>
		[/showif]
====[/!]
		
		
		</td><td align=right>
	[if [search table=myyearfolder&eqyr_folderdata=[the_year]][numfound][/search]=0][then]
	<i class="fa printable noprint disallow">&#xf067;</i>[/then][else]
	
			[if "[raw][security][/raw]"="[security]"][then]
			<i class="fa printable noprint disallow">&#xf067;</i>
			<i class="fa printthis">&#xf196;</i>
			[/then][else]
				[!]======<a href="[thispage]?[security]&modal=yes&edit_leave=yes&leave_date=[!]
				[/!][include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]]">[!]
				[/!]<i class="fa printable noprint">&#xf067;</i></a>=====[/!]
				
				<a href="[thispage]?[security]&the_month=[the_month]&the_year=[the_year]&createleave=yes&start_date=[!]
				[/!][include file=[the_contents]&the_month=[the_month]&the_day=[format .2d][math][index][/math]&the_year=[the_year]]">[!]
				[/!]<i class="fa printable noprint">&#xf067;</i></a>
				
				<i class="fa printthis">&#xf067;</i>
			[/else][/if]
	[/else][/if]
		</td></tr></table>
	
		<br>
	
		
	[hideif [search table=myyearfolder&eqyr_folderdata=[the_year]][numfound][/search]=0]
		
		[search db=[fldr]/client/[theclient]/[the_year]/leave.db&eqleave_datedata=[math date]{[!]
		[/!][include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]][!]
		[/!]}[/math]&leave_datetype=date]
		[founditems]
		[if "[raw][security][/raw]"="[security]"][then]
			<span class='remarks' title="[uppercase][leave_type][/uppercase]" style="cursor:default;"><span class='remarks_t'>[!]
			[/!][search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][founditems][!]
			[/!][nick][/founditems][/search]</span></span>[hideif [index]=[numfound]]&nbsp;[/hideif]
		[/then][else]
			<span class='remarks'><span class='remarks_t'[!]
			[/!][if [countchars][tran_no][/countchars]=0][then] style="background:[!]
			[/!][if "[leave_type]"="FL"][then]red[/then][else]blue[/else][/if];"[!]
			[/!][/then][else][!]
			[/!][showif "[leave_type]"="FL"] style="background:#d32f2f;"[/showif][!]
			[/!][/else][/if]>[!]
			[/!][search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][founditems][!]
			[/!]<a href="[thispage]?[security]&change_leave=yes&thisref=[ref]&the_month=[the_month]&the_year=[the_year]" [!]
			[/!]class="printable" style="text-decoration:none;" title="[!]
			[/!][search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][founditems][!]
			[/!][format days_to_date %m%d%y][math]{[b_day]}[/math][/format][/founditems][/search] ID-[emp_id] [!]
			[/!][leave_type] [tran_no][leave_det]">[!]
			[/!][if [countchars][tran_no][/countchars]=0][then]<i style="color:#fff;">[!]
			[/!][if [countchars][nick][/countchars]=0][then]***[/then][else][nick][/else][/if]</i>[/then][else][nick][/else][/if]</a>[!]
			[/!][/founditems][/search]</span></span>
			[!]===[hideif [index]=[numfound]], [/hideif]===[/!]
		[/else][/if]
		[/founditems]
		[/search]
		
	[/hideif]
	
	
	
[!]==	[showif [math date]{[date]}[/math]=[math date]{[!]
		[/!][include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]]}[/math]]
		<div style="bottom:10px;right:10px;position:absolute;font-size:18px;" class="fa">&#xf111;</div>
		[/showif]
===[/!]
	
	[!]===hide===[include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]]===[/!]

	</td>
	
	[showif 6=[lookup db=[fldr]/calen/days.db&lookinfield=number&value=[math]({[the_month]/[index]/[the_year]})%7[/math]&returnfield=skip&notfound=Day]]
	</tr><tr>
	[/showif]

[/loop]

</tr>
</table>
