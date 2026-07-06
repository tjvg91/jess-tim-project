<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>

[!]=========
	<title>[thislogo][!]
	[/!][search table=page_title&eqpage_filedata=[thispage]][!]
	[/!][hideif [numfound]=0] - [founditems][page_label][/founditems][/hideif][!]
	[/!][/search][!]
	[/!]</title>
======[/!]

	[text]latest_sku=[!]
	[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&eqins_datedatarq=[blank]&deskusort=1&skutype=number&max=1][!]
	[/!][if [numfound]=0][then][!]
		[/!][search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&neins_datedatarq=[blank]&deins_datesort=1&ins_datetype=date&max=1][!]
		[/!][founditems][sku][/founditems][/search][!]
	[/!][/then][else][!]
		[/!][founditems][sku][/founditems][!]
	[/!][/else][/if][!]
	[/!][/search][!]
	[/!][/text]
	
<title>[thislogo] 

[search db=[fldr]/client/[theclient]/db/replace.db&eqskudata=[!]
[/!][if "[raw][sku][/raw]"="[sku]"][then][latest_sku][/then][else][select_sku][/else][/if][!]
[/!]]JO - [founditems][jo_no][/founditems][/search]

[!]
[if "[select_sku]"="[raw][select_sku][/raw]"][then]JO - [latest_sku][/then][else][select_sku][/else][/if]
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
	


	[hideif "[raw][q][/raw]"="[q]"]
	[text]elapsedtime1=[elapsedtime][/text]
	[!]===count result===[/!]
		[text]resulta=[math][search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]][numfound][/search][!]
		[/!]+[search db=[fldr]/client/[theclient]/db/profile.db&woaccount_namedata=[q]][numfound][/search][!]
		[/!]+[search db=[fldr]/client/[theclient]/db/replace.db&eqjo_nodata=[q]][numfound][/search][!]
		[/!]+[search db=[fldr]/client/[theclient]/db/replace.db&eqsndata=[q]&delimiters=-][numfound][/search][!]
		[/!][/math][/text]
	
		<h2>Your search for <b>"[q]"</b> found 
		[if [resulta]=0][then]no[/then][else][resulta][/else][/if] result[showif [resulta]>1]s[/showif].

		[search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]]
		[showif [numfound]=0]<a href="[thispage]?[security]&query=[q]&add_newcode=yes"><button style="font-size:14px;cursor:pointer;">[!]
		[/!]<i class="fa">&#xf067;</i> Add [Q]</button></a>[/showif]		
		[/search]

		</h2>

	[!]=======(1)=====display query concode, acct_name, job_order, sn=================[/!]
		<ol start=1> 

[!]========
		[hideif [search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]][numfound][/search]=0]
		found concode<br>
		
			[search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]]
			[founditems]
			[showif [math][numfound]+[resulta][/math]=2][redirect url=[url][thispage]?[security]&ref_id=[ref_id][/url]][/showif]
			[status] <a href="[thispage]?[security]&ref_id=[ref_id]" class="printable">[concode]</a> - [boldwords words=[q]][account_name][/boldwords]<br>
			[/founditems]
			[/search]
		[/hideif]
		[hideif [search db=[fldr]/client/[theclient]/db/profile.db&woaccount_namedata=[q]][numfound][/search]=0]found acct_name<br>
			[search db=[fldr]/client/[theclient]/db/profile.db&woaccount_namedata=[q]]
			[founditems]
			[showif [math][numfound]+[resulta][/math]=2][redirect url=[url][thispage]?[security]&ref_id=[ref_id][/url]][/showif]
			<a href="[thispage]?[security]&ref_id=[ref_id]" class="printable">[concode]</a> [account_name]<br>
			[/founditems]
			[/search]
		[/hideif]
============[/!]
		
		[if [search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]][numfound][/search]=1][then]
		[!]====if found concode=1 then redirect [REF_ID]====[/!]

			[redirect url=[url][thispage]?[security]&ref_id=[!]
			[/!][search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]][founditems][ref_id][/founditems][/search][!]
			[/!][/url]]
			
			
		[/then][else]
		[!]====else lookup account_name====[/!]
		
		[showif [search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]][numfound][/search]>1]
			[search db=[fldr]/client/[theclient]/db/profile.db&eqconcodedata=[q]]
			[founditems]
			<li> <a href="[thispage]?[security]&ref_id=[ref_id]" class="printable">[concode]</a> [account_name]<p>
			[/founditems]
			[/search]
		
		[/showif]
		
			[search db=[fldr]/client/[theclient]/db/profile.db&woaccount_namedata=[q]]
			<table cellpadding=2 cellspacing=0 border=0>
			[founditems]
			[!]---OFF--[showif [math][numfound]+[resulta][/math]=2][redirect url=[url][thispage]?[security]&ref_id=[ref_id][/url]][/showif]----[/!]
			<tr><td>[index])</td><td>
			<a href="[thispage]?[security]&ref_id=[ref_id]" class="printable">[concode]</a></td>
			<td>[account_name]</td></tr>
			<tr><td colspan=2>&nbsp;</td><td>[address]</td></tr>
			
			<tr><td colspan=2>&nbsp;</td><td>
			[search db=[fldr]/client/[theclient]/db/replace.db&eqref_iddatarq=[ref_id]&nesndata=[blank]&deins_datesort=1&ins_datetype=date&max=1]
			[founditems][brand]-[sn] ([size]") ([ins_date])[/founditems][/search]
			</td></tr>
			
			
			[/founditems]
			</table>
			[/search]
		
		[/else][/if]
		
		
		[hideif [search db=[fldr]/client/[theclient]/db/replace.db&eqsndata=[q]&delimiters=-][numfound][/search]=0]found SN<br>
			[search db=[fldr]/client/[theclient]/db/replace.db&eqsndata=[q]&snsumm=t]
		
			[showif [numfound]=1][founditems]
			[redirect url=[url]meter_sn.tpl?[security]&sn=[sn][/url]]
			[/founditems][/showif]
			
			
					
			[!]=============delete?=================
					[showif [math][numfound]+[resulta][/math]=2]
					<a href="meter_sn.tpl?[security]&sn=[sn]">redirect</a><br>[/showif]
					[founditems]
					<li> <a href="[thispage]?[security]&ref_id=[ref_id]" class="printable">[concode]</a> - 
					<a href="mssd_job.tpl?[security]&sku=[sku]" class="printable">JO# [jo_no]</a> - [brand] 
					#<a href="meter_sn.tpl?[security]&sn=[sn]" class="printable">[sn]</a><br>
					[/founditems]
			======================================[/!]
			[/search]		
		[/hideif]
				
		
		
		[hideif [search db=[fldr]/client/[theclient]/db/replace.db&eqjo_nodata=[q]][numfound][/search]=0]
		[!]===found job order<br>===[/!]
			[search db=[fldr]/client/[theclient]/db/replace.db&eqjo_nodata=[q]]
			[!]======
			[showif [math][numfound]+[resulta][/math]=2]<a href="mssd_job.tpl?[security]&sku=[sku]" class="printable">redirect</a><br>[/showif]
			======[/!]
			
			[founditems]
			<li> Account Code [concode] - <a href="mssd.tpl?[security]&ref_id=[ref_id]&sku=[sku]&select_sku=[sku]" class="printable">JO# [jo_no]</a>
			[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][founditems]
			[account_name]
			[/founditems][/search]
			<p>
			[/founditems]
			[/search]
		[/hideif]


		</ol>
	
	<i class="fa">&#xf017;</i> &nbsp; [math]([elapsedtime]-[elapsedtime1])/60[/math] seconds
	
	
	
	[/hideif]		
		
	[!]=======(2)=====display PROFILE=================[/!]
	
	[hideif "[raw][ref_id][/raw]"="[ref_id]"]
	
	[include [fldr]/inc/mssd/01_job_order.txt]
	
	
	
	[/hideif]
	

	[showif "[add_newcode]"="yes"]
	[text]next_refid=[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]][math][max field=ref_id]+1[/math][/search][/text]
	[append db=[fldr]/client/[theclient]/db/profile.db]ref_id=[next_refid]&concode=[query][/append]
	[redirect url=[url]meter_new.tpl?[security]&ref_id=[next_refid]&add_concode=yes[/url]]
	[/showif]


	[!]============content ends===================[/!]
	
	</div>


[!]=====action begins====[/!]

<div class="noprint">

[showif "[edit_profile]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:700px;padding-left:20px;padding-right:20px;" class="modal_bg">
	<div style="overflow-x:auto;">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Edit Profile ID [ref_id] [search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][founditems]
		Concode: [concode][/founditems][/search] </td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&ref_id=[ref_id]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr>
		<tr><td colspan=2 style="padding:10px;" class="top">
	
	[!]===========profile_start==========[/!]
	[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
	<table border=1>
	<form method="post" action="[thispage]?[security]&ref_id=[ref_id]&sku=[sku]&save_meter_profile=yes">
	[founditems]
	<tr><td valign=top width=110>Account / ConCode</td><td>:</td><td>
		[hideif "[subaction]"="editconcode"]
	<a href="[thispage]?[security]&ref_id=[ref_id]&edit_profile=yes&subaction=editconcode" class="printable">[concode]</a>
	[/hideif]
	[showif "[subaction]"="editconcode"]
	<input type="text" name="concode" value="[concode]">
	[/showif]
	
	</td></tr>
	<tr><td valign=top width=110>Account Name</td><td>:</td><td><input type="text" name="account_name" value="[account_name]" size=70></td></tr>
	<tr><td>Address</td><td>:</td><td><input type="text" value="[address]" name="address" size=70></td></tr>
	<tr><td>Area</td><td>:</td><td>
	<input type="text" value="[area]" name="thisarea" list="area1">
	[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]&areasumm=t]
	<datalist id="area1">
	[founditems][!]
	[/!]<option>[area]</option>[!]
	[/!][/founditems]
	</datalist>
	[/search]
	</td></tr>
		<tr><td>Status</td><td>:</td><td> 
	<input list="status" type="text" name="thisstatus" value="[status]" placeholder="Closed,Downsized...">
	[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]&statussumm=t]
	<datalist id="status">
	[founditems][!]
	[/!]<option>[status]</option>[!]
	[/!][/founditems]
	</datalist>
	[/search]
	<input type="text" value="[stat_date]" name="stat_date" id="datepicker" placeholder="Date of Status Effect" autocomplete="off">
	</td></tr>
		<tr><td>Group Class</td><td>:</td><td>
	<input list="group" type="text" value="[group]" name="thisgroup">
	[search db=[fldr]/client/[theclient]/db/profile.db&neref_iddata=[blank]&groupsumm=t]
	<datalist id="group">
	[founditems][!]
	[/!]<option>[group]</option>[!]
	[/!][/founditems]
	</datalist>
	[/search]	
	
	<small> PROD, COMM, DMA, HYDRANT</small>
	</td></tr>
		<tr><td>
		Acct No. / Zone
		[!]--------[if "[group]"="comm"][then]Acct No.[/then][else]Zone #[/else][/if]------[/!]
		
		</td><td>:</td><td><input type="text" value="[acct_no]" name="acct_no"></td></tr>
	<tr><td>Tel No </td><td>:</td><td><input type="text" value="[tel_no]" name="tel_no" size=40></td></tr>
	<tr><td>Contact Person </td><td>:</td><td><input type="text" value="[contact]" name="thiscontact" size=40></td></tr>
	<tr><td>Latitude </td><td>:</td><td><input type="text" autocomplete="off" value="[lat]" name="lat"></td></tr>
	<tr><td>Longitude </td><td>:</td><td><input type="text" autocomplete="off" value="[long]" name="long"></td></tr>

	[/founditems]
	<tr><td colspan=3><button style="cursor:pointer;">Update</button></td></tr>
	</table>
	[/search]
	[!]===========profile_end============[/!]
		</td></tr></table>
	</div>
	</div>
	</div>
	</center>
	</div>
[/showif]



[showif "[save_meter_profile]"="yes"]
[flushcache] 
[flushdatabases]
[replace db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]][!]
[/!]group=[thisgroup]&area=[thisarea][!]
[/!][hideif "[raw][concode][/raw]"="[concode]"]&concode=[concode][/hideif][!]
[/!]&acct_no=[acct_no]&status=[thisstatus]&stat_date=[stat_date][!]
[/!]&lat=[lat]&long=[long][!]
[/!]&account_name=[url][account_name][/url]&address=[url][address][/url][!]
[/!]&tel_no=[tel_no]&contact=[thiscontact][!]
[/!][/replace]
[redirect url=[url][thispage]?[security]&ref_id=[ref_id]&sku=[sku][/url]]
[/showif]



</div>
[!]=====action ends====[/!]





</div></center>
</div>




<div style="padding: 25px;" class="noprint">[!]=spacer=[/!]</div>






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