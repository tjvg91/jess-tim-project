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

	[search db=[fldr]/client/[theclient]/acct_chart.db&eqacct_iddata=[acct_id]]
	[hideif [numfound]=0] &#151; [/hideif]
	[founditems]
	[acct_title] [sub_ledger]
	[/founditems]
	[/search]

</title>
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

<h1 class="noprint">[theyear] / <a href="coa.tpl?[security]&theyear=[theyear]" class="printable">CoA</a> / Ledger: 
	[search db=[fldr]/client/[theclient]/acct_chart.db&eqacct_iddata=[acct_id]]
	[founditems][acct_title] [sub_ledger][/founditems]
	[/search]</h1>





[table name=t_account&fields=entry,col,tag,entry_date,check_no,doc,doc_no,side,amount,desc]
[search db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqacct_iddatarq=[acct_id]][founditems]
[entry]	[col]	[tag]	[!]
[/!][search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]][founditems][!]
[/!][entry_date]	[check_no][/founditems][/search]	[!]
[/!][doc]	[doc_no]	[side]	[amount]	[!]
[/!][search db=[fldr]/client/[theclient]/[theyear]/voucher.db&eqdoc_nodata=[doc_no]][founditems][!]
[/!][url][desc][/url][/founditems][/search]
[/founditems][/search][/table]


[text]default_side=[search db=[fldr]/client/[theclient]/acct_chart.db&eqacct_iddata=[acct_id]][founditems][default_bal][/founditems][/search][/text]



[search table=t_account&neentrydata=[blank]&entry_datesort=1&entry_datetype=date&doc_nosort=2&doc_notype=number]
<table border=0 cellpadding="0" cellspacing="0">
<tr><td class="left top right" align=center style="font-family:sans-serif;font-size:12px;min-width:700px;padding:15px;font-weight:bold;">
	
	[search db=[fldr]/client/[theclient]/acct_chart.db&eqacct_iddata=[acct_id]]
	[founditems]
		[hideif "[action]"="edit_acct"]
		[acct_title] [sub_ledger] ([if "[default_bal]"="dr"][then]Debit[/then][else]Credit[/else][/if] Balance) 
		
		<i class="fa">
		[if "[voucher]"="edit"][then]<a href="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]&action=edit_acct" [!]
		[/!]class="noprint printable" style="text-decoration:none;" title="Edit Account Title">&#xf040; </a>[/then][else]
		<span style="cursor:not-allowed;" class="noprint">&#xf040; [/else][/if]
		</i> &nbsp; 
		[/hideif]
		[showif "[action]"="edit_acct"]
		<table cellpadding=0 cellspacing=0 border=0>
		<tr><form method="post" action="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]">
		<td>
		<input type="hidden" name="command" value="replace">
		<input type="hidden" name="template" value="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]">
		<input type="hidden" name="db" value="[fldr]/client/[theclient]/acct_chart.db">
		<input type="hidden" name="eqacct_iddata" value="[acct_id]">
		<input name="acct_title" value="[acct_title]" placeholder="Account Title">
		<input name="sub_ledger" value="[sub_ledger]" placeholder="Sub Account">
		<select name="default_bal">
		<option value="dr"[showif "[default_bal]"="dr"] selected[/showif]>Debit Balance</option>
		<option value="cr"[showif "[default_bal]"="cr"] selected[/showif]>Credit Balance</option>
		</select>
		 
		
		
		<input name="label" value="[label]" placeholder="Label">
		</td><td>
		[!]<input type="submit" value="save">[/!]
		<button>Save <i class="fa">&#xf17a;</i> </button></form>
		<a href="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]"><button>Cancel</button></a>
		</td></tr></table>
		[/showif]
		[text]default_bal=[default_bal][/text]
		
		
		
	
	[search db=[fldr]/client/[theclient]/cash.db&eqbank_acct_nodata=[label]]
	[hideif [numfound]=0]
	<br>[founditems][bank_name], [branch] - [bank_acct_no]
	[/founditems][/hideif]
	[/search]
		
	[/founditems]
	[/search]
	

	

	[search db=[fldr]/client/[theclient]/[theyear]/budget.db&eqacct_iddata=[acct_id]]
	[hideif [numfound]=0]
	<br><b>Account Budget</b> =
	[/hideif]
	[founditems]
	[format thousands .2f][amount][/format]
	[/founditems]
	[/search]



[if "[excel]"="[raw][excel][/raw]"][then]
<a href="[thispage]?[security]&excel=yes&theyear=[theyear]&acct_id=[acct_id]">[!]
[/!]<button><i class="fa">&#xf1c3;</i> &nbsp; Export to Excel (<small>XLS</small>) file</button></a>
[/then][else]


[!]=============modal===========[/!]
	<div style="z-index:3;display:block;padding-top:100px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:800px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>File Export</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]" [!]
        [/!]style="text-decoration:none;color:#000;">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">


			<table cellpadding=25 cellspacing=0 border=0><tr><td valign=top class="fa" style="font-size:48px;">&#xf1c3;</td><td valign=top>
			Download / Open: 
			[text]temp_file=[math]{[date]}[/math][math]{[time]}[/math][/text]
			<a href="[fldr]/temp/[temp_file].xls" class="printable">[temp_file].xls</a>
			<p>
[writefile [fldr]/temp/[temp_file].xls][search db=[fldr]/client/[theclient]/acct_chart.db&eqacct_iddata=[acct_id]][!]
[/!][founditems][acct_title] [sub_ledger][/founditems][/search]
Date	Folio	Particulars	Debit	Credit	Balance
[founditems][math date]{[entry_date]}[/math]	[uppercase][doc][/uppercase]-[doc_no]	[unurl][desc][showif "[doc]"="dv"], [check_no][/showif][/unurl]	[!]
[/!][showif "[side]"="dr"][format thousands .2f][math][amount][/math][/format][/showif]	[!]
[/!][showif "[side]"="cr"][format thousands .2f][math][amount][/math][/format][/showif]	[!]
[/!][search table=t_account&neentrydata=[blank]&entry_datesort=1&entry_datetype=date&doc_nosort=2&doc_notype=number&max=[index]][!]
	[/!][if [math][founditems][if "[side]"="[default_bal]"][then]+[/then][else]-[/else][/if]([math][amount][/math])[/founditems][/math]<0][then][!]
	[/!]-[format thousands .2f][!]
	[/!][math]([founditems][if "[side]"="[default_bal]"][then]+[/then][else]-[/else][/if]([math][amount][/math])[/founditems])*-1[/math][!]
	[/!][/format][!]
	[/!][/then][else][!]
	[/!][format thousands .2f][!]
	[/!][math][founditems][if "[side]"="[default_bal]"][then]+[/then][else]-[/else][/if]([math][amount][/math])[/founditems][/math][!]
	[/!][/format][!]
	[/!][/else][/if][!]
	[/!][/search]
[/founditems][/writefile]
		<a href="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]"><button>Close</button></a>
			</td></tr>
			</table>

	
        </td></tr>
        </table>	
	</div>
	</center>
	</div>
[!]=============modal===========[/!]

[/else][/if]


</td></tr>

<tr><td class="right">




<table border=0 cellpadding="7" cellspacing="0" style="font-family:sans-serif;font-size:12px;width:100%;">

<thead><th class="top left bottom" align=center>Date</th><th class="top left bottom" align=center>Folio</th><th class="top left bottom" align=center>Particulars</th>
<th class="top left bottom" align=center>Debit</th>
<th class="top left bottom" align=center>Credit</th><th class="top left bottom" align=center>Balance</th></thead>

[founditems]
<tr><td class="left bottom" align=center>

[math date]{[entry_date]}[/math]</td><td class="left bottom" align=center>

<a href="acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable">[!]
[/!][uppercase][doc][/uppercase]-[doc_no]</a>

</td><td class="left bottom">
<a href="acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[doc_no]" class="printable">

[if [countchars][tag][/countchars]=0][then][!]
[/!][unurl][desc][/unurl][/then][else][!]
[/!][search db=[fldr]/client/[theclient]/[theyear]/ledger/[doc_no].db&eqseqdata=[tag]][founditems][!]
[/!][particulars][/founditems][/search][!]
[/!][/else][/if]</a>[!]
[/!][showif "[doc]"="dv"] - [check_no][/showif]


<span class="top right bottom left" style="padding: 1px 10px;border-radius:15px;">[!]
[/!]<a href="[thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[doc_no]" class="printable">[!]
[/!][if [countchars][tag][/countchars]=0][then]No Tag[/then][else]Tagged[/else][/if]</a></span>
</td>




<td class="left bottom" width=110 align=right>[showif "[side]"="dr"][format thousands .2f][math][amount][/math][/format][/showif]</td>
<td class="left bottom" width=110 align=right>[showif "[side]"="cr"][format thousands .2f][math][amount][/math][/format][/showif]</td>





<td class="left bottom" align=right width=110>

[search table=t_account&neentrydata=[blank]&entry_datesort=1&entry_datetype=date&doc_nosort=2&doc_notype=number&max=[index]]



		[if [math][founditems][if "[side]"="[default_bal]"][then]+[/then][else]-[/else][/if]([math][amount][/math])[/founditems][/math]<0][then]
		([format thousands .2f]
		[math]([founditems][if "[side]"="[default_bal]"][then]+[/then][else]-[/else][/if]([math][amount][/math])[/founditems])*-1[/math]
		[/format])
		[/then][else]
		[format thousands .2f]
		[math][founditems][if "[side]"="[default_bal]"][then]+[/then][else]-[/else][/if]([math][amount][/math])[/founditems][/math]
		[/format]&nbsp;
		[/else][/if]

	[/search]

</td></tr>
[/founditems]
<tr><td colspan=6 class="left bottom printthis" style="font-size:10px;">
<span class="fa">&#xf071;</span>&nbsp; Accessed & printed by: 
[search db=[fldr]/data/uid.db&equiddata=[uid]][founditems]
[capitalize][first_name] [middle_name] [last_name][/capitalize]
[/founditems][/search] 
on [date] @ [time format=%I:%M:%S %p] | 
[search db=[fldr]/tala/[session].dna&neuiddata=[blank]]
[founditems]using [the_os] ([screen]) with IP address: [the_ip]
[/founditems]
[/search]
</td></tr>
</table>

</td></tr></table>
[/search]




[showif "[tag_this_entry]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		[uppercase][doc][/uppercase] 
		<a href="acctg_form.tpl?[security]&theyear=[theyear]&doc=[doc]&doc_no=[the_doc_no]" class="printable">[!]
		[/!][the_doc_no]</a></td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&acct_id=[acct_id]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=0 cellspacing=0>
		<tr><td style="padding:10px;" class="top">

		
		[search db=[fldr]/client/[theclient]/[theyear]/ledger/[the_doc_no].db&neseqdata=[blank]&seqsort=1&seqtype=number]
		<table border=1 cellpadding=7 cellspacing=0>
		[founditems]

	[hideif "[edit_label]"="[seq]"]
		<tr><td>[seq]</td><td>[particulars]</td><td align=right>[format thousands .2f][amount][/format]</td><td align=center>
		[search db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqacct_iddatarq=[acct_id]&eqdoc_nodatarq=[the_doc_no]&eqtagdatarq=[seq]]
		[if [numfound]=0][then]
		<a href="[thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][!]
		[/!]&push_select=yes&this_seq=[seq]"><button>select</button></a>
		[/then][else]
		<span class="remarks">
		<span class="top right bottom left" style="padding:2px 4px; border-radius:15px;">
		<i class="fa">&#xf00c;</i> <a href="[thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][!]
		[/!]&push_unselect=yes&this_seq=[seq]" class="printable">untag</a></span></span>
		[/else][/if][/search]
		</td><td>
		<a href="[thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][!]
		[/!]&edit_label=[seq]" class="printable"><i class="fa">&#xf040</i></a></td></tr>
	[/hideif]
	[showif "[edit_label]"="[seq]"]
		<tr><td>[seq]</td>
		<form method="post" action="[thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][!]
		[/!]&update_label=yes&this_seq=[seq]">
		<td>
		<input type="text" name="this_particulars" value="[particulars]" style="width:100%;">
		</td><td align=right>[format thousands .2f][amount][/format]</td><td>
		<button>Save</button></td>
		</form>
		<td align=center>
		<a href="[thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no]" class="printable">[!]
		[/!]<i class="fa">&#xf00d;</i></a></td></tr>
	[/showif]

		[/founditems]
		</table>
		[/search]
		</td></tr></table>

[showif "[update_label]"="yes"]
[replace db=[fldr]/client/[theclient]/[theyear]/ledger/[the_doc_no].db&eqseqdata=[this_seq]]particulars=[url][this_particulars][/url][/replace]
[redirect url=[url][thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][/url]]
[/showif]
		
[showif "[push_select]"="yes"]
updating...
[replace db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqacct_iddatarq=[acct_id]&eqdoc_nodatarq=[the_doc_no]][!]
[/!]tag=[this_seq][/replace]
[redirect url=[url][thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][/url]]
[/showif]


[showif "[push_unselect]"="yes"]
updating...
[replace db=[fldr]/client/[theclient]/[theyear]/journal_entry.db&eqacct_iddatarq=[acct_id]&eqdoc_nodatarq=[the_doc_no]][!]
[/!]tag=[/replace]
[redirect url=[url][thispage]?[security]&tag_this_entry=yes&theyear=[theyear]&acct_id=[acct_id]&doc=[doc]&the_doc_no=[the_doc_no][/url]]
[/showif]

		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]

[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]



</div></center>

</div>


<div class="noprint" style="height: 100px;"></div>








<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>