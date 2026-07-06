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

[text]startyear=01/01/[if "[thisyear]"="[raw][thisyear][/raw]"][then][currentyear][/then][else][thisyear][/else][/if][/text]
[text]endyear=12/31/[if "[thisyear]"="[raw][thisyear][/raw]"][then][currentyear][/then][else][thisyear][/else][/if][/text]

<br>



[Math]{03/01/2023}-{03/01/2022}[/Math] 

<table border=1>
[search db=[fldr]/client/[theclient]/db/jobs.db&rnins_datedatarq=[startyear] [endyear]&ins_datetype=date&nesndatarq=[blank][!]
[/!]&netest_datedatarq=[blank]&deins_datesort=1]
[founditems]
<tr><td>[index]</td><td><a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a>
</td><td>
[lowercase][job][/lowercase] 
</td><td>
[search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math][!]
[/!]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][founditems][ins_date][/founditems][/search]
</td><td>[ins_date]</td><td>[test_date]</td><td>
[if [math]({[ins_date]}-{[search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math][!]
[/!]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][founditems][ins_date][/founditems][/search]})/365[/math]<1][then]
[math]({[ins_date]}-{[search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math][!]
[/!]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][founditems][ins_date][/founditems][/search]})[/math] days[/then][else]

[format .0f][math]({[ins_date]}-{[search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math][!]
[/!]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][founditems][ins_date][/founditems][/search]})/365[/math][/format]
years[/else][/if]
</td><td>
[search db=[fldr]/client/[theclient]/db/sizes.db&eqsizedata=[size]][founditems][term][/founditems][/search] yrs
</td><td>

[search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math][!]
[/!]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
[/!][founditems][!]
[/!][brand]	[size]	[sn]	[mtr_cond]	[!]
[/!][ins_date][!]
[/!][/founditems][!]
[/!][/search]

</td><td>[test_stat]</td><td>[last_rdg]</td><td>[jo_no]</td><td>
[math]((([qmax])+([qt]))/2)*100[/math]


</td>
[!]===========hide====
			<td>
			[search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
			[/!][founditems][!]
			[/!][sku]	[brand]	[size]	[sn]		[!]
			[/!][ins_date][!]
			[/!][/founditems][!]
			[/!][/search]
			=[ins_date] [sku]	([qmax])	([qt])	([qn])	([qmin])[sn]
			</td>
======================[/!]

</tr>

[/founditems]

[/search]
</table>

[!]====================COPIED FROM ORIGINAL @ DASHBOARD.TXT
[table name=perform&fields=seq,concode,ref_id,job,group,sku,brand,size,sn,days,installed,ins_date,qmax,qt,qmin,test_date,test_stat,result,bill,tech,status,score,p,or,nr,f,p_age,or_age,nr_age,f_age]
[search db=[fldr]/client/[theclient]/db/jobs.db&rnins_datedatarq=[startyear] [endyear]&ins_datetype=date&nesndatarq=[blank]&netest_datedatarq=[blank]&deins_datesort=1][!]
[/!][founditems][index]	[concode]	[ref_id]	[lowercase][job][/lowercase]	[search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[concode]][founditems][group][/founditems][/search]	[!]
[/!][search db=[fldr]/client/[theclient]/db/jobs.db&eqref_iddatarq=[ref_id]&lsins_datedatarq=[math date]{[ins_date]}-{00/01/0000}[/math]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
[/!][founditems][!]
[/!][sku]	[brand]	[size]	[sn]	[!]
[/!][text]installed=[ins_date][/text][!]
[/!][/founditems][!]
[/!][/search][!]
[/!][text]days=[math]{[ins_date]}-{[installed]}[/math][/text][days]	[!]
[/!][installed]	[ins_date]	[!]
[/!][format .2f][math]([qmax])*100[/math][/format]	[!]
[/!][format .2f][math]([qt])*100[/math][/format]	[!]
[/!][format .2f][math]([qmin])*100[/math][/format]	[test_date]	[test_stat]	[!]
[/!][text]B=[math][if [math]([qmax]+[qt])/2[/math]>0.98][then]1[/then][else]0[/else][/if]+[if [math]([qmax]+[qt])/2[/math]<1.02][!]
[/!][then]1[/then][else]0[/else][/if][/math][/text][!]
[/!][text]T=[math][if [math]([qmax]+[qt]+[qmin])/3[/math]>0.98][then]1[/then][else]0[/else][/if]+[if [math]([qmax]+[qt]+[qmin])/3[/math]<1.02][!]
[/!][then]1[/then][else]0[/else][/if][/math][/text][!]
[/!][text]result=[math][if [math][qmax][/math]>0.9799][then]1[/then][else]0[/else][/if]+[if [math][qmax][/math]<1.02001][then]1[/then][else]0[/else][/if]+[!]
[/!][if [math][qt][/math]>0.9799][then]1[/then][else]0[/else][/if]+[if [math][qt][/math]<1.02001][then]1[/then][else]0[/else][/if]+[!]
[/!][if [math][qmin][/math]>0.9499][then]1[/then][else]0[/else][/if]+[if [math][qmin][/math]<1.05001][then]1[/then][else]0[/else][/if][/math][/text][!]
[/!][result]	[!]
[/!][format .2f][math](([qmax]+[qt])/2)*100[/math][/format]	[!]
[/!][format .2f][math](([qmax]+[qt]+[qmin])/3)*100[/math][/format]	[text]status=[!]
[/!][if [result]=6][then]P[/then][!]
[/!][else][!]
	[/!][if [math][b]+[t][/math]=4][then]NR[/then][else][!]
	[/!][text]rate=[if [T]=1][then][format .2f][math](([qmax]+[qt]+[qmin])/3)*100[/math][/format][/then][!]
		[/!][else][format .2f][math](([qmax]+[qt])/2)*100[/math][/format][/else][/if][/text][!]
	[/!][if [rate]>102][then]OR[/then][else]F[/else][/if][!]
	[/!][/else][/if][!]
[/!][/else][/if][!]
[/!][/text][status]	[!]
[/!][text]score=[!]
[/!][if [result]=6][then][format .2f][math](([qmax]+[qt]+[qmin])/3)*100[/math][/format][/then][!]
[/!][else][!]
	[/!][if [math][b]+[t][/math]=4][then][!]
	[/!][format .2f][math]([qt])*100[/math][/format][/then][else][!]
	[/!][if [t]=1][then][format .2f][math](([qmax]+[qt]+[qmin])/3)*100[/math][/format][/then][!]
		[/!][else][format .2f][math](([qmax]+[qt])/2)*100[/math][/format][/else][/if][!]
	[/!][/else][/if][!]
[/!][/else][/if][!]
[/!][/text][score]	[!]
[/!][showif "[status]"="P"][score][/showif]	[!]
[/!][showif "[status]"="OR"][score][/showif]	[!]
[/!][showif "[status]"="NR"][score][/showif]	[!]
[/!][showif "[status]"="F"][score][/showif]	[!]
[/!][showif "[status]"="P"][math][days]/365[/math][/showif]	[!]
[/!][showif "[status]"="OR"][math][days]/365[/math][/showif]	[!]
[/!][showif "[status]"="NR"][math][days]/365[/math][/showif]	[!]
[/!][showif "[status]"="F"][math][days]/365[/math][/showif][!]
[/!]
[/founditems]
[/search]
[/table]

=================[/!]






<table cellpadding=7 cellspacing=0 border=1>







</table>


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