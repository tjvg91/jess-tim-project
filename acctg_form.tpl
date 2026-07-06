<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>[!]
[/!][search table=page_title&eqpage_filedata=[thispage]][!]
[/!][if [numfound]=0][then][thislogo][/then][else][founditems][page_label][/founditems][/else][/if][!]
[/!][/search][!]
[/!]</title>
[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]
</head>
<body>
<div class="noprint">

	[include [fldr]/inc/005_timeout.txt]
	<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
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
	<div style="background-color:red;padding:14px;color:#fff;">
	CNN bottom
	</div>
	=======[/!]

</div>

<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

<div class="noprint">[include [fldr]/inc/006_setup.txt]</div>

[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>
[/showif]
[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>

[/then][else]
<div style="overflow-x:auto;">


[!]============content starts=================[/!]

<h1 class="noprint"><a href="coa.tpl?[security]&theyear=[theyear]" class="printable">[theyear]</a> / 
<a href="voucher.tpl?[security]&theyear=[theyear]" class="printable">Voucher</a></h1>


[table name=client_file&fields=seq,filename][listfiles [fldr]/client/[theclient]/files/]
[index]	[filename]
[/listfiles][/table]

[showif "[doc_no]"="[raw][doc_no][/raw]"]
[redirect url=[url]voucher.tpl?[security]&theyear=[theyear][/url]]
[/showif]

<table width=100% border=0 cellpadding=0 cellspacing=0>
[!]bgcolor=#f1f1f4[/!]



<tr>
<td  class="noprint" width=27%>&nbsp;</td>
<td  class="noprint" width=3%>&nbsp;</td>
<td width=40% class="noprint">
<img src="[fldr]/img/indent.gif" border="0" height="1" width="735"></td>
<td  class="noprint" width=3%>&nbsp;</td>
</tr>


<tr>
<td  class="noprint" width=27%>&nbsp;</td>
<td  class="noprint" width=3%>&nbsp;
</td>
<td width=40% class="noprint bottom" ALIGN=RIGHT>

		[showif "[role]"="author"]
		
			
	
		<span style="cursor:pointer;" class="optiondown">&#9660; Edit &nbsp; 
		<div class="optiondown-content top right bottom left" style="text-align:left;right: 0;min-width: 205px;">
		
		<div style="padding-top:10px;">&nbsp;</div>
		<a href="[thispage]?[security]&edit_co_name=yes&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Business Name Header">&#xf040;</span> Edit Business Name</a>
		
		<a href="[thispage]?[security]&edit_co_address=yes&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Business Name Header">&#xf040;</span> Edit Address</a>


	
		<a href="[thispage]?[security]&edit_co_telephone=yes&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Telephone No">&#xf040;</span> Edit Phone No.</a>
	
		
		<a href="[thispage]?[security]&edit_co_web_add=yes&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Web Address">&#xf040;</span> Edit Web Address</a>
	
		<a href="[thispage]?[security]&edit_co_coord=yes&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Web Address">&#xf040;</span> Edit GPS</a>	

		<a href="[thispage]?[security]&edit_footer=yes&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable" style="text-decoration:none;">[!]
		[/!]<span style="" class="fa" title="Edit Footer">&#xf040;</span> Edit Footer</a>			
		</div>
		</span> 


	
	[/showif]
</td>
<td  class="noprint" width=3%>
&nbsp;


	
</td>
</tr>




<tr><td class="noprint" valign=top>&nbsp;
<div style=padding-left:7px;">
<table cellpadding=0 cellspacing=0 border=0 width=100%>
<form method="post" action="voucher.tpl?[security]&doc=search&theyear=[theyear]">
<tr><td style="max-width:200px;padding-left:10px;">
<input type="text" name="q" value="" style="border:1px solid #000;padding:7px;width:100%;" placeholder="Voucher # or Particulars">
</td><td><div style="padding-left:20px;"><button style="padding:5px;">Search</button></div></td></tr>
</form>
</table>
[hideif "[q]"="[raw][q][/raw]"]
Search result for "[q]".
[/hideif]
<p>


<div style="[showif "[doc]"="dv"]background-color:#[if "[t]"="d"][then]303030[/then][else]eee[/else][/if];[/showif]border-radius: 25px;padding-left:25px;padding-bottom:8px;padding-top:5px;">
<li> <a href="voucher.tpl?[security]&doc=dv&theyear=[theyear]" class="printable">Disbursement Voucher</a>

</div>

<div style="[showif "[doc]"="rv"]background-color:#[if "[t]"="d"][then]303030[/then][else]eee[/else][/if];[/showif]border-radius: 25px;padding-left:25px;padding-bottom:8px;padding-top:5px;">
<li> <a href="voucher.tpl?[security]&doc=rv&theyear=[theyear]" class="printable">Receipt Voucher</a>

</div>

<div style="[showif "[doc]"="jv"]background-color:#[if "[t]"="d"][then]303030[/then][else]eee[/else][/if];[/showif]border-radius: 25px;padding-left:25px;padding-bottom:8px;padding-top:5px;">
<li> <a href="voucher.tpl?[security]&doc=jv&theyear=[theyear]" class="printable">Journal Voucher</a>



</div>

<hr>

<div style="padding-left:20px;">



Actions:<p>

[table name=sub&fields=seq,attach,size]
[listfiles path=[fldr]/client/[theclient]/[theyear]/sub/&name=[doc_no]&exact=f] 
[index]	[filename]	[size]
[/listfiles][/table]
[search table=sub&bwattachdata=[doc_no]]
[text]attach_qty=[numfound][/text]
[text]attach_size=[math][founditems]+[size][/founditems][/math][/text]
[/search]
[!][attach_size] bytes[/!]




[showif "[record_entry]"="yes"]
	[showif "[doc]"="rv"]
	<a href="tool_receipt.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&particulars=[url][particulars][/url]&amount=[amount]" style="color:[theme_link];">Custom Receipt</a><p>
	[/showif]
	[showif "[doc]"="dv"]
	<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=manage_payee" style="color:[theme_link];">Manage: biller accounts</a><p>
	[/showif]
	Attachment: 

	<i class="fa">&#xf093;</i> <a href="#" onclick="document.getElementById('id_upload').style.display='block'" style="color:[theme_link];">Upload</a> | 
	<i class="fa">&#xf07b;</i> <a href="[thispage]?[security]&modal=voucher_attach&doc_no=[doc_no]&theyear=[theyear]&doc=[doc]" style="color:[theme_link];">Manage</a>
	[attach_qty]# ([format thousands .0f][math][attach_size]/1024[/math][/format] kb)
	
	[if [search db=[fldr]/client/[theclient]/[theyear]/images.db&eqpicturedata=[attach]][numfound][/search]=0][then]no dimension[/then][else]ok[/else][/if]
	

[search db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqdoc_nodatarq=[doc_no]&eqsidedatarq=dr]
[text]total_dr=[math][founditems]+[amount][/founditems][/math][/text]
[/search]
[search db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqdoc_nodatarq=[doc_no]&eqsidedatarq=cr]
[text]total_cr=[math][founditems]+[amount][/founditems][/math][/text]
[/search]

	<p[hideif [math][total_dr]-[total_cr][/math]=0] id="error"[/hideif]>
	<i class="fa">&#xf1ec;</i> <a href="[thispage]?[security]&modal=voucher_entry&doc_no=[doc_no]&theyear=[theyear]&doc=[doc]" [!]
	[/!]style="color:[theme_link];">Journal Entry Form</a>	
	[format thousands .2f][math][total_dr]-[total_cr][/math][/format]
	[showif [math][total_dr]-[total_cr][/math]=0]ok[/showif]
	</p>
	
	<p>
	
	<i class="fa">&#xf1ec;</i> 
		
	[search db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqdoc_nodata=[doc_no]]
	[if [numfound]=0][then]
	Cash Flow: No Journal Entry
	[/then][else]

	<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=cashflow_entry" style="color:[theme_link];">[!]
	[/!][search db=[fldr]/client/[theclient]/[theyear]/cashflow.db&eqdoc_nodata=[doc_no]][!]
	[/!][if [numfound]=0][then]Categorize[/then][else]Adjust[/else][/if][/search][!]
	[/!] Cash Flow</a>
	
		[search db=[fldr]/client/[theclient]/[theyear]/cashflow.db&eqdoc_nodata=[doc_no]]
		[if [numfound]=0][then]<i class="fa">&#xf00d;</i>[/then][else]<i class="fa">&#xf00c;</i>[/else][/if]
		[/search]
	[/else][/if]
	[/search]<p>

[/showif]


[showif "[doc]"="dv"]
<i class="fa">&#xf09d;</i> 



[if [search db=[fldr]/client/[theclient]/[theyear]/ledger/[doc_no].db&neseqdata=[blank]][!]
[/!][math][founditems][hideif [countchars][amount][/countchars]=0][hideif [amount]<0]+[/hideif][/hideif][!]
[/!][amount][/founditems][/math][/search]=0][then]Check Writer[/then][else]

<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=check_write" style="color:[theme_link];">Check Writer</a>
[/else][/if]	

		
[showif "[modal]"="check_write"]ON[/showif]
[/showif]




</div>


</td><td style="padding-right:15px;" valign=top class="noprint right">
[!]previous[/!]
<div style="margin-top:100px;font-size:128px;">
[if [doc_no]=[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=[doc]][min field=doc_no][/search]][then]
<i class="fa" style="color:#ccc;">&#xf104;</i>[/then][else]
<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[math][doc_no]-1[/math]" style="text-decoration:none;color:#[if "[t]"="d"][then]ccc[/then][else]000[/else][/if];">
<i class="fa">&#xf104;</i></a>
[/else][/if]

</div>




</td><td style="padding:10px;width:720px;" align=center valign=top class="effect2 form_bg">

<div style="padding:7px;">[!]---spacer----[/!]</div>
<div[showif "[modal]"="check_write"] class="noprint"[/showif]>[!]===container start====[/!]



	[!]===============start voucher header logo======================[/!]
	
[!]=======
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]][founditems]
[!][address] [country]53 Pablo Abella Street<br>Labangon Cebu City<br>Cebu, Philippines<br>[/!]
[lat],[long]
[/founditems][/search]	
========[/!]
	
	<table width=100% cellpadding=o cellspacing=0 border=0><tr>
	
	[if [search table=client_file&eqfilenamedata=logo.png][numfound][/search]=1][then]

	<td width=150 valign=center style="padding-left:2px;">
	<img src=[fldr]/client/[theclient]/files/logo.png width=170>
	</td><td width=170 valign=center style="padding-left:7px;">
	
	[/then][else]
	
	<td width=300 valign=center style="padding-left:25px;">
	
	[/else][/if]
	
	
	[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_header&seqsort=1&seqtype=number]
	<div style="width:125px;font-size:14px;[showif [numfound]<3.1]line-height: 1.4;[/showif]">
	[uppercase][founditems][section_value]<br>[/founditems][/uppercase]
	</div>
	[/search]



	</td><td>&nbsp;</td><td align=right style="font-size:12px;padding-right:2px;">
	


	
	[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_addr&seqsort=1&seqtype=number]
	[founditems]
	[section_value]<br>
	[/founditems]
	[/search]
	
	</div>
	
	[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_tel&seqsort=1&seqtype=number&max=1]
	[founditems]
	<span class="fa">&#xf095;</span>  [section_value]
	[/founditems]
	[/search]<br>
	
	[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_web&seqsort=1&seqtype=number&max=1]
	[founditems]
	<span class="fa">&#xf108;</span>  [section_value]
	[/founditems]
	[/search]


[showif "[edit_co_web_add]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Web address</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_web&seqsort=1&seqtype=number]
		
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&update_co_web_add_voucher=yes">
		[founditems]
		<tr><td>Line [index]</td><td><input type="text" name="the[seq]" value="[section_value]" style="padding:4px;width:200px;"></td></tr>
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
[showif "[update_co_web_add_voucher]"="yes"]
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_web&seqsort=1&seqtype=number]
[replacefounditems]section_value=[interpret][the[seq]][/interpret][/replacefounditems] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/search]
[/showif]

[showif "[edit_co_telephone]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Telephone Number</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_tel&seqsort=1&seqtype=number]
		
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&update_co_telephone_voucher=yes">
		[founditems]
		<tr><td>Line [index]</td><td><input type="text" name="the[seq]" value="[section_value]" style="padding:4px;width:200px;"></td></tr>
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
[showif "[update_co_telephone_voucher]"="yes"]
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_tel&seqsort=1&seqtype=number]
[replacefounditems]section_value=[interpret][the[seq]][/interpret][/replacefounditems] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/search]
[/showif]




[showif "[edit_footer]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:800px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Tagline Footer</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=tag_line&seqsort=1&seqtype=number]
		
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&update_footer_tag_line=yes">
		[founditems]
		<tr><td>Line [index]</td><td><input type="text" name="the[seq]" value="[section_value]" style="padding:4px;width:600px;"></td></tr>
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
[showif "[update_footer_tag_line]"="yes"]
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=tag_line&seqsort=1&seqtype=number]
[replacefounditems]section_value=[interpret][the[seq]][/interpret][/replacefounditems] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/search]
[/showif]



[showif "[edit_co_address]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Address</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_addr&seqsort=1&seqtype=number]
		
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&update_co_address_voucher=yes">
		[founditems]
		<tr><td>Line [index]</td><td><input type="text" name="the[seq]" value="[section_value]" style="padding:4px;width:200px;"></td></tr>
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

[showif "[update_co_address_voucher]"="yes"]
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_addr&seqsort=1&seqtype=number]
[replacefounditems]section_value=[interpret][the[seq]][/interpret][/replacefounditems] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/search]
[/showif]


	</td><td width=80>

	[!]=====qr code======[/!]
	


	[showif "[showmap]"="no"]
no qr here
	[/showif]

[if [math][if [countchars][search db=[fldr]/client/[theclient]/pref.db&eqsection_titledata=latitude&seqsort=1&seqtype=number&max=1][founditems][section_value][/founditems][/search][/countchars]=0][then]0[/then][else]1[/else][/if][!]
[/!]+[if [countchars][search db=[fldr]/client/[theclient]/pref.db&eqsection_titledata=longitude&seqsort=1&seqtype=number&max=1][founditems][section_value][/founditems][/search][/countchars]=0][then]0[/then][else]1[/else][/if][/math]=2][then]
	
<script type="text/javascript" src="[fldr]/lib/qrcode/qrcode.js"></script>

[text]qrcode=http://www.google.com/maps/search/?api=1&query=[!]
[/!][search db=[fldr]/client/[theclient]/pref.db&eqsection_titledata=latitude&seqsort=1&seqtype=number&max=1][founditems][section_value][/founditems][/search],[!]
[/!][search db=[fldr]/client/[theclient]/pref.db&eqsection_titledata=longitude&seqsort=1&seqtype=number&max=1][founditems][section_value][/founditems][/search][/text]
	<div style=" width: 80px; padding: 5px; background-color: if "[t]"="d"][then]#000;[/then][else]#fff;[/else][/if]">
	<a href="[qrcode]" target=_blank alt="View map"><div id="address"></div></a>
	</div>
	[if "[t]"="d"][then]
	<script type="text/javascript">
	var qrcode = new QRCode("address", {
		text: "[qrcode]",
		width: 80,
		height:80,
		colorDark : "#ffffff",
		colorLight : "#000000",
		correctLevel : QRCode.CorrectLevel.H
	});
	</script>	
	[/then][else]
	<script type="text/javascript">
	var qrcode = new QRCode("address", {
		text: "[qrcode]",
		width: 80,
		height:80,
		colorDark : "#000000",
		colorLight : "#ffffff",
		correctLevel : QRCode.CorrectLevel.H
	});
	</script>
	[/else][/if]

	
[/then][else]
	<div style="height:80px;text-align:center;">
	
	<i style='margin-top:15px;font-size:48px;color:gray;' class='fa'>&#xf041;</i>
	</div>
[/else][/if]


	[!]================qr code=========[/!]


	</td>


	</tr></table>


[showif "[edit_co_name]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Business name header in voucher forms</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_header&seqsort=1&seqtype=number]
		
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&update_co_name_voucher=yes">
		[founditems]
		<tr><td>Line [index]</td><td><input type="text" name="the[seq]" value="[section_value]" style="padding:4px;width:200px;"></td></tr>
		[/founditems]
		<tr><td colspan=2><button>Save</button></td></tr>
		</form>
		
		<tr><td>Line [math][numfound]+1[/math]</td><td>add Line</td></tr>
		[/search]
		<tr><td colspan=2>Add Line</td></tr>
		</table>

		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]

[showif "[update_co_name_voucher]"="yes"]
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_header&seqsort=1&seqtype=number]
[replacefounditems]section_value=[interpret][the[seq]][/interpret][/replacefounditems] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/search]
[/showif]


[showif "[edit_co_coord]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		GPS / Coordinates</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=gps&seqsort=1&seqtype=number]
		
		<form method="post" action="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&update_coord=yes">
		[founditems]
		<tr><td>Line [index]</td><td><input type="text" name="the[seq]" value="[section_value]" style="padding:4px;width:200px;"></td></tr>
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





[showif "[update_coord]"="yes"]
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=gps&seqsort=1&seqtype=number]
[replacefounditems]section_value=[interpret][the[seq]][/interpret][/replacefounditems] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/search]
[/showif]
	[!]===============end voucher header logo======================[/!]


<div style="padding:5px;" class="top"></div>

[!]=====table sorted journal entries as to COA====[/!]
[table name=doc_entry&fields=line,entry,doc_no,side,acct_id,amount,col][search db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqdoc_nodata=[doc_no]][founditems]
[search db=[fldr]/client/[theclient]/acct_chart.db&eqacct_iddata=[acct_id]][founditems][line][/founditems][/search]	[entry]	[!]
[/!][doc_no]	[side]	[acct_id]	[amount]	[col]
[/founditems][/search][/table]

	[!]============CANCELLED STATUS===========[/!]
	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]][founditems]
	[text]cancel=[cancel][/text]
	[/founditems]
	[/search]

	<div id="cancel_content">
	
[!]=====
	[search db=[fldr]/client/[theclient]/voucher_form.db&neseqdata=[blank]]
	[founditems]
	[seq] - [doc] [doc_form]<br>
	[/founditems]
	[/search]
	
	====[/!]
	

	
		[showif "[doc]"="dv"][include [fldr]/inc/voucher/[!]
		[/!][search db=[fldr]/client/[theclient]/voucher_form.db&eqdocdata=dv][founditems][doc_form][/founditems][/search][!]
		[/!]][/showif]
		[showif "[doc]"="rv"][include [fldr]/inc/voucher/[!]
		[/!][search db=[fldr]/client/[theclient]/voucher_form.db&eqdocdata=rv][founditems][doc_form][/founditems][/search][!]
		[/!]][/showif]
		[showif "[doc]"="jv"][include [fldr]/inc/voucher/[!]
		[/!][search db=[fldr]/client/[theclient]/voucher_form.db&eqdocdata=jv][founditems][doc_form][/founditems][/search][!]
		[/!]][/showif]
	</div>
	
[!]===container end====[/!]</div>
	</td>
	<td style="padding-left:15px;" align=center valign=top class="noprint left">
	[!]next[/!]
	<div style="margin-top:100px;font-size:128px;">
	[if [doc_no]=[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdocdata=[doc]][max field=doc_no][/search]][then]
	<i class="fa" style="color:#ccc;">&#xf105;</i>[/then][else]
	<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[math][doc_no]+1[/math]" style="text-decoration:none;color:#[if "[t]"="d"][then]ccc[/then][else]000[/else][/if];">
	<i class="fa">&#xf105;</i></a>
	[/else][/if]
	</div>
	
	
	</td></tr>
	<tr class="noprint"><td>&nbsp;</td><td >&nbsp;</td><td class="top noprint">&nbsp;</td><td>&nbsp;</td></tr>
	</table>




<div class="noprint">&nbsp;</div>

</div>












[!]======actions starts========[/!]


[include [fldr]/inc/voucher/upload.txt]


[showif "[modal]"="check_write"]
<div class="noprint">
	<div style="z-index:3;display:block;padding-top:70px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;" >
	<center>
	<div style="width:800px;padding:4px;" class="modal_bg">
	<table border=0 cellpadding=7 cellspacing=0 width=100%>
	<tr><td>
	
	<button onclick="window.print()" style="padding:7px;font-size:16px;cursor:pointer;"><i class="fa">&#xf02f;</i> Prepare Check # [!]
	[/!]<b>[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]][founditems][check_no][/founditems][/search]</b> [!]
	[/!]/ Print at your own risk</button>
	
	
	</td><td align=right><span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
    [/!]style="text-decoration:none;" class="printable">&times;</a></span></td></tr>
    <tr><td colspan=2 align=center style="padding:7px;">
	[!]==============check===============[/!]
	[text]cheque=[search db=[fldr]/client/[theclient]/[theyear]/ledger/[doc_no].db&neseqdata=[blank]][!]
	[/!][math][founditems][hideif [countchars][amount][/countchars]=0][hideif [amount]<0]+[/hideif][/hideif][!]
	[/!][amount][/founditems][/math][/search][/text]
	[text]check_amt=[format .2f][cheque][/format][/text]
	[text]whole_no=[getchars start=1&end=[math][countchars][check_amt][/countchars]-3[/math]][check_amt][/getchars][/text]
	[text]dec_no=[getchars start=[math][countchars][check_amt][/countchars]-1[/math]&end=[countchars][check_amt][/countchars]][check_amt][/getchars][/text]
	[text]spell=[whole_no][/text]
	[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]]
	[founditems]
	[text]payee=[payee][/text]
	[text]check_date=[entry_date][/text]
	[/founditems]
	[/search]
	
	[include [fldr]/inc/voucher/english.txt]	

	
	
	

       
	<table border=0 cellpadding=5 cellspacing=0>
	<tr><td>
	<div style="position: relative;">
	
	[showif "[cross_check]"="yes"]
	<div id="acct_payee_bg"><div id="acct_payee_text" style="top: 35px; left: -7px;color:#000;">&nbsp; &nbsp;A/C PAYEE ONLY &nbsp; &nbsp; </div></div>
	[/showif]
	
	
	<img src=[fldr]/img/mbtc_comm.jpg style="width:738px;" class="effect1 left top right bottom">



	[hideif "[check_date]"="[raw][check_date][/raw]"]
	<div style="position: absolute;top: 43px; right: 50px; font-size:12px;color:#000;">[!]
	[/!][format days_to_date %B %d, %Y][math]{[check_date]}[/math][/format]</div>
	[/hideif]
	
	[hideif [countchars][payee][/countchars]=0]
	[hideif "[payee]"="[raw][payee][/raw]"]
	<div style="position: absolute;top:75px;left:120px;font-size:12px;color:#000;">***[uppercase][payee][/uppercase]***</div>
	[/hideif]
	[/hideif]
	
	[hideif [check_amt]=0]
	[hideif "[check_amt]"="[raw][check_amt][/raw]"]
	<div style="position: absolute;top: 75px; right: 80px; font-size:12px;color:#000;">***[format thousands 0.2f][check_amt][/format]***</div>
	
	
	<div style="position: absolute;top: 102px; left: 75px; width:650px;font-size:12px;color:#000;">
	***[uppercase][english][/uppercase][if [dec_no]=0][then] PESOS ONLY.[/then][else] PESOS & [dec_no]/100 ONLY.[/else][/if]***</div>
	[/hideif]
	[/hideif]
	
	[showif "[memo_check]"="yes"]
	<div style="position: absolute;top: 220px; left: 28px; font-size:12px;color:#000;">Check No. [check_no]</div>
	[/showif]
	
	</div>

	
	
	
	
		</td></tr>
		<tr><td>
		
			<table><tr><td>
				<table cellpadding=14 cellspacing=0 border=1 style="border-collapse:collapse;"><tr><td align=center style="font-size:14px;">
				Canon<br>PIXMA<br>iP2770 
				</td><td align=center valign=bottom><span style="font-size:48px;">A4</span><br>Paper Size
				</td><td align=center valign=bottom>
				<div class="fa" style="font-size:38px;">&#xf0f6;</div>
				<div style="padding-top:10px;">Portrait</div>
				</td><td align=center><i class="fa" style="font-size:24px;">&#xf071;</i><br>Always make sure to<br>Preview / Test before printing<br>on actual check
				</td></tr></table>
			</td><td valign=top>
				Check Options:<p>
				[if "[cross_check]"="yes"][then]<i class="fa">&#xf205;</i> 
				<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=check_write&cross_check=&memo_check=[memo_check]" class="printable">Uncross this Check</a>  
				[/then][else]<i class="fa">&#xf204;</i> 
				<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=check_write&cross_check=yes&memo_check=[memo_check]" class="printable">Cross this Check</a>
				[/else][/if]
				<p> 
				[if "[memo_check]"="yes"][then]<i class="fa">&#xf205;</i> 
				<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=check_write&cross_check=[cross_check]&memo_check=" class="printable">Hide Check No.</a>
				[/then][else]<i class="fa">&#xf204;</i> 
				<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=check_write&cross_check=[cross_check]&memo_check=yes" class="printable">Show Check No.</a>
				[/else][/if]
			</td></tr></table>
		
		</td></tr>
	</table>
	[!]==============check===============[/!]
	</td></tr></table>
			
		

	</div>
	</center>
	</div>
</div>


[!]==========check for print===============[/!]
<center>
<div class="printthis">
	<div style="width:765px;height:250px;position: relative;">
	[showif "[cross_check]"="yes"]
	<div id="acct_payee_bg"><div id="acct_payee_text" style="top: 35px; left: 0px;">&nbsp; &nbsp;A/C PAYEE ONLY &nbsp; &nbsp; </div></div>
	[/showif]
	<div style="position: absolute;top: 47px; right: 50px; font-size:12px;">[!]
	[/!][format days_to_date %B %d, %Y][math]{[check_date]}[/math][/format]</div>
	
	<div style="position: absolute;top: 78px; left: 120px; font-size:12px;">
	***[uppercase][payee][/uppercase]***</div>
	
	<div style="position: absolute;top: 75px; right: 90px; font-size:12px;">
	***[format thousands 0.2f][check_amt][/format]***</div>
	
	<div style="position: absolute;top: 110px; left: 100px; font-size:12px;">
	***[uppercase][english][/uppercase][if [dec_no]=0][then] PESOS ONLY.[/then][else] PESOS & [dec_no]/100 ONLY.[/else][/if]***</div>
	
	[showif "[memo_check]"="yes"]
	<div style="position: absolute;top: 220px; left: 28px; font-size:12px;color:#000;">Check No. [check_no]</div>
	[/showif]
	
	</div>
</div>
</center>
[!]==========check for print===============[/!]


[/showif]












[showif "[voucher_action]"="voucher_details"]
[flushcache] 
[flushdatabases]
[replace db=[fldr]/client/[theclient]/[theyear]/ledger/[doc_no].db&eqseqdata=[seq]][!]
[/!]&particulars=[url][particulars][/url]&amount=[url][grep search= &replace=][grep search=,&replace=][amount][/grep][/grep][/url][/replace] 
[redirect url=[url][thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no][/url]]
[/showif]



[showif "[modal]"="manage_payee"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:800px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>Manage Biller Accounts 
		[+add]</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
        <div style="overflow:auto;height:300px;">
		[search db=[fldr]/client/[theclient]/canned.db&nerefdata=0&refsort=1&reftype=number]
		<table border=1>
		[founditems]
		<tr><td>[label]</td><td>[pre_text]</td><td>Edit</td></tr>
		
		[/founditems]
		</table>
		[/search]
		</div>
        </td></tr>
        </table>
        <br><br>
	</div>
	</center>
	</div>
[/showif]









[showif "[modal]"="cashflow_entry"]
	<div style="z-index:3;display:block;padding-top:100px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:900px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>Cashflow Entry</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">

		[include [fldr]/inc/voucher/cash_flow_entry.txt]
        </td></tr>
        </table>	
	</div>
	</center>
	</div>
[/showif]


[showif "[modal]"="voucher_entry"]
	<div style="z-index:3;display:block;padding-top:100px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:850px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Journal Entry (<a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&modal=cashflow_entry" style="color:[theme_link];">
		[search db=[fldr]/client/[theclient]/[theyear]/cashflow.db&eqdoc_nodata=[doc_no]]
		[if [numfound]=0][then]Categorize[/then][else]Adjust[/else][/if][/search] Cash Flow</a>) 
		[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]]
		[founditems][entry_date][/founditems][/search]
		
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
		[include [fldr]/inc/voucher/entry_form.txt]
        </td></tr>
        </table>	
	</div>
	</center>
	</div>
[/showif]


[showif "[modal]"="voucher_attach"]
	<div style="z-index:3;display:block;padding-top:70px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="width:800px;;padding-left:20px;padding-right:20px;border:1px solid #000;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Attachment (<a href="[thispage]?[security]&modal=voucher_entry&doc_no=[doc_no]&theyear=[theyear]&doc=[doc]" class="printable">Journal Entry</a>)
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" [!]
        [/!]style="text-decoration:none;color:#000;">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
        =[attach_qty]
        <div style="overflow-y:auto;height:400px;width:780px;">[include [fldr]/inc/voucher/attachment_table.txt]</div>
        </td></tr>
        </table>	
	</div>
	</center>
	</div>
[/showif]




[showif "[action]"="acknow_modal"]


<div style="z-index:3;display:block;padding-top:67px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
<center>
<table border=0 cellpadding=2 cellspacing=0 bgcolor=white style="border:1px solid gray;box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2), 0 6px 20px 0 rgba(0, 0, 0, 0.19);">

<tr><td style="padding-left:17px;padding-top:14px;"><b>Acknowledgment Receipt</b>
&nbsp; 

<a href="tool_receipt.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]&entryid=[entryid]&particulars=[url][particulars][/url]&amount=[amount]"><button>custom</button></a>
</td><td align=right style="padding-right:15px;padding-top:15px;">
<a href="acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" style="text-deocration:none;color:#000;font-size:24px;"><i class="fa">&#xf00d;</i></a></td></tr>
<tr><td colspan=2 style="padding:14px;">

[include [fldr]/inc/voucher/fake_acknow.txt]

</td></tr></table>


</center>
</div>


[/showif]

[showif "[action]"="acknow"]
<h3 style="font-family:courier;">QUICK ACKNOWLEDGMENT:</h3>
[include acctg/inc/fake_acknow.txt]
[/showif]

[showif "[action]"="invoice"]
<h3 style="font-family:courier;">QUICK INVOICE:</h3>
[include acctg/inc/fake_invoice.txt]
[/showif]
[!]=======actions end======[/!]





[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]







</div></center>
</div>












<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>



</body>
</html>