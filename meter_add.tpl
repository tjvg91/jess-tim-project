<!HAS_WEBDNA_TAGS>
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
	<h1><span class='fa'>&#xf0fe;</span> Add Non-Commercial Meter [concode]</h1>
[if "[transmit]"="yes"][then]


[text]next_ref_id=[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]][math][max field=ref_id]+1[/math][/search][/text]

[append db=[fldr]/client/[theclient]/db/profile.db][!]
[/!]ref_id=[next_ref_id]&concode=[concode]&group=[grouping]&acct_no=[acct_no][!]
[/!]&account_name=[uppercase][account_name][/uppercase]&address=[uppercase][address][/uppercase][!]
[/!]&long=[long]&lat=[lat][!]
[/!][/append]

[append db=[fldr]/client/[theclient]/db/replace.db][!]
[/!]sku=[search db=[fldr]/client/[theclient]/db/replace.db&neskudata=[blank]][math][max field=sku]+1[/math][/search][!]
[/!]&mtr_cond=[mtr_cond]&ref_id=[next_ref_id]&concode=[concode]&brand=[brand]&size=[dako]&sn=[sn]&ins_date=[ins_date][!]
[/!][/append]

<a href="mssd.tpl?[security]&[security]&ref_id=[next_ref_id]">Done REF=[next_ref_id] ([concode])</a>


[/then][else]

	<form method="post" action="[thispage]?[security]&transmit=yes">
	<table border=1>
	<tr><td>Concode</td><td><input type="text" name="concode" value="" maxlength="6"> 6-CHARACTER</td></tr>
	[!]<tr><td>JO No.</td><td><input type="text" name="jo_no" value=""></td></tr>[/!]
	<tr><td>Area / Acct No*</td><td><input type="text" name="acct_no" value=""></td></tr>
	<tr><td>Group*</td><td>
	<select name="grouping" required>
	<option value=""></option>
	<option value="comm">Commercial</option>
	<option value="prod">Production</option>
	<option value="hyd">Hydrant</option>
	<option value="supp">Supplier</option>
	</select>
	</td></tr>
	<tr><td>Account Name*</td><td><input type="text" name="account_name" value="" size=50></td></tr>
	<tr><td>Address*</td><td><input type="text" name="address" value="" size=50></td></tr>
	<tr><td>Latitude</td><td><input type="text" name="lat" value=""></td></tr>
	<tr><td>Longitude</td><td><input type="text" name="long" value=""></td></tr>

	<tr><td>Brand*</td><td>
	
	
	
	
		<select name="brand" required>
		<option value=""></option>
		[search db=[fldr]/client/[theclient]/db/brands.db&nerefdata=[blank]&brandsort=1]
		[founditems]
		<option value="[brand]">[brand_name]</option>
		[/founditems]
		[/search]
		</select>
	

	</td></tr>
	
	<tr><td>Size*</td><td>
	<select name="dako" required>
	<option value=""></option>
	[search db=[fldr]/client/[theclient]/db/sizes.db&nesizedata=0.5&sizesort=1&sizetype=number]
	[founditems]
	<option value="[size]">[sign]"</option>
	[/founditems][/search]
	</select>"Ø</td></tr>
	<tr><td>Serial No.*</td><td>
	<input type=text list="sn" name="sn" value="" required>
	<datalist id="sn">
	[search db=[fldr]/client/[theclient]/db/replace.db&nesndata=[blank]&snsumm=t&snsort=1]
	[founditems]
	<option>[sn]</option>
	[/founditems]
	[/search]

	</datalist>
		</td></tr>
	
	<tr><td>Meter Condition</td><td>
	<select name="mtr_cond">
	<option></option>
	<option value="new">Brand New</option>
	<option value="rec">Reconditioned</option>
	</select>
	</td></tr>
	
	
	<tr><td>Install Date*</td><td><input type="text" name="ins_date" value="" id="datepicker">
	
	</td></tr>
	
	</table>
	<button>Save</button>
	</form>
[/else][/if]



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