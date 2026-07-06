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


[table name=alltheseyears&fields=theseyears]
2018
2019
2020
2021
2022
2023
2024
2025
2026
[/table]



[showif "[thisyear]"="[raw][thisyear][/raw]"][text]thisyear=[currentyear][/text][/showif]



<div class="noprint">
<table><tr><td>
<h1><span class="printthis">[thisyear]</span>

<select onChange="location=this.options[this.selectedIndex].value" class="noprint">
[search table=alltheseyears&netheseyearsdata=[blank]&detheseyearssort=1&theseyearstype=number]
[founditems]
<option value="[thispage]?[security]&thisyear=[theseyears]" [showif [theseyears]=[thisyear]] selected[/showif]>[theseyears]</option>
[/founditems]
[/search]
</select>

[thisyear] 
for Preventive Maintenance
</h1>


</td></tr></table>
<hr>
</div>







[table name=prev_meter&fields=seq,ref_id,concode,group,status,zone,area,ins_date,brand,size,sn,cond,term,age,buwan,prev]
[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]][founditems]
[index]	[ref_id]	[concode]	[group]	[status]	[math][getchars start=1&end=[math][findstring source=[acct_no]&find=-]-1[/math]][acct_no][/getchars][/math]	[area]	[!]
[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&nesndatarq=[blank][!]
[/!]&leins_datedatarq=12/31/[math][thisyear]-1[/math]&deins_datesort=1&ins_datetype=date&max=1][!]
[/!][founditems][!]
[/!][showif [index]=1][!]
[/!][!]
[/!][ins_date]	[brand]	[size]	[sn]	[mtr_cond]	[!]
[/!][!]
[/!][search db=[fldr]/client/[theclient]/db/sizes.db&eqsizedata=[size]][!]
[/!][founditems][term]	[!]
[/!][!]
[/!][math][thisyear]-[format days_to_date %Y][math]{[ins_date]}[/math][/format][/math]	[!]
[/!][format days_to_date %m][math]{[ins_date]}[/math][/format]	[!]
[/!][showif [term]<[math]([thisyear]-[format days_to_date %Y][math]{[ins_date]}[/math][/format])+1[/math]]yes[/showif][/founditems][!]
[/!][!]
[/!][/search][/showif][!]
[/!][/founditems][!]
[/!][/search][!]
[/!][/founditems][/search]
[/table]

[include [fldr]/inc/calendar_table.txt]

<center>
<div style="padding:50px;" class="printthis"></div>

<table border=1 cellpadding=14 cellspacing=0 style="border-collapse:collapse;">
<tr><td colspan=10>
[thisyear] Quantity Schedule for Large Water Meters (&frac34;" up) Due for Preventive Maintenance
</td></tr>
<tr><td>Month</td>
<td align=center>&frac34;"</td>
<td align=center>1"</td>
<td align=center>1&frac12;"</td>
<td align=center>2"</td>
<td align=center>3"</td>
<td align=center>4"</td>
<td align=center>6"</td>
<td align=center>8"</td>
<td align=center>Total</td>
</tr>
[loop start=1&end=12]
<tr><td>

[search table=calendar&eqbuwandata=[format .2d][index][/format]]
[founditems][m_full][/founditems][/search]


</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=0.75&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=1&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=1.5&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=2&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=3&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=4&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=6&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=8&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
<td align=center>[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqgroupdatarq=comm&eqbuwandatarq=[format .2d][index][/format]][numfound][/search]</td>
</tr>
[/loop]
<tr><td>Total</td>
<td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=0.75&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=1&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=1.5&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=2&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=3&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=4&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=6&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=8&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
</td><td align=center>
[format thousands .0f]
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqgroupdatarq=comm&nebuwandatarq=0][numfound][/search]
[/format]
</td>

</tr>

</table>
<p>
</center>


[!]===
[search table=prev_meter&eqprevdatarq=yes&eqstatusdatarq=[blank]&eqsizedatarq=0.75&eqgroupdatarq=comm&concodesort=1&concodetype=number][numfound]
<br>
[founditems]
[index] - [concode] - [buwan] - [ins_date] [age]>[term] = [status]<br>
[/founditems]

[/search]
===[/!]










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