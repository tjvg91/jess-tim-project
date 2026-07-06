<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>


<title>[thislogo] - Pending Job Order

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


[text]thisyear=[format days_to_date %Y][math]{[date]}[/math][/format][/text]
[text]nextyear=[format days_to_date %Y][Math]{[date]}+{00/00/0001}[/math][/format][/text]
[text]thismonth=[format days_to_date %m][math]{[date]}[/math][/format][/text]


<div style="padding:10px 0px;" class="printthis"></div>


[table name=unaccomplished_jo&fields=sku,ref_id,concode,group,zone,jo_date,status,job,jo_no]
[search db=[fldr]/client/[theclient]/db/replace.db&nejo_nodatarq=[blank]&eqins_datedatarq=[blank]][founditems]
[sku]	[ref_id]	[concode]	[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][founditems][group]	[!]
[/!][math][getchars start=1&end=[math][findstring source=[acct_no]&find=-]-1[/math]][acct_no][/getchars][/math]	[jo_date]	[status][/founditems][/search]	[lowercase][job][/lowercase]	[jo_no]
[/founditems][/search]
[/table]


<table><tr><td>Pending/Unresolved Job Order/s</td>
<form method="post" action="[thispage]?[security]"><td>
<select name="group"[showif "[t]"="d"]style="background-color:#eee;"[/showif]>
<option value="">All</option>
<option value="comm"[showif "[group]"="comm"] selected[/showif]>Commercial</option>
<option value="prod"[showif "[group]"="prod"] selected[/showif]>Production</option>
</select>

[search table=unaccomplished_jo&nejo_datedata=[blank]&dejo_datesort=1&jo_datetype=date&jo_datesumm=t]
<select name="jo_date">
<option value="">All</option>
[founditems]
<option value="[jo_date]">[jo_date]</option>
[/founditems]
</select>
[/search]

<button style="cursor:pointer;">Get</button>
</td></form><td>[date]</td><td>
<button onclick="exportTableToExcel('tblData')" class="noprint">Export Table Data To Excel File</button>
</td></tr>
</table>


[!]=========
parameter=
[hideif "[group]"="[raw][group][/raw]"]&eqgroupdatarq=[group][/hideif]
=====[/!]

<hr>

[showif "[delete_jo_confirmed]"="yes"]
[delete db=[fldr]/client/[theclient]/db/replace.db&eqskudata=[sku]]
[delete db=[fldr]/client/[theclient]/db/tested.db&eqskudata=[sku]]
[redirect url=[url][thispage]?[security][/url]]
[/showif]




[search table=unaccomplished_jo&neskudatarq=[blank][!]
[/!][showif "[jo_date]"="[raw][jo_date][/raw]"]&jobsort=1&jo_nosort=2&jo_notype=number[/showif][!]
[/!][hideif "[group]"="[raw][group][/raw]"]&eqgroupdatarq=[group][/hideif][!]
[/!][hideif "[jo_date]"="[raw][jo_date][/raw]"]&eqjo_datedatarq=[jo_date]&jo_datetype=date&jo_datesort=1&jo_nosort=2&jo_notype=number[/hideif]]




<table border=1 cellpadding=7 cellspacing=0 style="border-collapse:collapse;" id="tblData">
<tr><th>[numfound]</th><th>Concode</th><th>Zone</th><th>JO Date</th><th>Job Order</th><th>Job</th><th>Group</th><th>Action</th><th colspan=3>Meter</th><th>Account Name</th></tr>
[founditems]
<tr><td>[index]</td><td align=center><a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a></td><td align=center>

[zone]

</td><td align=center>

[hideif [countchars][jo_date][/countchars]=0]
		[if [math]{[jo_date]}+60[/math]<[math]{[date]}[/math]][then]<i>Expired</i>[/then][else][jo_date][/else][/if]
[/hideif]





[!]==
[showif [math date]{[jo_date]}+60[/math]<[date]]xx[/showif]
[showif [math date]{[jo_date]}+60[/math]<[date]]Expired[/showif]


===[/!]

</td>
<td align=center>

<a href="mssd.tpl?[security]&ref_id=[ref_id]&sku=[sku]&select_sku=[sku]" class="printable">[jo_no]</a></td><td>[job]</td><td>[group]</td><td align=center>



[if "[interpret][delete_[sku]][/interpret]"="yes"][then]

	<div style="z-index:3;display:block;padding-top:60px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:100%;">
	<div style="max-width:800px;padding-left:20px;padding-right:20px;" class="modal_bg">
	<div style="overflow-x:auto;">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Delete [search db=[fldr]/client/[theclient]/db/replace.db&eqskudata=[sku]]
		[founditems]JO# [jo_no] - Concode - [concode]
		[/founditems][/search]
		</td><td align=right><span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&ref_id=[ref_id]&sku=[sku]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr>
		<tr><td colspan=2 style="padding:10px;" class="top">
		
				delete this?
				<a href="[thispage]?[security]&delete_jo_confirmed=yes&sku=[sku]">Yes</a> | 
				<a href="[thispage]?[security]">No</a> 

		</td></tr></table>
	</div>
	</div>
	</div>
	</center>
	</div>


[/then][else]
<a href="[thispage]?[security]&delete_[sku]=yes" class="printable">Delete</a>
[/else][/if]

</td>

	[search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&nesndata=[blank]&deins_datesort=1&ins_datetype=date&max=1]
	[founditems]
<td>[brand]-
[search db=[fldr]/client/[theclient]/db/sizes.db&eqsizedata=[size]][founditems][sign][/founditems][/search]

"

</td>
<td>[ins_date]</td><td>[sn]</td>
	[/founditems][/search] 

<td>	
[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][founditems]
[account_name]
[/founditems][/search]

</td></tr>
[/founditems]
</table>
[/search]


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