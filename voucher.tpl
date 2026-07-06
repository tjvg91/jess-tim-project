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
</head>
<body>
[include [fldr]/inc/005_timeout.txt]


	<div class="selector navshadow noprint" style="position:fixed;width:100%;z-index:1000;">
		<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
		<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
	</div>
	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>



<div>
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
[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
[hideif [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0]
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom<br>
fulll width tab menu
</div>
[/hideif]
[/hideif]
=======[/!]

[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
[hideif [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0]
<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
<div style="overflow-x:auto;">




[table name=voucher_count&fields=doc_tab,doc_num]
dv	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=dv][numfound][/search]
rv	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=rv][numfound][/search]
jv	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=jv][numfound][/search]
[/table]

[!]===
doc=[!]
[/!][search db=[fldr]/client/[theclient]/[theyear]/voucher.db&nedocdata=[blank]][!]
[/!][if [numfound]=1][then][founditems][doc][/founditems][/then][!]
[/!][else]dv[/else][/if][!]
[/!][/search][!]
[/!]
<br>
=[theclient]
=[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&nedocdata=[blank]][numfound][/search]
===[/!]




[showif [doc]=[raw][doc][/raw]][!]
[/!][text]doc=[if [search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=dv][numfound][/search]=0][then][!]
	[/!][search table=voucher_count&nedoc_tabdata=[blank]&dedoc_numsort=1&doc_numtype=number&max=1][!]
	[/!][founditems][doc_tab][/founditems][/search][!]
[/!][/then][else]dv[/else][/if][/text][!]
[/!][/showif]



[!]===========voucher attachment===============[/!]
[table name=img_attachment&fields=seq,filename]
[listfiles path=[fldr]/client/[theclient]/[theyear]/sub/] 
[index]	[filename]
[/listfiles][/table]


[!]=====voucher header starts======[/!]







	<div class="noprint">
	<table cellpadding=0 cellspacing=0 border=0 style="padding-top:20px;">
	<tr>
	
	<td class="dropyear bottom" width="130">
	
	[if "[acctgyear_limit]"="y"][then]
		
		[!]===
		[search db=[fldr]/client/[theclient]/tuig.db&netuigdata=[blank]&detuigort=1&tuigtype=number]
		<select size="1" onChange="location=this.options[this.selectedIndex].value" [!]
			[/!]style="font-size:24px; padding:7px; width:70px;text-align:center; border:none;appearance: none;-webkit-appearance: none;-moz-appearance: none;">
		[founditems]
		<option value="[thispage]?[security]&c=[c]&theyear=[tuig]"[showif [tuig]=[theyear]] selected[/showif]>[tuig]</option>
		[/founditems]
		</select>
		[/search]
		<i class='fa' style="font-size:20px;">&#xf078;</i>
		===[/!]
		
		
		[search db=[fldr]/client/[theclient]/[if "[role]"="ext_aud"][then]tuig[/then][else]tuig_cust[/else][/if][!]
		[/!].db&netuigdata=[blank]&detuigort=1&tuigtype=number]
		
		
		[if [numfound]=1][then]
		<div style="padding: 16px;font-size: 24px;cursor:pointer;">[theyear][!]
		[/!]&nbsp;<span class="fa" style="font-size:20px;">&#xf078;</span></div>
		<div class="dropyear-content" style="font-size: 24px;">
		<span style="font-size:18px;">[!]
		[/!]<a href="" style="color:[if "[t]"="d"][then]#555[/then][else]#ddd[/else][/if];cursor:not-allowed;"><i class="fa">&#xf067;</i> Add Year</a></span>
		</div>
		
		[/then][else]
		
		<div style="padding: 16px;font-size: 24px;cursor:pointer;">[theyear][!]
		[/!]&nbsp;<span class="fa" style="font-size:20px;">&#xf078;</span></div>
		
		
		[founditems]
		[showif [numfound]>1]
		<div class="dropyear-content" style="font-size: 24px;">[!]
		[/!][founditems][!]
		[/!]<a href="[thispage]?[security]&theyear=[yr_folder]&doc=[doc]">[tuig]&nbsp;[!]
		[/!][showif [yr_folder]=[theyear]]<span class="fa" style="font-size:16px;">&#xf00c;</span>[/showif][!]
		[/!]</a>[!]
		[/!][/founditems][!]
		[/!]<span style="font-size:18px;">[!]
		[/!]<a href="" style="color:[if "[t]"="d"][then]#555[/then][else]#ddd[/else][/if];cursor:not-allowed;"><i class="fa">&#xf067;</i> Add Year</a></span>
		</div>
		[/showif]
		[/founditems]
		
		[/else][/if]
		
		[/search]
		
	[/then][else]
	
	
		[search table=myyearfolder&neyr_folderdata=[blank]&deyr_foldersort=1&yr_foldertype=number]
		<div style="padding: 16px;font-size: 24px;cursor:pointer;">[theyear]
		[showif [numfound]>1]&nbsp;<span class="fa" style="font-size:20px;">&#xf078;</span>[/showif]</div>
		
		[showif [numfound]>1]
		<div class="dropyear-content" style="font-size: 24px;">[!]
		[/!][founditems][!]
		[/!]<a href="[thispage]?[security]&theyear=[yr_folder]&doc=[doc]">[yr_folder]&nbsp;[!]
		[/!][showif [yr_folder]=[theyear]]<span class="fa" style="font-size:16px;">&#xf00c;</span>[/showif][!]
		[/!]</a>[!]
		[/!][/founditems][!]
		[/!]<span style="font-size:18px;">[!]
		[/!][if "[set_up]"="edit"][then][!]
		[/!]<a href="manage.tpl?[security]"><i class="fa">&#xf067;</i> Add Year</a>[!]
		[/!][/then][else][!]
		[/!]<a href="" style="color:[if "[t]"="d"][then]#555[/then][else]#ddd[/else][/if];cursor:not-allowed;"><i class="fa">&#xf067;</i> Add Year</a></span>[!]
		[/!][/else][/if][!]
		[/!]</span>[!]
		[/!]</div>
		[/showif]
		[/search]
	
	
	
	[/else][/if]
	
	

	  
	</td>
	[!]================ replaced
	<td class="bottom" style="padding-left:10px;padding-right:20px;">
	[search table=myyearfolder&neyr_folderdata=[blank]&deyr_foldersort=1&yr_foldertype=number]
	[if [numfound]=1][then]
	[founditems]
	<span style="font-size:14px;padding:7px;">[yr_folder]</span>
	[/founditems]
	[/then][else]
	<select size="1" onChange="location=this.options[this.selectedIndex].value" [!]
	[/!]style="font-size:16px; padding:7px; width:55px;text-align:center; border:none;appearance: none;-webkit-appearance: none;-moz-appearance: none;[!]
	[/!]color:[theme_link];background:none;">
	[founditems]
	<option value="[thispage]?[security]&c=[c]&theyear=[yr_folder]"[showif [yr_folder]=[theyear]] selected style="background:none;"[/showif]>[yr_folder]</option>
	[/founditems]
	</select>
	[/else][/if]
	<i class='fa' style="font-size:14px;">&#xf078;</i>
	[/search]
	</td>
	=======[/!]
	
	<td class="left top right[hideif "[doc]"="dv"] bottom v_tab[/hideif]" style="padding:10px;width:250px;text-align:center;[!]
	[/!][hideif "[doc]"="dv"][hideif "[t]"="d"]background-color:#f2f2f2;[/hideif][/hideif][showif "[doc]"="dv"]border-top:4px solid red;[/showif]">
	[if "[doc]"="dv"][then]Disbursement Voucher[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&doc=dv" style="text-decoration:none;" class="printable">Disbursement Voucher</a>
	[/else][/if]
	<span style="border-radius:50%; line-height: 1.6em; font-size: 12px; width: 1.7em; display: inline-block;  text-align: center; padding:2px; background:green; color:#fff;">
	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=dv][numfound][/search]</span>
	</td>
	<td class="bottom"><img src=[fldr]/img/indent.gif width=5 height=5></td>
	<td class="left top right[hideif "[doc]"="rv"] bottom v_tab[/hideif]" style="padding:10px; width:250px;text-align:center;[!]
	[/!][hideif "[doc]"="rv"][hideif "[t]"="d"]background-color:#f2f2f2;[/hideif][/hideif][showif "[doc]"="rv"]border-top:4px solid red;[/showif]">
	[if "[doc]"="rv"][then]Receipt Voucher[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&doc=rv" style="text-decoration:none;" class="printable">Receipt Voucher</a>
	[/else][/if]
	<span style="border-radius:50%; line-height: 1.6em; font-size: 12px; width: 1.7em; display: inline-block;  text-align: center; padding:2px; background:green; color:#fff;">
	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=rv][numfound][/search]</span>
	</td><td class="bottom"><img src=[fldr]/img/indent.gif width=5 height=5></td>
	<td class="left top right[hideif "[doc]"="jv"] bottom v_tab[/hideif]" style="padding:10px; width:250px;text-align:center;[!]
	[/!][hideif "[doc]"="jv"][hideif "[t]"="d"]background-color:#f2f2f2;[/hideif][/hideif][showif "[doc]"="jv"]border-top:4px solid red;[/showif]">
	[if "[doc]"="jv"][then]Journal Voucher[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&doc=jv" style="text-decoration:none;" class="printable">Journal Voucher</a>
	[/else][/if]
	<span style="border-radius:50%; line-height: 1.6em; font-size: 12px; width: 1.7em; display: inline-block;  text-align: center; padding:2px; background:green; color:#fff;">
	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=jv][numfound][/search]</span>
	</td>
	<td class="bottom" style="width:300px;" align=center>
	<table cellpadding=4 cellspacing=0 border=0><tr>
	<form method="post" action="[thispage]?[security]&doc=search&theyear=[theyear]">
	<td>
	<input type="text" " name="q" value="" style="border:1px solid #000;padding:7px;max-width:140px;" placeholder="Voucher # or Particulars">
	</td><td>
	<button style="padding:5px;">Search</button>
	</td></form></tr></table>
	
	</td>
	</tr>
	</table>
	</div>
	
[table name=voucher_label&fields=doc,doc_full]
dv	disbursement voucher
rv	receipts voucher
jv	journal voucher
[/table]

	
<h1 class="printthis">[theyear] [capitalize][search table=voucher_label&eqdocdata=[doc]][founditems][doc_full][/founditems][/search]:</h1>[/capitalize]

[!]=====voucher header ends======[/!]

</div>
</div></center></div>

[/hideif]
[/hideif]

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



[!]============
<br>Editor = [showif "[voucher]"="edit"]Edit Voucher [/showif]
content starts=================[/!]





[table name=voucher_files&fields=filename][listfiles path=[fldr]/client/[theclient]/[theyear]/ledger/]
[filename]
[/listfiles][/table]


<div style="padding:4px;"></div>

[hideif "[doc]"="search"]
	[if "[online_biller]"="yes"][then]
		Biller <a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]">close</a><br>
		
		<table><tr><td valign=top>
			
			<table>
			<tr><td>Canada:</td><td>
			<input type="text" onClick="this.select();" value="116242" style="width:50px;">
			</td><td>
			<input type="text" onClick="this.select();" value="CANADA, FE">
			</td></tr>
			<tr><td>JF Martinez: </td><td>
			<input type="text" onClick="this.select();" value="63261" style="width:50px;"></td><td>
			<input type="text" onClick="this.select();" value="MARTINEZ, JOSE FRANCIS" style="width:180px;">
			</td></tr>
			</table>
						
		<a href="https://pay.mcwater.services/loginpage2.php" target=_blank>MCWD</a>
		</td><td valign=top>
		<iframe width="800" height="600" frameborder="0" marginheight="0" marginwidth="0" [!]
		[/!]src="https://pay.mcwater.services/loginpage2.php" style="background-color:#fff;"></iframe>
		
		</td></tr>
		</table>


	[/then][else]
	[include [fldr]/inc/doc_voucher.txt]
	[/else][/if]


[/hideif]


[showif "[doc]"="search"]

[if [countchars][q][/countchars]=0][then]
<h1>Seems like you have nothing to search</h1>
[/then][else]



[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[q]]
[if [numfound]=1][then]


<div style="padding:14px;">


[founditems]
<h2>Go to <a href="acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]">[uppercase][doc][/uppercase] - [doc_no]</a></h2>

[redirect url=[url]acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&q=[q][/url]]

[/founditems]
</div>





[/then][else]






[hideif "[q]"="[raw][q][/raw]"]
[!]======================================================SEARCH RESULTS=================================[/!]



<h1>Vouchers containing "[q]"</h1>
[table name=particulars_found&fields=tran_date,doc_no,amount,particulars]
[search table=voucher_files&nefilenamedata=[blank]][founditems][!]
[/!][search db=[fldr]/client/[theclient]/[theyear]/ledger/[filename]&woparticularsdata=[q]][!]
[/!][showif [numfound]!0][search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[getchars start=1&end=[!]
[/!][math][findstring source=[filename]&find=.db]-1[/math]][filename][/getchars]][founditems][!]
[/!][entry_date][/founditems][/search]	[!]
[/!][getchars start=1&end=[math][findstring source=[filename]&find=.db]-1[/math]][filename][/getchars]	[!]
[/!][boldwords words=[q]][founditems][amount]	[url][particulars][hideif [index]=[numfound]], [/hideif][/url][/founditems][/boldwords][!]
[/!]
[/showif][!]
[/!][/search][!]
[/!][/founditems][!]
[/!][/search][/table]

[search table=particulars_found&nedoc_nodata=[blank]&tran_datesort=1&tran_datetype=date]
Found [if [numfound]=0][then]no match
<div style="height:270px;"></div>
[/then][else][numfound] match[hideif [numfound]=1]es[/hideif][/else][/if]

[hideif [numfound]=0]
	<table border=0 cellpadding=7 cellspacing=0>
	<tr class="zebra"><th>#</th><th>Doc</th><th>Date</th><th>Doc No.</th><th>Particulars</th><th>Value</th></tr>
	[founditems]
	<tr class="[if "[t]"="d"][then]zebra_d[/then][else]zebra[/else][/if]"><td>[index]</td><td>
		[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]]
		[founditems]
		[uppercase][doc][/uppercase]
		</td><td valign=top>
		[tran_date]
		</td><td valign=top>
		<a href="acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable">[doc_no]</a>
		</td><td>[unurl][particulars][/unurl]</td><td align=right>
		[format thousands .2f][amount][/format]</td></tr>
		[/founditems]
		[/search]
	[/founditems]
	</table>
[/hideif]
[/search]
[!]======================================================SEARCH RESULTS=================================[/!]
[/hideif]

[/else][/if]
[/search]



[/else][/if]

[/showif]



[include [fldr]/inc/bank_add.txt]

[include [fldr]/inc/doc_action.txt]


[!]
[include [fldr]/inc/voucher_sched.txt]
[/!]

<div style="padding:20px;" class="noprint"></div>

[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]










[showif "[thesite]"="demo"]
[showif "[role]"="author"]
Demo<br>
[include [fldr]/inc/demo.txt]
[/showif]
[/showif]

[!]
[include [fldr]/inc/_library.txt]
[/!]




</div></center>
</div>





<div class="printthis">

<span class="fa">&#xf071;</span>&nbsp; Printed by: 
[search db=[fldr]/data/uid.db&equiddata=[uid]][founditems]
[capitalize][first_name] [middle_name] [last_name][/capitalize]
[/founditems][/search] 
on [date] @ [time format=%I:%M:%S %p] | 
[search db=[fldr]/tala/[session].dna&neuiddata=[blank]]
[founditems]using [the_os] ([screen]) with IP address: [the_ip]
[/founditems]
[/search]

</div>






<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>