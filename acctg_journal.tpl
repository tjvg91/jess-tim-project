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



<div class="noprint">
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
[founditems]<h1>[title]</h1>[/founditems][/search]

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


[include [fldr]/inc/calendar_table.txt]
[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&neseqdata=[blank]&deentry_datesort=1&entry_datetype=date]
[text]lastvoucherdate=[founditems][showif [index]=1][entry_date][/showif][/founditems][/text]
[/search]





<table width=100% border=0 cellpadding=0 cellspacing=0>

<tr class="noprint"><td coslpan=3><div style="padding:2px;">&nbsp;</div></td></tr>

<tr class="noprint">
<td width=30%>&nbsp;</td>
<td width=40%>




[showif "[yr_folder]"="[raw][yr_folder][/raw]"][text]yr_folder=[theyear][/text][/showif]


Month: 


[search table=calendar&nebuwandata=[blank]&buwansort=1&buwantype=number]

<select size="1" onChange="location=this.options[this.selectedIndex].value">
[founditems]
[hideif [buwan]>[format days_to_date %m][math]{[lastvoucherdate]}[/math][/format]]
<option value="[thispage]?[security]&theyear=[yr_folder]&thismonth=[buwan]"[showif [thismonth]=[buwan]] selected[/showif]>[m_full]</option>
[/hideif]
[/founditems]
</select>
[/search]


Year

[if "[acctgyear_limit]"="y"][then]

	[showif "[role]"="ext_aud"]
	[search db=[fldr]/client/[theclient]/tuig.db&netuigdata=[blank]&detuigort=1&tuigtype=number]
	<select size="1" onChange="location=this.options[this.selectedIndex].value">
	[founditems]
	<option value="[thispage]?[security]&c=[c]&theyear=[tuig]"[showif [tuig]=[theyear]] selected[/showif]>[tuig]</option>
	[/founditems]
	</select>
	[/search]
	[/showif]

	[showif "[role]"="custom"]
	[search db=[fldr]/client/[theclient]/tuig_cust.db&netuigdata=[blank]&detuigort=1&tuigtype=number]
	<select size="1" onChange="location=this.options[this.selectedIndex].value">
	[founditems]
	<option value="[thispage]?[security]&c=[c]&theyear=[tuig]"[showif [tuig]=[theyear]] selected[/showif]>[tuig]</option>
	[/founditems]
	</select>
	[/search]
	[/showif]

[/then][else]
	[search table=myyearfolder&neyr_folderdata=[blank]&deyr_foldersort=1&yr_foldertype=number]
	<select size="1" onChange="location=this.options[this.selectedIndex].value">
	[founditems]
	<option value="[thispage]?[security]&theyear=[yr_folder]"[showif [yr_folder]=[theyear]] selected[/showif]>[yr_folder]</option>
	[/founditems]
	</select>
	[/search]
[/else][/if]

</td>
<td width=30%>&nbsp;</td></tr>


<tr class="noprint"><td coslpan=3><div style="padding:2px;">&nbsp;</div></td></tr>

<tr>
<td class="noprint" width=30%>&nbsp;</td>
<td width=40% align=center>
<div style="width:715px;">
[include [fldr]/inc/voucher/journal_entries.txt]
</div>
</td><td width=30% class="noprint">&nbsp;</td></tr>


<tr class="noprint">
<td class="noprint" width=30%>&nbsp;</td>
<td width=40% style="border-bottom:1px solid #000;" align=center class="effect1 left right">
&nbsp;
</td><td width=30% class="noprint">&nbsp;</td></tr>


<tr class="noprint"><td colspan=3><div style="padding:2px;">&nbsp;</div></td></tr>

<tr class="noprint">
<td width=30%>&nbsp;</td>
<td width=40%>
Month: 
[search table=calendar&nebuwandata=[blank]&buwansort=1&buwantype=number]

[founditems]
[hideif [buwan]>[format days_to_date %m][math]{[lastvoucherdate]}[/math][/format]]
<span style="padding:4px;border:1px solid #000;[hideif [themonth]=[buwan]] background-color:#ccc;[/hideif]">
<a href="[thispage]?[security]&theyear=[yr_folder]&themonth=[buwan]">[m_init]</a></span>
[/hideif]
[/founditems]
[/search]



&nbsp; &nbsp; 
<span style="padding:4px;border:1px solid #000;background-color:#ccc;">[theyear]</span>

</td>
<td width=30%>&nbsp;</td></tr>


<tr class="noprint"><td coslpan=3><div style="padding:25px;">&nbsp;</div></td></tr>





</table>

[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]










[showif "[thesite]"="demo"]
<h2>This is a Second Build. A Multi Client Version.</h2>
<ul>
<li> A Voucher system built for churches.</li>
<li> Progressive Web Application</li>
</ul>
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