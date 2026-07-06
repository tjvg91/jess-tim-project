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


<table border="0" cellpadding="0" cellspacing="0" width=100%>
<tr><td valign=top width="250">

[!]====menu====[/!]
<div style=padding:5px;">&nbsp;</div>

<div style="padding:10px;">
[if "[display]"="manage_section"][then]Manage Section[/then][else]
<a href="[thispage]?[security]&display=manage_section">Manage Section</a>
[/else][/if]
</div>

<div style="[showif "[display]"="manage_year"]background:#ddd;[/showif]padding:10px;">
[if "[display]"="manage_year"][then]Manage Year Records[/then][else]
<a href="[thispage]?[security]&display=manage_year">Manage Year Records</a>
[/else][/if]
</div>

<div style="[showif "[display]"="manage_voucherhead"]background:#ddd;[/showif]padding:10px;">
[if "[display]"="manage_voucherhead"][then]Voucher Header[/then][else]
<a href="[thispage]?[security]&display=manage_voucherhead">Voucher Header</a>
[/else][/if]
</div>


</td><td style="border:2px solid #ddd;padding:12px;height:400px;" valign=top>

[!]====Display area====
[showif "[display]"="manage_year"]Blah[/showif]
================[/!]

[showif "[display]"="manage_section"]
[search db=[fldr]/client/[theclient]/pref.db&neseqdata=[blank]]

[text]nextrefseq=[if [numfound]=0][then]1[/then][else][math][max field=seq]+1[/math][/else][/if][/text]
[/search]

[table name=ref_section&fields=n,section]
1	non_profit
2	fs_bs
3	fs_is
4	fs_cf
5	voucher_header
6	voucher_addr
7	voucher_tel
8	voucher_web
9	voucher_email
10	facebook
11	gps_lat
12	gps_long
[/table]

<table><tr><td>
<input type="hidden" name="seq" value="[nextrefseq]">


<select name="section">
<option>Section</option>
[search table=ref_section&nendata=[blank]&nsort=1&ntype=number]
[founditems]
[showif [search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=[section]][numfound][/search]=0]
<option value="[section]">[section]</option>[/showif]
[/founditems]
[/search]
</select>
</td><tr></table>

[/showif]

[showif "[display]"="manage_voucherhead"]

[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_header&seqsort=1&seqtype=number]

[hideif [numfound]=0]
[founditems]
[seq] - [section_value]<br>
[/founditems]
[/hideif]
[/search]
<p>



<table>
<tr><td>Seq</td><td width=400>Value</td></tr>
[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_addr&seqsort=1&seqtype=number]
[hideif [numfound]=0]
[founditems]
[hideif "[interpret][editclient_[seq]][/interpret]"="yes"]
<tr><td>[seq]</td><td>[section_value]</td><td>
<a href="[thispage]?[security]&display=[display]&editclient_[seq]=yes">edit</a>
</td></tr>
[/hideif]
[showif "[interpret][editclient_[seq]][/interpret]"="yes"]
<tr><td>[seq]</td>
<form method="post" action="[thispage]?[security]&display=[display]&save_section_value=yes&theseq=[seq]">
<td><input type="text" name="thisvalue" value="[section_value]" style="width:300px;"></td><td>
<a href="[thispage]?[security]&display=[display]">x</a></td></tr>
[/showif]
[/founditems]
[/hideif]
[/search]

[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_tel&seqsort=1&seqdata=number]
[founditems]
[hideif "[interpret][editclient_[seq]][/interpret]"="yes"]
<tr><td>[seq]</td><td>[section_value]</td><td>
<a href="[thispage]?[security]&display=[display]&editclient_[seq]=yes">edit</a>
</td></tr>
[/hideif]
[showif "[interpret][editclient_[seq]][/interpret]"="yes"]
<tr><td>[seq]</td>
<form method="post" action="[thispage]?[security]&display=[display]&save_section_value=yes&theseq=[seq]">
<td><input type="text" name="thisvalue" value="[section_value]" style="width:300px;"></td><td>
<a href="[thispage]?[security]&display=[display]">x</a></td></tr>
[/showif]

[/founditems]
[/search]

</table>

<p>

[showif "[save_section_value]"="yes"]
[replace db=[fldr]/client/[theclient]/pref.db&eqseqdata=[theseq]]section_value=[thisvalue][/replace]
[redirect url=[url][thispage]?[security]&display=[display][/url]]
<a href="[thispage]?[security]&display=[display]">Loading...</a>
[/showif]

<p>



<p>

[search db=[fldr]/client/[theclient]/pref.db&eqsectiondata=voucher_web&seqsort=1&seqdata=number]
[founditems]
[seq] - [section_value]<br>
[/founditems]
[/search]

[/showif]



[showif "[display]"="manage_year"]
<h1>Manage Year Records</h1>
<table cellpadding=7 cellspacing=0 border=0><tr><td valign=top>
	[search table=myyearfolder&neyr_folderdata=[blank]&deyr_foldersort=1&yr_foldertype=number]
	<table border=1 cellpadding=7 cellspacing=0 style="border-collapse:collapse;">
	[founditems]
	<tr><td>[index]</td><td>
	<a href="[thispage]?[security]&c=[c]&theyear=[yr_folder]">[yr_folder]</a>
	</td><td align=center>[showif [yr_folder]=[theyear]]&#10003;[/showif]</td><td>
	[if [search db=[fldr]/client/[theclient]/tuig.db&eqtuigdata=[yr_folder]][numfound][/search]=0][then]
	<i class="fa">&#xf204;</i> 
	<a href="[thispage]?[security]&theyear=[theyear]&action=publish_year&audit_year=[yr_folder]">Publish</a>
	[/then][else]
	<i class="fa">&#xf205;</i> 
	<a href="[thispage]?[security]&theyear=[theyear]&action=unpublish_year&audit_year=[yr_folder]">Unpublish</a> (public)
	[/else][/if]
	</td></tr>
	[/founditems]
	</table>
	[/search]
</td><td valign=top>
Add Year:</td><td valign=top>
[table name=folder_years&fields=what_year]
[loop start=2018&end=[math][format days_to_date %Y][math]{[date]}[/math][/format]+1[/math]&advance=1]
[index]
[/loop][/table]
		<form method="post" action="[thispage]?[security]&client_action=create_yearfolder">
		<select name="tuig_folder" style="padding:2px;">
		[search table=folder_years&newhat_yeardata=[blank]&dewhat_yearsort=1&what_yeartype=number]
		<option></option>
		[founditems]
		[showif [search table=myyearfolder&eqyr_folderdata=[what_year]][numfound][/search]=0]
		<option value="[what_year]">[what_year]</option>[/showif]
		[/founditems]
		[/search]
		</select>
		<button>Create</button>
		</form>
</td></tr>
</table>
[/showif]



</td></tr>
</table>




[!]======ACTIONS=====[/!]

[showif "[action]"="publish_year"]
[append db=[fldr]/client/[theclient]/tuig.db]tuig=[audit_year][/append] 
[redirect url=[url][thispage]?[security]&display=manage_year[/url]]
[/showif]
[showif "[action]"="unpublish_year"]
[delete db=[fldr]/client/[theclient]/tuig.db&eqtuigdata=[audit_year]]
[redirect url=[url][thispage]?[security]&display=manage_year[/url]]
[/showif]

[include [fldr]/inc/create_yearfolder.txt]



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