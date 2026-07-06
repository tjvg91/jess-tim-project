<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>


<title>MSSD - Testing Sheet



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
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;" class="nav_tab">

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

<style>
.tester_pad {
  display: flex;
}
.test_mini{display:none;}
.left-column {
  order: 2;
  width: 70%;
  padding: 0px 10px;
}
.right-column {
  order: 1;
  width: 30%;
  padding: 0px 10px;
}
@media (max-width: 600px) {
  .tester_pad {
    flex-direction: column;
  }
  .left-column,
  .right-column {
    order: initial;width:95%;
  }
  .test_mini{display:inline;}
  .test_paper{display:none;}
}
</style>

<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	<div class="scrollbar">
	[!]============content starts=======inner_width=736==========[/!]

[table name=testers&fields=emp_id]
1624
833
845
1619
1608
487
778
886
519
906
1339
952
966
1614
773
1004
1014
1623
1668
1372
781
[/table]
[table name=all_testers&fields=emp_id,surname,first_name]
[search table=testers&neemp_iddata=[blank]][founditems][!]
[/!][emp_id]	[search db=[fldr]/client/[theclient]/db/employees.db&eqemp_iddata=[emp_id]][founditems][surname]	[first_name][/founditems][/search]
[/founditems][/search][/table]
[table name=all_tester_files&fields=tester_file][listfiles path=[fldr]/client/[theclient]/testing]
[filename]
[/listfiles][/table]

<div class="noprint nav_desktop">
	Local Policy:
	[search db=[fldr]/client/[theclient]/role_local.db&equiddata=[myuid]]
		[if [numfound]=0][then]No file DB yet[/then][else]
		[text]emp_id=[founditems][emp_id][/founditems][/text]
		[/else][/if]
	[/search]
</div>

[!]============================================================
login, role as custom shows (a) Testing pad, otherwise (b) TABBED
(a) testing pad: mobile & desktop version
	- 
(b)

valid testers found in table

============================================================[/!]

[if "[role]"="custom"][then]
	<p class="noprint nav_desktop">Tester</p>


	<div class="nav_tab noprint">
		<table><tr><td valign=top class="noprint">
		Archives / My Files<br>
		(client/testing/year/idno/idno_year_month_date_page)<BR>
		[include [fldr]/inc/mssd/test_custom_user.txt]
		</td><td valign=top>
		[include [fldr]/inc/mssd/test_print.txt]
		</td></tr></table>
	</div>

	<div class="nav_mobile noprint">
	[showif "[testertab]"="[raw][testertab][/raw]"][text]testertab=directory[/text][/showif]
	
	<table width=100% cellpadding=7 cellspacing=0>
	<tr><td width=10% align=center valign=center[!]
	[/!] class="[if "[testertab]"="test_pad"][then]left top right[/then][else]bottom[/else][/if]">
	
	<img src="[fldr]/id_photo/[!]
	[/!][if [search table=id_photo&neseqdata=[blank]][numfound][/search]=0][then][!]
	[/!][search db=[fldr]/data/uid.db&equiddata=[uid]][founditems][!]
	[/!][if [countchars][sex][/countchars]=0][then]noavatar.jpg[/then][else][!]
	[/!][if "[sex]"="f"][then]female.png[/then][else]male.png[/else][/if][/else][/if][!]
	[/!][/founditems][/search][!]
	[/!][/then][else][!]
	[/!][search table=id_photo&neseqdata=[blank]&max=1][founditems][photo][/founditems][/search][!]
	[/!][/else][/if]" width=50 height=50 border=0 style="border:1px solid #999;vertical-align: middle;border-radius:50%;">

	</td><td width=45%[showif "[testertab]"="create"] class="left top right"[/showif][hideif "[testertab]"="create"] class="bottom"[/hideif]>
	<a href="[thispage]?[security]&testertab=create"><button style="width:100%;padding:10px;font-size:16px;  [!]
	[/!]white-space: nowrap; overflow: hidden;text-overflow: clip;">Create Test Sheet</button></a>
	</td><td width=45%[showif "[testertab]"="directory"] class="left top right"[/showif][hideif "[testertab]"="directory"] class="bottom"[/hideif]>
	<a href="[thispage]?[security]&testertab=directory"><button style="width:100%;padding:10px;font-size:16px;">Directory</button></a>
	</td></tr>
	<tr><td colspan=3 class="left right bottom">
	
	[showif "[testertab]"="create"]
	Create New Test Sheet
	[include [fldr]/inc/mssd/test_new_batch12.txt]
	[/showif]
	
	[showif "[testertab]"="directory"]
		<div style="height:400px;">
		[currentyear] Monthly Testing Sheets:<br>
		[search db=[fldr]/client/[theclient]/testing/[currentyear]/[emp_id].db&netest_datedata=[blank]]
		<table border=1 width=100%>
		<tr><th>Test Date</th><th>Page</th><th>File</th><th>Flows</th><th>Remarks</th></tr>
		[founditems]
		<tr><td>[test_date]</td><td align=center>[pahina]</td>
		<td>

		
		<a href="[thispage]?[security]&testertab=test_pad&test_file=[test_file]">[test_file]</a>
		
		<a href="[thispage]?[security]&testertab=[testertab]&deletetestsheet=yes&this_test_file=[test_file]" style="color:red;">Delete</a>
		</td><td>[test_type]</td><td>[test_label]</td></tr>
		
		[/founditems]
		</table>
		[/search]
		</div>
		
		
		[!]==========modal delete=====[/!]
		[showif "[deletetestsheet]"="yes"]
					<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
					[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
					<center>
					<div style="max-width:90%;">
					 <div style="width:90%;padding-left:20px;padding-right:20px;" class="modal_bg">
					 <div style="overflow-x:auto;">
						<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
						Warning</td><td align=right>
						<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&testertab=[testertab]" [!]
						[/!]style="text-decoration:none;" class="printable">&times;</a></span>
						</td></tr>
						<tr><td colspan=2 style="padding:10px;" class="top">
						<h1>Are you sure?</h1>
						<div style="height:100px;">
						<h1>
						<a href="[thispage]?[security]&testertab=[testertab]&forcedeletetestsheet=yes&this_test_file=[this_test_file]">YES</a>
						<a href="[thispage]?[security]&testertab=[testertab]">No</a>
						</h1>
						</div>
						</td></tr></table>
					</div>
					</div>
					</div>
					</center>
					</div>
		[/showif]
		[!]==========modal delete=====[/!]
	[/showif]
	
	[showif "[testertab]"="test_pad"]
	[include [fldr]/inc/mssd/test_mobile.txt]
	[/showif]
	</td></tr>
	</table>
	
	
	
	
	[!]
	
	[/!]
	


	</div>
	
	<div class="printthis">
	[include [fldr]/inc/mssd/test_print.txt]
	</div>
	



[/then][else]
<p class="noprint">Admin</p>
[include [fldr]/inc/mssd/test_author.txt]
[/else][/if]

[!]==================functions===============[/!]

[showif "[forcedeletetestsheet]"="yes"]
[delete db=[fldr]/client/[theclient]/testing/[currentyear]/[emp_id].db&eqtest_filedata=[this_test_file]]
[deletefile file=[fldr]/client/[theclient]/testing/[currentyear]/[emp_id]/[this_test_file].db]
[flushcache][flushdatabases]
[redirect url=[url][thispage]?[security]&testertab=[testertab][/url]]
[/showif]

[showif "[batch_save]"="yes"]

<h1>Saving</h1>
db=[fldr]/client/[theclient]/testing/[currentyear]/[emp_id]/[test_file].db
[search db=[fldr]/client/[theclient]/testing/[currentyear]/[emp_id]/[test_file].db&nelinedata=blank&linesort=1&linetype=number]
[numfound] items<br>
[replacefounditems][!]
[/!]sn=[interpret][sn_[line]][/interpret][!]
[/!]&brand=[interpret][brand_[line]][/interpret][!]
[/!]&size=[interpret][size_[line]][/interpret][!]
[/!]&concode=[interpret][concode_[line]][/interpret][!]
[/!]&qmax1=[interpret][qmax1_[line]][/interpret][!]
[/!]&qt1=[interpret][qt1_[line]][/interpret][!]
[/!]&qmin1=[interpret][qmin1_[line]][/interpret][!]
[/!]&qmax2=[interpret][qmax2_[line]][/interpret][!]
[/!]&qt2=[interpret][qt2_[line]][/interpret][!]
[/!]&qmin2=[interpret][qmin2_[line]][/interpret][!]
[/!]&remarks=[interpret][remarks_[line]][/interpret][/replacefounditems]

[/search]
[redirect url=[url][thispage]?[security]&open_test_sheet=yes&test_file=[test_file]&testertab=[testertab][/url]]
[/showif]


[!]==================functions===============[/!]






















<div class="noprint" style="padding:25px 0px;">No PRINT<br>

								[!]=======<table>
								<tr><td valign=top>
									[showif "[role]"="custom"]
										<h1>Custom User / tester</h1>
										[include [fldr]/inc/mssd/test_custom_user.txt]
									[/showif]
								</td><td valign=top>
									[showif "[open_mobiletest_sheet]"="yes"]
									[include [fldr]/inc/mssd/test_mobile.txt]
									[/showif]
									[showif "[open_printtest_sheet]"="yes"]
									OFF
									[!]==[include [fldr]/inc/mssd/test_print.txt]==[/!]
									[/showif]
								</td></tr></table>====[/!]

	<div class="tester_pad">
		[if "[role]"="custom"][then]
		<div class="left-column">
			
						 [!]==To right Column===
							<div class="test_mini">Mini</div>
							<div class="test_paper">Paperxx</div>
						 ==[/!]
					role=[role]
		
					[if "[test_file]"="[raw][test_file][/raw]"][then]	
						[!]--DEFAULT VIEW===========[/!]
						[!]---[include [fldr]/inc/mssd/test_new.txt]----[/!]
						include [fldr]/inc/mssd/test_new_batch.txt
					[/then][else]
						include [fldr]/inc/mssd/test_mobile.txt
					[/else][/if]
	  </div>
	  <div class="right-column">[!]==Left down Column==[/!]
		[showif "[role]"="custom"]
			<h1>Custom User / tester</h1>
			include [fldr]/inc/mssd/test_custom_user.txt
		[/showif]
	  </div>

		[/then][else]
				<h1>Instrument Technician Console</h1>
				
				[showif "[role]"="author"]
				include [fldr]/inc/mssd/test_author.txt
				[/showif]
	
		[/else][/if]
		
		</div>
<p>
[include [fldr]/inc/mssd/test_others.txt]
</div>





























	[!]============content ends===================[/!]
	</div>












</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>



<span class="nav_laptop"><button onclick="topFunction()" id="myBtn" title="Go to top">Top</button></span>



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