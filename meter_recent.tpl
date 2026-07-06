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



[table name=recent&fields=ref_id,concode,sku,buwan,tuig,ins_date,size,brand,sn,long,lat]
[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]][founditems]
[ref_id]	[concode]	[!]
[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&eqjo_nodatarq=[blank]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
[/!][founditems][sku]	[format days_to_date %m][math]{[ins_date]}[/math][/format]	[!]
[/!][format days_to_date %Y][math]{[ins_date]}[/math][/format]	[ins_date]	[size]	[brand]	[sn][!]
[/!][/founditems][!]
[/!][/search]	[long]	[lat][!]
[/!][/founditems][!]
[/!][/search]
[/table]



[table name=calend&fields=thismonth,buwan,bulan]
01	JAN	January
02	FEB	February
03	MAR	March
04	APR	April
05	MAY	May
06	JUN	June
07	JUL	July
08	AUG	August
09	SEP	September
10	OCT	October
11	NOV	November
12	DEC	December
[/table]



[text]thisyear=[format days_to_date %Y][math]{[date]}[/math][/format][/text]
[text]thismonth=[format days_to_date %m][math]{[date]}[/math][/format][/text]


<h1>Newly Added Accounts</h1>


[showif "[themonth]"=[raw]"[themonth]"[/raw]][text]themonth=[thismonth][/text][/showif]


<form action="[thispage]?[security]&open_recent=yes" method="post">

[showif "[getyear]"="[raw][getyear][/raw]"][text]getmonth=[thismonth][/text][/showif]

<select name="getmonth">
<option value=""></option>
[search table=calend&nethismonthdata=[blank]&thismonthsort=1&thismonthtype=number][founditems]
<option value="[thismonth]"[showif [thismonth]=[getmonth]] selected[/showif]>[bulan]</option>[/founditems]
[/search] 
</select>


[showif "[getyear]"="[raw][getyear][/raw]"][text]getyear=[thisyear][/text][/showif]

<select name="getyear">
<option value="[math][thisyear]-1[/math]"[showif [math][thisyear]-1[/math]=[getyear]] selected[/showif]>[math][thisyear]-1[/math]</option>
<option value="[thisyear]"[showif "[getyear]"="[thisyear]"] selected[/showif]>[thisyear]</option>
<option value="[math][thisyear]+1[/math]"[showif [math][thisyear]+1[/math]=[getyear]] selected[/showif]>[math][thisyear]+1[/math]</option>
</select>

<input type="submit" value="Go">
</form>



<table cellpadding=7 cellspacing=0 border=1>

[search db=[fldr]/client/[theclient]/db/profile.db&eqaccount_namedata=[blank]&concodesort=1]
[founditems]
<tr><td class="fa">&#xf006;</td><td>
<a href="search.tpl?ref_id=[ref_id]&Concode=[concode]&action=ADD">[Concode]</a></td>
<td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td>
</tr>
[/founditems]
[/search]






	[search table=recent&eqtuigdatarq=[getyear]&eqbuwandatarq=[getmonth]&ins_datesort=1&sizetype=date]
	[founditems]
	<tr><td align=center>[index]</td><td><a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a></td>
	
	
	[search db=[fldr]/client/[theclient]/db/profile.db&eqRef_idData=[ref_id]][founditems]
		<td>[account_name]</td><td align=center>
		[getchars start=1&end=[math][findstring source=[acct_no]&find=-]-1[/math]][acct_no][/getchars]
		</td><td>
		[showif [math][showif [countchars][lat][/countchars]>0]1[/showif][!]
		[/!][showif [countchars][long][/countchars]>0]+1[/showif][/math]=2]
		<span class='fa thumbnail'>&#xf041;</span>
		[/showif]
		</td>
	[/founditems][/search]
	
	
	<td>[ins_date]</td><td>[brand]</td><td align=center>[size]"</td><td align=center>
	<a href="meter_sn.tpl?[security]&sn=[sn]" class="printable">[sn]</a>
	</td><td align=center>
		[search db=[fldr]/client/[theclient]/db/replace.db&eqskudata=[sku]]
		[founditems][mtr_cond][/founditems][/search]
		
	</td></tr>
	[/founditems]
	<tr><td colspan=10>
	[numfound] entries</td></tr>
	[/search]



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