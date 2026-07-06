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


[table name=calend&fields=whatmonth,buwan,bulan]
1	JAN	January
2	FEB	February
3	MAR	March
4	APR	April
5	MAY	May
6	JUN	June
7	JUL	July
8	AUG	August
9	SEP	September
10	OCT	October
11	NOV	November
12	DEC	December
[/table]




[showif "[thisyear]"="[raw][thisyear][/raw]"][text]thisyear=[currentyear][/text][/showif]


[showif "[thismonth]"=[raw]"[thismonth]"[/raw]][text]thismonth=[format days_to_date %m][math]{[date]}[/math][/format][/text][/showif]
[text]mon_start=[thismonth]/01/[thisyear][/text]
[text]mon_end=[math date]{[math][thismonth]+1[/math]/01/[thisyear]}-{00/01/0000}[/math][/text]
	
<table><tr><td>
<h1><span class="printthis">[thisyear]</span>

<select name="thisyear" size="1" onChange="location=this.options[this.selectedIndex].value" class="noprint">
<option value="#">Select Year</option>
[loop start=[math][thisyear]-3[/math]&end=[currentyear]]
<option value="[thispage]?[security]&display=[display]&thismonth=[thismonth]&thisyear=[index]" [showif [thisyear]=[index]] selected[/showif]>[index]</option>
[/loop]

</select>
 Accomplishment
[hideif "[display]"="summary"]
<select name="months" size="1" onChange="location=this.options[this.selectedIndex].value">
<option value="#">Select Month</option>
[loop start=01&end=12] 
<option value="[thispage]?[security]&display=[display]&thismonth=[format .2d][index][/format]"[showif "[thismonth]"="[format .2d][index][/format]"] selected[/showif]>
[search table=calend&eqwhatmonthdata=[index]][founditems][bulan][/founditems][/search] [thisyear] 
</option>
[/loop]
</select>
[/hideif]

</h1>

</td><td valign=center>

[showif "[raw][display][/raw]"="[display]"][text]display=monthly[/text][/showif]

<span style="padding:2px 4px;border-radius:15px;"[!]
[/!][showif "[display]"="summary"] class="top right bottom left"[/showif]><a href="[thispage]?[security]&display=summary&thisyear=[thisyear]&theyear=[thisyear]&currentyear=[thisyear]" class="printable">Summary</a></span>

&nbsp; 

<span style="padding:2px 4px;border-radius:15px;"[!]
[/!][showif "[display]"="monthly"] class="top right bottom left"[/showif]><a href="[thispage]?[security]&thisyear=[thisyear]&theyear=[thisyear]" class="printable">Monthly</a></span>


&nbsp; 

<span style="padding:2px 4px;border-radius:15px;"[!]
[/!][showif "[display]"="untested"] class="top right bottom left"[/showif]><a href="[thispage]?[security]&display=untested&thisyear=[thisyear]&theyear=[thisyear]" class="printable">Untested</a></span>
&nbsp; 
[showif "[display]"="untested"]
<a href="[thispage]?[security]&display=[display]&tester=1"><button>Winston</button></a> 
<a href="[thispage]?[security]&display=[display]&tester=2"><button>Rcom</button></a>
<a href="[thispage]?[security]&display=[display]"><button>All</button></a>
[/showif]


</td></tr></table>
<hr>


[showif "[display]"="untested"]



[!]============

[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[currentyear] 12/31/[currentyear]&ins_datetype=date&nejo_nodatarq=[blank][!]
[/!]&nesndatarq=[blank]]
<table border=1>
[founditems]
<tr><td>[index]</td><td>[concode]</td><td>[jo_no]</td><td>[ins_date]</td><td>
[brand]</td><td>[size]</td><td>[sn]</td><td>

	[search db=[fldr]/client/[theclient]/db/replace.db&nesndatarq=[blank]&eqref_iddatarq=[ref_id]&lsins_datedatarq=[ins_date]&deins_datesort=1&ins_datetype=date&max=1]
	[founditems]
	[sn]<br>
	[/founditems]
	[/search]
</td><td>

changed from new to old meter
[table name=untested&fields=sku,ref_id,concode,jo_no,ins_date,brand,size,sn,mtr_cond,last_rdg,test_date]
[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear]&ins_datetype=date&nejo_nodatarq=[blank][!]
[/!]&nesndatarq=[blank]][founditems][!]
[/!][sku]	[ref_id]	[concode]	[jo_no]	[ins_date]	[brand]	[size]	[sn]	[mtr_cond]	[last_rdg]	[!]
[/!][search db=[fldr]/client/[theclient]/db/tested.db&eqskudata=[sku]][founditems][test_date][/founditems][/search]
[/founditems][/search][/table]

====[/!]







[table name=untested&fields=sku,ref_id,concode,jo_no,ins_date,old_brand,old_size,old_sn,old_mtr_cond,last_rdg,test_date]
[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear]&ins_datetype=date&nejo_nodatarq=[blank][!]
[/!]&nesndatarq=[blank]][founditems][!]
[/!][sku]	[ref_id]	[concode]	[jo_no]	[ins_date]	[!]
[/!][search db=[fldr]/client/[theclient]/db/replace.db&nesndatarq=[blank]&eqref_iddatarq=[ref_id]&lsins_datedatarq=[ins_date][!]
[/!]&deins_datesort=1&ins_datetype=date&max=1][!]
[/!][founditems][brand]	[size]	[sn]	[mtr_cond][/founditems][/search]	[last_rdg]	[!]
[/!][search db=[fldr]/client/[theclient]/db/tested.db&eqskudata=[sku]][founditems][test_date][/founditems][/search]
[/founditems][/search][/table]



[text]test_bench=[showif [tester]=1]lesizedatarq=2[/showif][showif [tester]=2]gesizedatarq=3[/showif][/text]





[search table=untested&eqtest_datedatarq=[blank]&ins_datesort=1&ins_datetype=date&[test_bench]&neold_sndatarq=[blank]]
<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;">
<tr><th>#</th><th align=center>Concode</th><th align=center>Account Name</th><th align=center>Install Date</th>
<th align=center>Job Order Number</th><th align=center>Brand-size</th><th align=center>(Old) Serial</th><th align=center>Condition</th><th align=center>
Reading</th><th align=center>Test Date</th></tr>
[founditems]
<tr><td>[index]</td><td align=center>
<a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a></td><td>

[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][founditems][account_name][/founditems][/search]


</td><td>[ins_date]</td><td align=center>
<a href="mssd.tpl?[security]&ref_id=[ref_id]&sku=[sku]&select_sku=[sku]" class="printable">[jo_no]</a>
</td><td>[old_brand]-[old_size]"</td><td align=center>[old_sn]</td>
<td align=center>[showif "[old_mtr_cond]"="rec"]Recon[/showif]
[showif "[old_mtr_cond]"="new"]B-new[/showif]
</td><td align=center>[last_rdg]</td><td>&nbsp;</td></tr>

[/founditems]
</table>
[/search]



[/showif]

[showif "[display]"="summary"]

<center>

	<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;" id="accomp_summary">
	
	<tr>
	<td align=center width=25>&frac34;"</td>
	<td align=center width=25>1"</td>
	<td align=center width=25>1-&frac12;"</td>
	<td align=center width=25>2"</td>
	<td align=center width=25>3"</td>
	<td align=center width=25>4"</td>
	<td align=center width=25>6"</td>
	<td align=center width=25>8"</td>
	<td align=center>Month</td><td align=center>
	
	Preventive
	</td><td align=center>
	Corrective
	
	</td><td align=center>
	Total
	</td></tr>
	[loop start=01&end=12] 
	
	<tr>
	<td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=0.75][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=1][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=1.5][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=2][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=3][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=4][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=6][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td><td align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=8][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	
	<td align=center>[search table=calend&eqwhatmonthdata=[index]][founditems][bulan][/founditems][/search]
	
	[!]===========
	[format .2d][index][/format]/01/[currentyear] -
	
	[math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format]+1[/math][/then][else][!]
	[/!][currentyear][/else][/if]}-1[/math]
	===========[/!]
	
	
	
	
	
	
	</td><td align=center>

	
	
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqjobdatarq=prev][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	
	
	
	
	</td><td align=center>
	
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqjobdatarq=corr][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	
	</td><td align=center>
	

	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[!]
	[/!][format .2d][index][/format]/01/[thisyear] [!]
	[/!][math date]{[if [math][index]+1[/math]=13][then]01[/then][else][!]
	[/!][format .2d][math][index]+1[/math][/format][/else][/if]/01/[!]
	[/!][if [math][index]+1[/math]=13][then][math][format days_to_date %Y][math]{[date]}[/math][/format][/math][/then][else][!]
	[/!][thisyear][/else][/if]}-1[/math][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&nejobdatarq=[blank]][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	
	
	</td>
	</tr>
	
	[/loop]
	<tr>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=0.75]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=1]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=1.5]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=2]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=3]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=4]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=6]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	<td class="thick" align=center>
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqsizedatarq=8]
	[if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	</td>
	
	

	
	
	<td align=center class="thick">
	
	TOTALS</td><td align=center class="thick">
	
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqjobdatarq=prev][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	
	</td><td align=center class="thick">
	
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&eqjobdatarq=corr][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	
	</td><td align=center class="thick">
	
	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear][!]
	[/!]&ins_datetype=date&nejo_nodatarq=[blank]&nejobdatarq=[blank]][if [numfound]=0][then]&nbsp;[/then][else][numfound][/else][/if][/search]
	
	</td></tr>
	
	
	</table>
	
	
	
	<button onclick="exportTableToExcel('accomp_summary')" class="noprint b3d blue">Export to Excel</button>
<div style="padding:20px;"></div>
</center>

[/showif]

[showif "[display]"="monthly"]
<table><tr><td valign=top class="noprint">

	<table cellpadding=4 cellspacing=0 style="border-collapse:collapse;" border=1>
	<tr><th>Month</th><th>Qty</th></tr>
	[loop start=01&end=12] 
	<tr[showif "[thismonth]"="[format .2d][index][/format]"] style="background:#ddd;color:#000;"[/showif]><td>
	
	[if "[thismonth]"="[format .2d][index][/format]"][then]
		[search table=calend&eqwhatmonthdata=[index]][founditems][bulan][/founditems][/search] [thisyear]
	[/then][else]
		<a href="[thispage]?[security]&thismonth=[format .2d][index][/format]&thisyear=[thisyear]" class="printable">
		[search table=calend&eqwhatmonthdata=[index]][founditems][bulan][/founditems][/search] [thisyear]</a>
	[/else][/if]
	</td><td align=center>
	
		
		[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[format .2d][index][/format]/01/[thisyear] [!]
		[/!][math date]{[format .2d][math][if [index]=12][then]01[/then][else][index]+1[/else][/if][/math][/format]/01/[!]
		[/!][if [index]=12][then][math][currentyear][/math][/then][else][thisyear][/else][/if]}-{00/01/0000}[/math][!]
		[/!]&ins_datetype=date&nejo_nodatarq=[blank]&nejobdatarq=[blank]]
		[hideif [numfound]=0][numfound][/hideif][/search]
	</td></tr>
	[/loop]
	<tr><td>TOTAL</td><td align=center>
		[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=01/01/[thisyear] 12/31/[thisyear]&ins_datetype=date&nejo_nodatarq=[blank]&nejobdatarq=[blank]]
		[numfound][/search]
	</td></tr>
	</table>

</td><td valign=top>

	[search db=[fldr]/client/[theclient]/db/replace.db&rnins_datedatarq=[mon_start] [mon_end]&ins_datetype=date&nejo_nodatarq=[blank]&ins_datesort=1&nejobdatarq=[blank]]
	<table cellpadding=7 cellspacing=0 border=1 class="left top right">

	<tr><td class="bottom" align=center colspan=2>Profile</td>
	<td class="bottom" align=center colspan=2>Old Meter</td>
	<td align=center class="bottom">New Meter</td>
	
	
	</tr>

	[founditems]
	<tr><td class="bottom" valign=top>[index]</td><td class="bottom" valign=top>
	Account Code: <a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a><br>
	[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][founditems][account_name][/founditems][/search]<br>
	
	
	[search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&neins_datedatarq=[ins_date]&deins_datesort=1&ins_datetype=date&max=1]
	[founditems]
	SN: [brand]-[sn] ([size]") <small>[uppercase][mtr_cond][/uppercase]</small> - [ins_date]
	
	[/founditems][/search]
	
	</td><td align=left class="bottom" valign=top>
	Replace Date: [ins_date]<br>
	
	Job Order: <small>[uppercase][job][/uppercase]</small>&nbsp; 
	[showif [!]
	[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&rnins_datedatarq=[!]
		[/!][format days_to_date 01/01/%Y][math]{[ins_date]}[/math][/format] [!]
		[/!][format days_to_date 12/31/%Y][math]{[ins_date]}[/math][/format][!]
		[/!]&ins_datetype=date][numfound][/search]>1]<i class="fa">&#xf0fe;</i>[/showif]
		<br>
	Complaint: [search db=[fldr]/client/[theclient]/db/corr_comp.db&eqskudata=[sku]][!]
	[/!][hideif [numfound]=0][!]
	[/!][founditems][!]
	[/!][search db=[fldr]/client/[theclient]/db/complaint.db&eqcomp_nodata=[init_comp]][founditems][the_complaint][/founditems][/search][!]
	[/!][/founditems][/hideif][/search]	
	</td><td align=left class="bottom" valign=top>
	
	[search db=[fldr]/client/[theclient]/db/tested.db&eqskudata=[sku]][founditems]
	Test Date: [test_date]
	[hideif [countchars][brand][/countchars]=0]
	[showif [countchars][test_date][/countchars]=0]
	<span style="background-color:#ddd;">______________</span>
	[/showif]
	[/hideif]
	
	<br>
	Result: [test_stat]
	[hideif [countchars][test_stat][/countchars]=0]-
	[search db=[fldr]/client/[theclient]/db/tested.db&eqskudata=[sku]]
	[format .0f][math][founditems]((([qmax])+([qt]))/2)*100[/founditems][/math][/format][/search]%
	[/hideif]
	[/founditems][/search]
	<br>
	Last Rdg.: [last_rdg]
		
	</td>
	

	
	<td class="left bottom" valign=top>
	[if [countchars][brand][/countchars]=0][then]n/a[/then][else][brand]-[sn] ([size]")
	<br>
	Condition: <small>[uppercase][mtr_cond][/uppercase]</small><br>
	Init. Reading = [init_rdg]

	
	[/else][/if]

	</td></tr>
	
	[/founditems]
	</table>
	[/search]

</td></tr></table>
[/showif]


	[!]============content ends===================[/!]
	
	</div>


[!]=====action begins====[/!]
	<div class="noprint">






	</div>
[!]=====action ends====[/!]





</div></center>
</div>







<div style="padding:25px;"></div>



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