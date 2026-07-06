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
[/!]</title>
[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]


<script src="[fldr]/lib/html2canvas.min.js"></script>

</head>
<body>
[include [fldr]/inc/005_timeout.txt]


<div class="selector navshadow noprint" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
	<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div>
</div>



<div class="noprint">
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
[founditems]
<h1>[title] 
<span class="printthis">
<span style="border:1px solid #000;padding:4px;border-radius:15px;float:right;">&nbsp;CONFIDENTIAL&nbsp;</span></h1>
</span>
[/founditems][/search]
<hr>
</div></center>
</div>


[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


[include [fldr]/inc/006_setup.txt]
[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>
[/showif]
[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
[/then][else]
<div style="overflow-x:auto;">



[!]============content starts=================[/!]



[include [fldr]/inc/fs/table_trial_balance.txt]

[include [fldr]/inc/fs/cash_flow_specs.txt]



[showif "[assign_note]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	 <div style="max-width:800px;padding-left:20px;padding-right:20px;" class="modal_bg">
		 <div style="overflow-x:auto;">
			<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
			Notes Cross Reference</td><td align=right>
			<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&display=[display]" [!]
			[/!]style="text-decoration:none;" class="printable">&times;</a></span>
			</td></tr>
			<tr><td colspan=2 style="padding:10px;" class="top">

			<div style="height:350px;overflow-y:auto;">

		<h3>[thefs_label]</h3>

[search db=[fldr]/client/[theclient]/[theyear]/notes_ref.db&eqfs_labeldata=[url][thefs_label][/url]]
References: [numfound]<br>
[founditems][index]). 

	[search db=[fldr]/client/[theclient]/[theyear]/notes_no.db&eqfile_iddata=[fsnote_item]]
	[founditems]Note No. [note_seq] - [custom_title][/founditems]
	[/search]

<br>

[/founditems]
[/search]

<form method="post" action="[thispage]?[security]&theyear=[theyear]&display=[display]&assign_note=yes[!]
[/!]&append_note_ref=yes&thefs_label=[url][thefs_label][/url]">
<select name="file_id" required>
		
		[search db=[fldr]/client/[theclient]/[theyear]/notes_no.db&nenote_seqdata=[blank]&note_seqsort=1&note_seqtype=number]
		<option>&nbsp;</option>
		[founditems]
		<option value="[file_id]">[file_id] - [note_seq] 
			[search db=[fldr]/client/[theclient]/[theyear]/notes_no.db&eqfile_iddata=[file_id]][founditems]
			[custom_title][/founditems][/search]
		</option>
		[/founditems]
		[/search]
	</select>
	<button>Save</button>
	</form>

	[showif "[append_note_ref]"="yes"]
		[append db=[fldr]/client/[theclient]/[theyear]/notes_ref.db][!]
		[/!]ref=[search db=[fldr]/client/[theclient]/[theyear]/notes_ref.db&nerefdata=[blank]][!]
		[/!][if [numfound]=0][then]1[/then][else][math][max field=ref]+1[/math][/else][/if][!]
		[/!][/search]&fs_label=[url][thefs_label][/url]&fsnote_item=[file_id][!]
		[/!][/append]
		
		[redirect url=[url][thispage]?[security]&theyear=[theyear]&display=[display]&assign_note=yes&thefs_label=[url][thefs_label][/url][/url]]

	[/showif]


[!]=========Notes management ends======[/!]
			</div>
			</td></tr></table>
		 </div>
	 </div>
	</div>
	</center>
	</div>

[/showif]






[showif "[turn_on_confidential]"="yes"]
[text]confidential=yes[/text]
[/showif]



<div class="noprint nav_laptop">

delete
[showif "[interpret][delete_tag[fs_line]][/interpret]"="yes"]
[delete db=[fldr]/client/[theclient]/[theyear]/footnote.db&eqrefdata=[del_ref]]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&display=[display][/url]]
[/showif]

[if "[confidential]"="yes"][then]
<i class="fa">&#xf070;</i> 
<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]">View as Private</a>
[/then][else]
<i class="fa">&#xf06e;</i> 
<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&turn_on_confidential=yes">View as Public</a>
[/else][/if]


</div>





<table width=100% border=0 cellpadding=0 cellspacing=0>


<tr class="noprint">
<td width=30%>&nbsp;</td>
<td width=40%>&nbsp;</td>
<td width=30%>&nbsp;</td></tr>
[!]====SPACER====[/!]
[!]====
<tr class="noprint"><td colspan=3>&nbsp; delete?</td></tr>
===[/!]




[!]====TOP BORDER====[/!]
<tr class="noprint">
<td>&nbsp;</td><td style="border-bottom:1px solid #323232;text-align:right;">


		[showif "[role]"="author"]
		
		<span style="cursor:pointer;right:30px;padding:2px 8px;" class="optiondown left top right">&#9660; Edit Header &nbsp; 
		<div class="optiondown-content top right bottom left" style="text-align:left;right: 0;min-width: 300px;">
		<div style="padding-top:10px;">&nbsp;</div>
		<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&edit_co_name=yes" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Business Name Header">&#xf040;</span> Edit Business Name</a>
		
		<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&edit_bs_name=yes" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Balance Sheet Header">&#xf040;</span> Custom Balance Sheet Header</a>

		<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&edit_is_name=yes" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Income Statemet Header">&#xf040;</span> Custom Income Statement Header</a>

		<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&edit_cf_name=yes" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Cash Flow Header">&#xf040;</span> Custom Cash Flow Header</a>
		
		
		
		</div>
		</span> 


	
	[/showif]

</td><td>&nbsp;</td></tr>


<tr><td style="border-right:1px solid #323232;" class="noprint" valign=top align=center>


[!]==============left menu=========[/!]




[!]===
change this?
table=myyearfolder
===[/!]

[table name=tuig&fields=acctgyr][search table=myyearfolder&neyr_folderdata=[blank]&deyr_foldersort=1&yr_foldertype=number][founditems]
[yr_folder]
[/founditems][/search][/table]


      
<div  class="nav_laptop">
[include ../xector/gemini_api.dna]
<br>
[text]gemini_api_key=[include ../xector/gemini_api.dna][/text]
gemini_api_key=[gemini_api_key]
<h1><a href="test.tpl?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]">Test</a></h1>
	<table border=0 cellpadding=15 cellspacing=0 class="top right effect2" width=85%>
	
	<tr><td class="left bottom">
	
	<div style="border-radius:5px;padding:10px;font-weight:bold;" class="left top right bottom"><i class="fa">&#xf030;</i> &nbsp; 
	<a id="a-make" href="#" style="text-decoration:none;" class="printable">Make a screenshot</a>
	<a id="a-download" href="#" style="display:none;text-decoration:none;" class="printable">Download screenshot</a>
	</div>
		  
		  
	</td></tr>
	
	<tr><td class="left bottom">Period
	[!]====
		[search table=tuig&neacctgyrdata=[blank]&acctgyrsort=1&acctgyrtype=number]
		[founditems]
		[if [theyear]=[acctgyr]][then][acctgyr][/then][else]
		
		<a href="[thispage]?[security]&theyear=[acctgyr]&display=[display]&themonth=[if [acctgyr]<[!]
		[/!][format days_to_date %Y][math]{[date]}[/math][/format]][then]12[/then][else][!]
		[/!][format days_to_date %m][math]{[date]}[/math][/format][/else][/if]">[acctgyr]</a>
		[/else][/if]
		[/founditems]
		[/search]
	===[/!]	
	
	
	[!]=====current=====[/!]
	[showif [theyear]=[format days_to_date %Y][math]{[date]}[/math][/format]]
	<select size="1" onChange="location=this.options[this.selectedIndex].value" style="padding:2px;">
	[!]=====<option value="#" selected="selected"></option>===[/!]
	[search table=calendar&lebuwandata=[format days_to_date %m][math]{[date]}[/math][/format]&buwansort=1&buwantype=number]
	[founditems]
	<option value="[thispage]?[security]&theyear=[theyear]&themonth=[buwan]&display=[display]"[!]
	[/!][showif [themonth]=[buwan]] selected[/showif]>[m_full][!][theyear][/!]</option>
	[/founditems]
	[/search]
	</select>
	[/showif]
	
	[!]=====previous=====[/!]
	[showif [theyear]<[format days_to_date %Y][math]{[date]}[/math][/format]]
	<select size="1" onChange="location=this.options[this.selectedIndex].value" style="padding:2px;">
	<option value="#" selected="selected"></option>
	[search table=calendar&nebuwandata=[blank]&buwansort=1&buwantype=number]
	[founditems]
	<option value="[thispage]?[security]&theyear=[theyear]&themonth=[buwan]&display=[display]"[!]
	[/!][showif [themonth]=[buwan]] selected[/showif]>[m_full]</option>
	[/founditems]
	[/search]
	</select>
	[/showif]
	
	
	[if "[acctgyear_limit]"="y"][then]
		[showif "[role]"="ext_aud"]
		<select size="1" onChange="location=this.options[this.selectedIndex].value" style="padding:2px;">
		[search db=[fldr]/client/[theclient]/tuig.db&netuigdata=[blank]&tuigsort=1&tuigtype=number]
		[founditems]
		<option value="[thispage]?[security]&theyear=[tuig]&display=[display]" [showif [theyear]=[tuig]] selected[/showif]>[tuig]</option>
		[/founditems]
		[/search]
		</select>
		[/showif]
		[showif "[role]"="custom"]
		<select size="1" onChange="location=this.options[this.selectedIndex].value" style="padding:2px;">
		[search db=[fldr]/client/[theclient]/tuig_cust.db&netuigdata=[blank]&tuigsort=1&tuigtype=number]
		[founditems]
		<option value="[thispage]?[security]&theyear=[tuig]&display=[display]" [showif [theyear]=[tuig]] selected[/showif]>[tuig]</option>
		[/founditems]
		[/search]
		</select>
		[/showif]
		
	[/then][else]
		<select size="1" onChange="location=this.options[this.selectedIndex].value" style="padding:2px;">
		[search table=tuig&neacctgyrdata=[blank]&acctgyrsort=1&acctgyrtype=number]
		
		<option value="#" selected="selected"></option>
		[founditems]
		<option value="[thispage]?[security]&theyear=[acctgyr]&themonth=[!]
		[/!][if [acctgyr]<[!]
		[/!][format days_to_date %Y][math]{[date]}[/math][/format]][then]12[/then][else][!]
		[/!][format days_to_date %m][math]{[date]}[/math][/format][/else][/if][!]
		[/!]&display=[display]"[showif [theyear]=[acctgyr]] selected[/showif]>[acctgyr]</option>
		[/founditems]
		[/search]
		</select>
	[/else][/if]
	</td></tr>
	</table>



	<div style="padding:10px"></div>
	
	
	[showif [display]=[raw][display][/raw]][text]display=pbs[/text][/showif]
	<table border=0 cellpadding=15 cellspacing=0 class="top right effect2" width=85%>
	<tr><td class="left bottom" style="background-color:[if "[t]"="d"][then]#111[/then][else]#f1f1f1[/else][/if];">
	
	<b>Financial Statements</b>
	</td></tr>
	<tr><td class="left bottom">
	
	[showif "[display]"="pbs"]<i class="fa">&#xf061;</i>[/showif]
	[showif "[display]"="pbs_raw"]<i class="fa">&#xf061;</i>[/showif]
	
	[if "[display]"="pbs"][then]<b><u>Balance Sheet</u></b>[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&display=PBS&themonth=[themonth]" style="color:[theme_link];" class="fs_menu">Balance Sheet</a>[/else][/if]  
	
	[showif "[role]"="author"]
	<a href="[thispage]?[security]&theyear=[theyear]&display=pbs_raw" class="fa printable" style="text-decoration:none;">&#xf121;</a>
	<a href="[thispage]?[security]&theyear=[theyear]&themonth=[themonth]&display=pbs_note" class="fa printable" style="text-decoration:none;">+notes</a>
	<a href="[thispage]?[security]&theyear=[theyear]&themonth=[themonth]&display=pbs&forward_as_entry=yes" class="fa printable" style="text-decoration:none;">
	<i class="fa">&#xf08b;</i></a>
	[/showif]
	
		[hideif "[export_bs_xls]"="yes"]
		<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&export_bs_xls=yes" class="printable">export to xls</a>
		[/hideif]
		[showif "[export_bs_xls]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Balance Sheet Exported to XLS file</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">[!]
				[/!][text]temp_file=[math]{[date]}[/math][math]{[time]}[/math][/text]
				
				[writefile [fldr]/temp/[temp_file].xls][include [fldr]/inc/fs/export_bs.txt][/writefile]

				open <a href="[fldr]/temp/[temp_file].xls" class="printable">[temp_file].xls</a> &nbsp; [!]
				[/!]<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]" class="printable">close</a>
				
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
		[/showif]

	
	</td></tr>
	<tr><td class="left bottom">
	
	[if "[display]"="PIS"][then]<b><u>Statement of Activities</u></b>[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&display=PIS&themonth=[themonth]" style="color:[theme_link];" class="fs_menu">Statement of Activities</a>
	[/else][/if] 
	[showif "[role]"="author"]
	<a href="[thispage]?[security]&theyear=[theyear]&display=pis_raw" class="fa" style="text-decoration:none;">&#xf121;</a> 
	
	<a href="[thispage]?[security]&theyear=[theyear]&themonth=[themonth]&display=pis_note" class="fa" style="text-decoration:none;">note</a> 
	
	
	[/showif]
	</td></tr>
	<tr><td class="left bottom">
	
	[if "[display]"="PCF"][then]<b><u>Cash Flow Statement</u></b>[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&display=pcf&themonth=[themonth]" style="color:[theme_link];" class="fs_menu">Cash Flow Statement</a>
	[/else][/if] 
	[showif "[role]"="author"]
	<a href="[thispage]?[security]&theyear=[theyear]&display=pcf_raw" class="fa printable" style="text-decoration:none;">&#xf121;</a>
	
	
	<a href="[thispage]?[security]&theyear=[theyear]&display=pcf_note" class="fa printable" style="text-decoration:none;">+ Note</a>
	
	
	[/showif]
	
	<a href="[thispage]?[security]&theyear=[theyear]&display=pcflegder" class="fa printable" style="text-decoration:none;">&#xf0ce;</a>
	
	
	</td></tr>
	<tr><td class="left bottom">
	
	[if "[display]"="pcf_ind"][then]<b><u>Cash Flow Statement</u></b>[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&display=pcf_ind&themonth=[themonth]" style="color:[theme_link];" class="fs_menu">Cash Flow Statement</a>
	[/else][/if]<br>(Indirect Method) BETA
	
	<a href="[thispage]?[security]&theyear=[theyear]&display=pcf&themonth=[themonth]&export_cf_xls=yes">XLS</a>
	</td></tr>
	<tr><td class="left bottom">
	
	[text]proceed=[!]
	[/!][showif "[acctg_report.tpl]"="view"]yes[/showif][!]
	[/!][showif "[acctg_report.tpl]"="edit"]yes[/showif][!]
	[/!][/text]
	
	[!]==========
	[if "[proceed]"="yes"][then]
		[if "[display]"="notes"][then]
		Notes
		[/then][else]
		<a href="[thispage]?[security]&theyear=[theyear]&display=notes&themonth=[themonth]" style="color:[theme_link];">Notes</a>
		[/else][/if]
	[/then][else]
			x
	[/else][/if]
	========[/!]
	
	
	
	<a href="[thispage]?[security]&theyear=[theyear]&display=notes&themonth=[themonth]" style="color:[theme_link];" class="fs_menu">Notes</a>
	
	
	
	[showif "[role]"="author"]
	<a href="[thispage]?[security]&theyear=[theyear]&display=notes_insert&themonth=[themonth]" style="color:[theme_link];" class="fs_menu"><button>Insert</button></a>
	[/showif]
	
	</td></tr>
	<tr><td class="left bottom">
	[!]=========
	[if "[proceed]"="yes"][then]
		[if "[display]"="GIS"][then]SEC Gen. Info. Sheet &nbsp; <span class="fa">&#xf1c1;</span>[/then][else]
		<a href="[thispage]?[security]&theyear=[theyear]&display=GIS">SEC Gen. Info. Sheet</a> &nbsp; <span class="fa">&#xf1c1;</span>
		[/else][/if]
	[/then][else]SEC Gen. Info. Sheet[/else][/if]
	=========[/!]
	
	<a href="[thispage]?[security]&theyear=[theyear]&display=GIS">SEC Gen. Info. Sheet</a> &nbsp; <span class="fa">&#xf1c1;</span>
	
	</td></tr>
	<tr><td class="left bottom">
	<a href="[thispage]?[security]&theyear=[theyear]&display=afs" class="printable">Audited Financial Statemets (PDF)</a>
	</td></tr>
	</table>
	
	<div style="padding:10px"></div>
	

	[showif [display]=[raw][display][/raw]][text]display=pbs[/text][/showif]
	<table border=0 cellpadding=15 cellspacing=0 class="top right" width=85%>
	
	<tr><td class="left bottom" style="background-color:[if "[t]"="d"][then]#111[/then][else]#f1f1f1[/else][/if];">
	<b>Reports</b>
	</td></tr>
	
	[showif "[role]"="author"]
	<tr><td class="left bottom"><span class="fa">&#xf121;</span> <a href="[thispage]?[security]&theyear=[theyear]&display=tb&themonth=[themonth]">Trial Balance</a></td></tr>
	[/showif]
	
	
	<tr><td class="left bottom">
	
		[if "[display]"="budget"][then]<b><u>Budget</u></b>[/then][else]
		<a href="[thispage]?[security]&theyear=[theyear]&display=budget&themonth=[themonth]" style="color:[theme_link];" class="fs_menu">Budget</a> 
		[/else][/if]
	
	
	[showif "[role]"="author"]
	<a href="[thispage]?[security]&theyear=[theyear]&display=budget_raw" class="fa" style=text-decoration:none;">&#xf121;</a>
	[/showif]
	(n/a)
	</td></tr>
	
	
	</table>

<p>
[if "[confidential]"="yes"][then]
<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]">Show Confidential Info</a>
[/then][else]
<a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&turn_on_confidential=yes">Hide Confidential Info</a>
[/else][/if]
</div>

[!]==============left menu=========[/!]






</td>
<td style="padding:10px;width:720px;" align=center valign=top class="form_bg">



      
<div style="width:715px; min-height: 100px;" id="main">
[!]============form starts=========[/!]




[showif "[display]"="afs"]
<div style="padding: 00px 25px; text-align: left;">
<h1>Audited Financial Statements</h1>

[table name=afs&fields=pdf_file]
[listfiles path=[fldr]/client/[theclient]/files/doc/afs/][filename]
[/listfiles][/table]

[search table=afs&nepdf_filedata=[blank]&depdf_filesort=1]
<table border=0 cellpadding=7 cellspacing=0>
[founditems]
<tr><td>[index]</td><td>
<a href="[thispage]?[security]&display=[display]&render_pdf=yes&thispdffile=[pdf_file]" class="printable">
[getchars start=4&end=7][pdf_file][/getchars] Audited Financial Statements</a> 
<i class="fa">&#xf1c1;</i>
</td><td>
[search db=[fldr]/client/[theclient]/afs.db&eqpdf_filedata=[pdf_file]]
[founditems][auditor][/founditems][/search]

</td></tr>

[/founditems]
</table>
[/search]



[showif "[render_pdf]"="yes"]



<embed src="[fldr]/client/[theclient]/files/doc/afs/[thispdffile]" type="application/pdf" style="height: 880px;width: 100%;">




[/showif]

</div>
[/showif]




[showif "[display]"="tb"]
[include  [fldr]/inc/fs/trial_balance.txt]
[/showif]






<div id="screenshot"[!]====class="left top right bottom"=====[/!] style="overflow:hidden;">


[showif "[display]"="pbs"][include [fldr]/inc/fs/proforma_bs.txt][/showif]

[!]======modal=========[/!]
		[showif "[forward_as_entry]"="yes"]
		[include [fldr]/inc/fs/forward_as_entry.txt]
		[/showif]


[showif "[display]"="pis"]<p>[include [fldr]/inc/fs/proforma_is.txt][/showif]
[showif "[display]"="pcf"][include [fldr]/inc/fs/proforma_cashflow.txt]<p>[/showif]

[showif "[display]"="pcf_ind"][include [fldr]/inc/fs/proforma_cashflow_ind.txt]<p>[/showif]

[showif "[display]"="pcf_note"][include [fldr]/inc/fs/proforma_cashflow_note.txt]<p>[/showif]
</div>

[showif "[display]"="pbs_raw"][include [fldr]/inc/fs/proforma_bs_raw.txt][/showif]

[showif "[display]"="pbs_note"][include [fldr]/inc/fs/proforma_bs_note.txt][/showif]

[showif "[display]"="pis_note"][include [fldr]/inc/fs/proforma_is_note.txt][/showif]

[showif "[display]"="pis_raw"][include [fldr]/inc/fs/proforma_is_raw.txt][/showif]

[showif "[display]"="budget"][include [fldr]/inc/fs/proforma_budget.txt][/showif]

[showif "[display]"="budget_raw"][include [fldr]/inc/fs/proforma_budget_raw.txt][/showif]



[showif "[display]"="pcf_raw"][include  [fldr]/inc/fs/proforma_cashflow_raw.txt][/showif]

[showif "[display]"="pcflegder"][include [fldr]/inc/fs/cashflow.txt][/showif]


[showif "[display]"="gis"][include [fldr]/inc/fs/proforma_gis.txt][/showif]



[showif "[display]"="notes_insert"]

[!]No more Insert note[/!]

[include [fldr]/inc/fs/note_insert.txt]
[/showif]




[showif "[display]"="notes"]
<div style="text-align:left;">
[include [fldr]/inc/fs/note_insert.txt]
</div>
<div>&nbsp;</div>



	[!]=============
		<div style="text-align:left;">
		[!]===[include [fldr]/inc/fs/notes.txt]===[/!]
		</div>
	<div>&nbsp;</div>
		<hr>
		[!]=====================================================
			[include [fldr]/client/[theclient]/[theyear]/notes.txt]
		========================================================[/!]

	<table cellpadding=0 cellspacing=0 width=100%><tr><td align=right>
		<table cellpadding=0 cellspacing=0><tr><td>
		[if [theyear]=[format days_to_date %Y][math]{[date]}[/math][/format]][then]
		Updated: 
		[listfiles path=acctg/data/[theyear]/&name=notes.txt&exact=t]
		[format days_to_date %B %d, %Y][math]{[moddate]}[/math][/Format] 
		[/listfiles]
		[/then][else]
		December 31, [theyear] &nbsp; 
		[/else][/if]
	
		</td><td><img src=[fldr]/img/write.png height=28 width=28[showif '[t]'='d'] style="filter:invert(100%);"[/showif]></td></tr></table>
	</td></tr></table>
	================[/!]
[/showif]



[!]==========form ends============[/!]
</div>
</td><td style="border-left:1px solid #323232;" class="noprint" valign=top>
&nbsp;</td></tr>

<tr class="noprint">
<td style="border-right:1px solid #323232;">&nbsp;</td><td class="effect2 form_bg" style="border-bottom:1px solid #323232;">
&nbsp;</td><td style="border-left:1px solid #323232;">&nbsp;</td></tr>

[!]===============
<tr class="noprint">
<td>&nbsp;</td><td style="font-size:12px;"><p>
<span class="fa">&#xf00c;</span> <a href="http://www.sec.gov.ph/reportorial-requirements/corporations-with-primary-licenses-2/" target=_blank>SEC</a>, 
AFS - No prescribed format for corporations with primary license (May 2020)
</td><td>&nbsp;</td></tr>
=============[/!]


<tr class="noprint"><td coslpan=3><div style="padding:25px;">&nbsp;</div></td></tr>



</table>
[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]










</div></center>
</div>


  <script>
      function makeScreenshot()
      {
          html2canvas(document.getElementById("screenshot"), {scale: 2}).then(canvas =>
          {
              canvas.id = "canvasID";
              var main = document.getElementById("main");
              while (main.firstChild) { main.removeChild(main.firstChild); }
              main.appendChild(canvas);
          });
      }

      document.getElementById("a-make").addEventListener('click', function()
      {
          document.getElementById("a-make").style.display = "none";
          makeScreenshot();
          document.getElementById("a-download").style.display = "inline";
      }, false);

      document.getElementById("a-download").addEventListener('click', function()
      {
          this.href = document.getElementById("canvasID").toDataURL();
          this.download = "canvas-image.png";
      }, false);
  </script>


[!]=====header edit modal start==========[/!]


[showif "[edit_co_name]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Business name header</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">
		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&update_co_name=yes">
		[founditems]
		<tr><td>Business Name</td><td><input type="text" name="title" value="[title]" style="padding:4px;width:200px;"></td></tr>
		<tr><td>Business Mode</td><td>
		<input type="radio" name="profit_stat" value="y"[showif "[profit_stat]"="y"] checked[/showif]> Profit / Commercial
		<input type="radio" name="profit_stat" value="n"[showif "[profit_stat]"="n"] checked[/showif]> Non-profit Entity
		</td></tr>
		[/founditems]
		<tr><td colspan=2><button>Save</button></td></tr>
		</form>
		[/search]
		</table>
		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]
[showif "[update_co_name]"="yes"]
[replace db=[fldr]/data/client.db&eqpublic_iddata=[c]]title=[title]&profit_stat=[profit_stat][/replace]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth][/url]]
[/showif]


[showif "[edit_bs_name]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Custom Balance Sheet header</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">
		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=fs_bs]
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&update_bs_name=yes">
		[founditems]
		<tr><td>Balance Sheet Header</td><td><input type="text" name="section_value" value="[section_value]" style="padding:4px;width:200px;"> 
		&nbsp (case sensitive)</td></tr>
		[/founditems]
		<tr><td colspan=2><button>Save</button></td></tr>
		</form>
		[/search]
		</table>
		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]
[showif "[update_bs_name]"="yes"]
[replace db=[fldr]/client/[theclient]/pref.db&eqsectiondata=fs_bs]section_value=[section_value][/replace]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth][/url]]
[/showif]


[showif "[edit_is_name]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Custom Income Statement header</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">
		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=fs_is]
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&update_is_name=yes">
		[founditems]
		<tr><td>Income Statement Header</td><td><input type="text" name="section_value" value="[section_value]" style="padding:4px;width:200px;"> 
		&nbsp (case sensitive)</td></tr>
		[/founditems]
		<tr><td colspan=2><button>Save</button></td></tr>
		</form>
		[/search]
		</table>
		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]
[showif "[update_is_name]"="yes"]
[replace db=[fldr]/client/[theclient]/pref.db&eqsectiondata=fs_is]section_value=[section_value][/replace]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth][/url]]
[/showif]


[showif "[edit_cf_name]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Custom Cashflow header</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">
		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=fs_cf]
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth]&update_cf_name=yes">
		[founditems]
		<tr><td>Cash Flow Header</td><td><input type="text" name="section_value" value="[section_value]" style="padding:4px;width:200px;"> 
		&nbsp (case sensitive)</td></tr>
		[/founditems]
		<tr><td colspan=2><button>Save</button></td></tr>
		</form>
		[/search]
		</table>
		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]
[showif "[update_cf_name]"="yes"]
[replace db=[fldr]/client/[theclient]/pref.db&eqsectiondata=fs_cf]section_value=[section_value][/replace]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&display=[display]&themonth=[themonth][/url]]
[/showif]


[!]=====header edit modal end==========[/!]





<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>