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


<table border=1><tr><td valign=top>

	[search db=[fldr]/client/[theclient]/db/profile.db&eqaccount_namedata=[blank]&ref_idsort=1&ref_idtype=number]
	<table border=1 cellpadding=7 cellspacing=0>
	<tr><th>index</th><th>REF_ID</th><th colspan=2>
	NEW Concode[showif [numfound]>1]s[/showif]
	</th></tr>
	[founditems]
	<tr><td>[index]</td><td>[ref_id]</td><td>
	<a href="[thispage]?[security]&ref_id=[ref_id]&add_concode=yes" class="printable">[concode]</a>
	</td><td>
	
	
	[if "[thisref_id]"="[ref_id]"][then]ok[/then][else]
	<a href="[thispage]?[security]&ref_id=[ref_id]&thisaction=remove"><button>Remove</button></a>
	[/else][/if]
	
	</td></tr>
	[/founditems]
	</table>
	[/search]
	
	[showif "[thisaction]"="remove"]
	[delete db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
	[redirect url=[url][thispage]?[security][/url]]
	[/showif]

</td><td valign=top>
	ADD Account<br>
	[showif "[add_concode]"="yes"]
	[!]======================ADD CONCDOE STARTS========[/!]
	<b>*</b> Required
	<table border=0 cellpadding=4 cellspacing=0>
	
	<form method="posT" action="[thispage]?[security]&ref_id=[ref_id]&subaction=transmit&thisref_id=[ref_id]">
	
		<tr><td>Ref ID</td><td><input type="hidden" name="ref_id" value="[ref_id]">[ref_id]</td></tr>
		[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
		[founditems]
		<tr><td>Concode</td><td><input autocomplete="off" name="concode" value="[concode]">[concode]</td></tr>
		[/founditems]
		[/search]
		
		<tr><td>Acct No*</td><td><input autocomplete="off" name="acct_no" value="" required></td></tr>
		<tr><td>Group*</td><td>
		<select name="grouping" Required>
		<option value=""></option>
		<option value="comm">Commercial</option>
		<option value="prod">Production</option>
		</select>
		</td></tr>
		<tr><td>Account Name*</td><td><input name="account_name" value="" size=50 required autocapitalize="characters" style="text-transform: uppercase;"></td></tr>
		<tr><td>Address*</td><td><input name="address" value="" required size=50></td></tr>
		<tr><td>Area</td><td>
		<input list="areas" autocomplete=off name="area" value="" required size=50>
		<datalist id="areas">
		[search db=[fldr]/client/[theclient]/db/profile.db&neareadata=[blank]&areasumm=t&areasort=1]
		[founditems]
		<option>[area]</option>
		[/founditems]
		[/search]
		</datalist>
		</td></tr>
		<tr><td>Latitude</td><td><input type=text autocomplete="off" name="lat" value="" class="select"> 
		&nbsp; <a href="https://gis.mcwater.services/arcgis/apps/webappviewer/index.html?id=b4d095e09a1443cda42158ab12412602&find=[concode]" class="printable" target="arcgis">ArcGis</a>
		</td></tr>
		<tr><td>Longitude</td><td><input type=text autocomplete="off" name="long" value="" class="select"></td></tr>
		<tr><td>Contact</td><td><input type=text name="contact" value="" size=50></td></tr>
		<tr><td>Tel No</td><td><input name="tel_no" value="" size=50></td></tr>




	<tr><td>Brand*</td><td>
	
	

	<select name="brand">
	<option value=""></option>
	[search db=[fldr]/client/[theclient]/db/brands.db&nerefdata=[blank]&brandsort=1]
	[founditems]
	<option value="[brand]"[showif "[brand]"="[thisbrand]"] selected[/showif]>[brand_name]</option>
	[/founditems][/search]
	</select>


	
	</td></tr>
	<tr><td>Size*</td><td>
	<select name="dako" required>
	<option value=""></option>
	[text]thesize=[size][/text]
	[search db=[fldr]/client/[theclient]/db/sizes.db&nesizedata=0.5&sizesort=1&sizetype=number]
	[founditems]
	<option value="[size]"[showif "[size]"="[thesize]"] selected[/showif]>[sign]"</option>
	[/founditems][/search]
	</select>"&#216;</td></tr>
	<tr><td>Serial No.*</td><td>
	<input type=text list="sn" name="sn" value="" required>

	<datalist id="sn">
	[search db=[fldr]/client/[theclient]/db/jobs.db&neskudata=[blank]&snsumm=t&snsort=1]
	[founditems]
	<option>[sn]</option>
	[/founditems]
	[/search]
	</datalist>
	</td></tr>
	<tr><td>Condition*</td><td>
	<select name="mtr_cond" required>
	<option></option>
	<option value="rec">Reconditioned</option>
	<option value="new">Brand New</option>
	</select>
	</td></tr>
	<tr><td>Install Date*</td><td><input type=text autocomplete="off" name="ins_date" value="" required id="datepicker">
	</td></tr>


	</table>
	<button style="cursor:pointer;">Save</button>
	
	</form>
	[!]======================ADD CONCODE ENDS==========[/!]
	[/showif]


	[showif "[subaction]"="transmit"]
	[text]next_sku=[!]
	[/!][search db=[fldr]/client/[theclient]/db/replace.db&neskudata=[blank]][math][max field=sku]+1[/math][/search][!]
	[/!][/text]

	[replace db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]&group=[grouping]&acct_no=[acct_no]&area=[area][!]
	[/!]&account_name=[uppercase][url][account_name][/url][/uppercase]&address=[url][address][/url]&tel_no=[tel_no]&contact=[contact][!]
	[/!]&lat=[lat]&long=[long][/replace]
	
	[append db=[fldr]/client/[theclient]/db/replace.db]sku=[next_sku][!]
	[/!]&ref_id=[ref_id]&concode=[concode]&brand=[brand]&size=[dako]&sn=[sn]&mtr_cond=[mtr_cond]&ins_date=[ins_date][/append]
	
	[append db=[fldr]/client/[theclient]/db/tested.db]sku=[next_sku]&ref_id=[ref_id][/append]
	
	[append db=[fldr]/client/[theclient]/db/acct_name.db]sku=[next_sku]&account_name=[uppercase][url][account_name][/url][/uppercase][/append]
	<h1>ok na</h1>
	
	<table cellpadding=7>
	<tr><td>Group</td><td>[grouping]</td></tr>
	<tr><td>Concode</td><td>[concode]</td></tr>
	<tr><td>Account No </td><td>[acct_no]</td></tr>
	<tr><td>Account Name</td><td>[account_name]</td></tr>
	<tr><td>Address</td><td>[address]</td></tr>
	<tr><td>Area</td><td>[area]</td></tr>
	<tr><td>Tel # </td><td>[tel_no]</td></tr>
	<tr><td>Contact Person</td><td>[contact]</td></tr>
	<tr><td>Coordinates</td><td>[lat],[long]</td></tr>
	<tr><td>SKU</td><td>[next_sku]</td></tr>
	<tr><td>Brand </td><td>[brand]</td></tr>
	<tr><td>Size</td><td>[dako]"</td></tr>
	<tr><td>SN</td><td>[sn]</td></tr>
	<tr><td>Date Installed</td><td>[ins_date]</td></tr>
	</table>
	
	
	
	
	
	[if [search db=[fldr]/client/[theclient]/db/profile.db&eqaccount_namedata=[blank]][numfound][/search]=0][then]
		<a href="mssd.tpl?[security]&ref_id=[ref_id]"><button style="cursor:pointer;">Ok</button></a>
	[/then][else]
		<a href="mssd.tpl?[security]&ref_id=[ref_id]" class="printable">[concode]</a> has been created. 
		<a href="[thispage]?[security]"><button style="cursor:pointer;">Ok</button></a>
	[/else][/if]
	[/showif]

</td></tr></table>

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