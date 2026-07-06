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
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	<div class="scrollbar">
	[!]============content starts=================[/!]



<div style="padding:10px 0px;" class="printthis"></div>

	[!]sn=<a href="[thispage]?[security]&sn=[sn]">[sn]</a>[/!]
	

	
	[if "[sn]"="[raw][sn][/raw]"][then]
		

[!]===


[search db=[fldr]/client/[theclient]/db/replace.db&nesndatarq=[blank]&eqsizedatarq=0.75&snsumm=t&snsort=1]
<table border=1 bgcolor=red>
[founditems]
<tr><td>
[index]	[concode]	[brand]	[sn]	[size]	</td><td>
[ins_date]=
[search db=[fldr]/client/[theclient]/db/replace.db&eqconcodedata=[concode]]
[founditems]

[/founditems]
[/search]
</td><td>

[search db=[fldr]/client/[theclient]/db/replace.db&eqsndata=[sn]&deins_datesort=1&ins_datetype=date]
[founditems]


	[search db=[fldr]/client/[theclient]/db/replace.db&eqconcodedatarq=[concode]&nesndatarq=[blank]&ins_datesort=1&ins_datetype=date]
	[founditems]
	[ins_date] - [sn]<br>
	[/founditems]
	[/search]

[/founditems]
[/search]


		
</td><td>
			
			
			[search db=[fldr]/client/[theclient]/db/replace.db&eqsndata=[sn]&deins_datesort=1&ins_datetype=date&max=1][!]
			[/!][founditems][ins_date]-[concode]-[sn] = 
			
			[search db=[fldr]/client/[theclient]/db/replace.db&eqconcodedatarq=[concode]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
			[/!][founditems][ins_date]-[concode]-[sn][/founditems][/search]
				[if "[sn]"="[search db=[fldr]/client/[theclient]/db/replace.db&eqconcodedatarq=[concode]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
				[/!][founditems][sn][/founditems][/search]"][then][!]
				[/!][concode]
				
				
				[/then][else]none[!]
				[/!][/else][/if][!]
			[/!][/founditems][/search]
</td></tr>
[/founditems]
</table>
[/search]
===[/!]



<center>

<a href="meter_sample.tpl?[security]">Sample Meters</a>
<table border=1 cellpadding=7 cellspacing=0 style="border-collapse:collapse;">
<thead>

<tr><td colspan=5>
Inactive Serial No. 


[search db=[fldr]/client/[theclient]/db/sizes.db&nesizedata=.5&sizesort=1&sizetype=number]
<select onChange="location=this.options[this.selectedIndex].value" class="noprint">
<option></option>
[founditems]
<option value="[thispage]?[security]&thesize=[size]"[showif [thesize]=[size]] selected[/showif]>[sign] - inch</option>
[/founditems]
</select>
[/search]

[hideif "[thesize]"="[raw][thesize][/raw]"]

[search db=[fldr]/client/[theclient]/db/brands.db&nerefdata=[blank]&brandsort=1]
<select onChange="location=this.options[this.selectedIndex].value" class="noprint">
<option></option>
[founditems]
<option value="[thispage]?[security]&thesize=[thesize]&thebrand=[brand]"[showif "[thebrand]"="[brand]"] selected[/showif]>[brand_name]</option>
[/founditems]
</select>
[/search]

[/hideif]





[table name=inactive_sn&fields=seq,brand,sn,size,ins_date,remove,last_rdg,concode,status][!]
[/!][search db=[fldr]/client/[theclient]/db/replace.db&nesndatarq=[blank]&eqsizedatarq=[thesize][hideif "[thebrand]"="[raw][thebrand][/raw]"]&eqbranddatarq=[thebrand][/hideif]&snsumm=t&snsort=1][founditems]
[index]	[brand]	[sn]	[size]	[!]
			[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqsndata=[sn]&deins_datesort=1&ins_datetype=date&max=1][!]
			[/!][founditems][ins_date]	[search db=[fldr]/client/[theclient]/db/replace.db&eqconcodedatarq=[concode]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
			[/!][founditems][ins_date]	[last_rdg]	[concode][/founditems][/search]	[!]
			
			[/!][if "[sn]"="[search db=[fldr]/client/[theclient]/db/replace.db&eqconcodedatarq=[concode]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
				[/!][founditems][sn][/founditems][/search]"][then][!]
				[/!]x[/then][else]none[!]
				[/!][/else][/if][!]
			[/!][/founditems][/search][!]
[/!][/founditems][!]
[/!][/search]
[/table]



<span class="printthis">for [search db=[fldr]/client/[theclient]/db/sizes.db&eqsizedata=[thesize]][founditems][sign][/founditems][/search]-inch water meter</span>

[search table=inactive_sn&eqstatusdata=none&snsort=1]

&nbsp; (found [numfound] items)

</td></tr>


<tr><td>&nbsp;</td><td>Brand - size</td><td>Serial No.</td><td>Install Date</td>
[!]=<td>Removed Date</td><td>Last Rdg</td>=[/!]
<td>Retrieved from</td></tr>
</thead>

[founditems]
<tr><td>[index]</td><td>[brand] - [size]</td><td><a href="[thispage]?[security]&sn=[sn]" class="printable">[sn]</a></td>
<td align=center>[ins_date]</td>

[!]=<td align=center>[remove]</td><td align=center>[last_rdg]</td>=[/!]

<td>

[search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[concode]][founditems]
[account_name]<br>[address]
[/founditems][/search]
</td></tr>
[/founditems]
[/search]
<tr><td colspan=5 align=center>End of list</td></tr>
</table>
</center>


	[/then][else]
		
		[include [fldr]/inc/mssd/serial.txt]
		
	[/else][/if]
	
	



<div style="padding-top:40px;"></div>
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