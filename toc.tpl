
<!HAS_WEBDNA_TAGS>[!]
[/!][include folder.txt][!]
[/!][listwords delimiters=/&words=[thisurl]][!]
[/!][text]thispage=[word][/text][!]
[/!][/listwords][!]


[/!][include [fldr]/inc/002_profile.txt][!]


[/!]<!DOCTYPE html>
<html>
<meta charset="UTF-8" />
<head>
<title>TOC: Clients</title>
[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]
</head>
<body>


[text]thisclient_mgt=[search db=[fldr]/data/role.db&eqsectiondata=client_mgt][founditems][!]
[/!][interpret][[role]][/interpret][/founditems][/search][/text]



[table name=toc_docs&fields=seq,doc,doc_label,access]
101	client	clients	yes
102	user	users	[showif "[thisclient_mgt]"="edit"]yes[/showif][!]for_agent[/!]
103	role	roles	[showif [search table=client_role&eqrolesdata=[role]][numfound][/search]>0]yes[/showif]
104	bg	background	[showif "[thisclient_mgt]"="edit"]yes[/showif][!]for_agent[/!]
105	session	sessions	[showif "[thisclient_mgt]"="edit"]yes[/showif][!]for_agent[/!]
106	maint	maintenance	[showif "[thisclient_mgt]"="edit"]yes[/showif][!]for_agent[/!]
107	dir	directory	[showif [search table=client_role&eqrolesdata=[role]][numfound][/search]>0]yes[/showif]
108	note	Notes	[showif [search table=client_role&eqrolesdata=[role]][numfound][/search]>0]yes[/showif]
109	voucher	vouchers	[showif "[role]"="author"]yes[/showif]
110	beta	Beta	[showif "[role]"="author"]yes[/showif]
[/table]


[!]=======
[search table=toc_docs&neseqdata=[blank]]
[founditems]
<a id="[doc]"></a>[doc]
[/founditems]
[/search]
==========[/!]








<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>

<div style="padding-bottom:43px;"></div>



<div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[!]================CONTENT STARTS============[/!]








<h1><a href="tel:09224556265" class="printable">ADMIN</a> secure? [issecureclient]</h1>




		

[!]========toc menu start============[/!]
[showif [raw][thedoc][/raw]=[thedoc]][text]thedoc=client[/text][/showif]


[!]<div style="padding:2px;white-space: nowrap;" class="scrollnav">[/!]
<div style="padding:2px;white-space: nowrap;overflow:auto;">
<table cellpadding=0 cellspacing=0 border=0><tr>
<td style="padding:10px;">&nbsp;</td>
[search table=toc_docs&neseqdata=[blank]&seqsort=1]
[founditems]
[showif "[access]"="yes"]
<td style="padding-left:20px;padding-right:20px;text-align:center;border:1px solid [if "[t]"="d"][then]#191919;[/then][else]#fff;[/else][/if][!]
[/!][showif "[thedoc]"="[doc]"]background-color:[tabselect];[/showif]" class="toc_tab">

<a href="[thispage]?[security]&thedoc=[doc][!]#[doc][/!]" target=_top style="text-decoration:none;color:[theme_link];" class="printable">[!]
[/!][capitalize][doc_label][/capitalize]</a>


[showif "[doc]"="session"][search db=[fldr]/data/logger.db&neseqdata=[blank]]
[hideif [numfound]=0]
<span style="border-radius:7px;padding:2px;border:1px solid #000;"[showif [numfound]>10] id="error"[/showif]>[numfound]</span>
[/hideif]
[/search][/showif]
[!]---remove anchor---<a name="[doc]"></a>[/!]
</td>
[/showif]
[/founditems]
[/search]
</tr></table>
</div>

[!]========toc menu ends============[/!]

<h2>System</h2>
platform =[platform]<br>
WebDNA Version =[version]

<div style="padding:5px;"></div>

[!]=====TOC Container starts======[/!]
<div style="[toc_active];padding:10px;" class="left right bottom top">
<div style="overflow-x:auto;">

<style>
.auto-grid {
  --auto-grid-min-size: 16rem;
  
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(var(--auto-grid-min-size), 1fr));
  grid-gap: 20px;

}
.client {
  padding: 3rem 1rem;
  border-radius:15px;
  text-align: center;
  font-size:2.5rem;
  background: #fff;
  border:1px solid #ccc;
  box-shadow: 2px 2px 6px 0px  rgba(0,0,0,0.3);
}
.cell-1 {
  background: orangered;
}
.cell-2 {
  background: royalblue;
}
.cell-3 {
  background: gold;
}
.cell-4 {
  background: blueviolet;
}
.cell-5 {
  background: limegreen;
}
.cell-7 {
  background: coral;
}
.cell-8 {
  background: lightseagreen;
}
.cell-9 {
  background: maroon;
}
</style>


[showif "[thedoc]"="client"]
	[if "[role]"="member"][then]
	grid
		[search db=[fldr]/data/client_u.db&equiddata=[uid]]
		[numfound]
		<div class="auto-grid">[founditems]
		<div class="client cell-[index]">
					[search db=[fldr]/data/client.db&eqclient_iddata=[client_id]]
		
					[founditems]
					
					<a href="main.tpl?keyid=[keyid]&session=[session]&c=[public_id]" style="color:#fff;text-decoration:none;">[logo]</a>
					
					[/founditems]
		
					[/search]
		</div>
		[/founditems]</div>
		[/search]
	[/then][else]
	[include [fldr]/inc/toc_client.txt]
	[/else]
	[/if]
[/showif]

[showif "[thedoc]"="user"]
	[include [fldr]/inc/toc_user.txt]
[/showif]

[showif "[thedoc]"="role"]

	ROLES [role]<p>
	<table border=1 cellpadding=4 cellspacing=0>
	<tr>
	[listfields db=[fldr]/data/role.db]
	<th[showif "[role]"="[fieldname]"] bgcolor=orange[/showif]>[fieldname]</th>
	[/listfields]
	</tr>
	[search db=[fldr]/data/role.db&ne[role]data=[blank]&seqsort=1&seqtype=number][founditems]
	<tr>
	[listfields db=[fldr]/data/role.db]
	<td>[interpret][[fieldname]][/interpret]</td>
	[/listfields]
	</tr>
	[/founditems][/search]
	
	</table>
[/showif]


[showif "[thedoc]"="voucher"][include [fldr]/inc/toc_voucher.txt][/showif]

[showif "[thedoc]"="bg"][include [fldr]/inc/toc_bg.txt][/showif]

[showif "[thedoc]"="session"]
	SESSIONS:<p>
	[include [fldr]/inc/toc_session.txt]
	<pre>
	Background:
	Manage Online Users:
	Manage: Temp Folder
	Manage Logs (log.db) turn ON/OFF
	turn OFF users except author, esp to update DB's/
	 / give alert for timed shut off, lock login page
	 / force logout, alert in loginpage of status
	Machine Stats: memory / platform
	Reset/Flush DB
	check all files present
	
	Running Mode: [if [ipaddress]=127.000.000.001][then][!]
	[/!]Developer[/then][else]Server[/else][/if] Version
	Product: [product]
	Version: [version]
	Platform: [capitalize][platform][/capitalize]
	Browser: [browsername]
	
	
	Ubuntu Linux 18.04.6
	Apache Webserver
	Apache version 2.4.29 
	
	</pre>
	<hr>
	
	<pre>
	[shell]ls -l[/shell]
	</pre>
	<hr>
	<pre>
	[dos]dir c:[/dos]
	</pre> 
[/showif]

[showif "[thedoc]"="maint"]

[table name=clientpref&fields=seq,pref_set,pref_val]
1	background	
2	coa_hide	
3	voucher_sort	
[/table]

client_pref.db, should contain...<br>

[search table=clientpref&neseqdata=0&seqsort=1&seqtype=number]
[numfound] files
<table border=1>
<tr><th>seq</th><th>pref_set</th><th>pref_val</th></tr>
[founditems]
<tr><td>[seq]</td><td>[pref_set]</td><td>[pref_val]</td></tr>
[/founditems]
</table>
[/search]

[text]stamp=[math]{[date]}[/math][/text]

<a href="[thispage]?[security]&backup=zip&thedoc=maint">Back-up/Zip "[fldr]/css/" folder as "backup_[stamp].zip"</a>
<br>
[showif "[backup]"="zip"]
[shell]
zip [fldr]/temp/backup_[stamp].zip [listfiles path=[fldr]/css/][filename] [/listfiles] 
[/shell]
<br><a href="[fldr]/temp/backup_[stamp].zip">Download [fldr]/temp/backup_[stamp].zip</a>
[/showif]


[/showif]

[showif "[thedoc]"="dir"]
	DIRECTORY<br>
	[include [fldr]/inc/toc_dir.txt]
	<hr>
	<p>
	file integrity - check missing files to halt, with bypass option<br>
	recursive DIR<br>
	create data folder of client<br>
	create url folder
[/showif]


[showif "[thedoc]"="note"]
	My Notes<p>
	
	Recorders can only create basic (DV & RV) vouchers, and manage cash flow posting (both bank & books), and reconciliation, control ext auditor/tax mapp year record access<p>
	
	Accountant can do full accounintg and access control<p>
	
	<b>External auditors / BIR Tax mapper</b> will be available when Activated, auto-expire by the client & on what year to access
	 <p>
	If coa=edit then edit else view/edit if demo mode<p>
	
	
	COA, acct_id (not for human use) can be Added or inserted ABOVE an exsiting account or move up & down one acct line at a time, editable, re-index<p>
	
	Particular items in DV limited to 11 lines only, whereas Journal entries is limited to 7 entries.
	
	<hr>
	<pre>
	Jared Birchall
	
	https://www.swfinstitute.org/fund-rankings/family-office
	https://comptroller.texas.gov
	https://opencorporates.com (transparent data)
	https://www.visymo.com/
	https://andsimple.co
	https://andsimple.co/guides/guide-to-family-offices/
	www.toptal.com/
	------------------
	BOT doesn't necessarily have real executive powers, but was only added to RCBCCI paperwork as a elgal convenience.
	
	</pre>
[/showif]


[showif "[thedoc]"="beta"]
<ul>
<li> <a href="uploader_ajax/index.html" target=_blank class="printable">Ajax Uploader</a> <i class="fa">&#xf14c;</i>
</ul>
<p>


[/showif]

</div></div>
[!]=====TOC Container ends======[/!]

[showif "[role]"="author"]
<p><a href="nav2.htm?[security]" target=_blank>Nav2</a></p>
<p><a href="template.tpl?[security]" target=_blank>Template</a></p>

<p><a href="template_fix.tpl?[security]" target=_blank>Template (fix footer)</a></p>

<a href="pax.htm?[security]">pax</a>
[/showif]



[!]================CONTENT ENDS============[/!]
</div></center>
</div>

[showif "[role]"="author"]
	<hr>
	<a href="[thispage]?[security]&move_file=yes">Move Files</a>
	[showif "[move_file]"="yes"]
	[listfiles path=box/] 
	*movefile from=box/[filename]&to=[fldr]/client/50008/files/card/[filename]*
	<br>
	[/listfiles]
	<a href="[thispage]?[security]">ok</a>
	[/showif]
	<br>
	
	<a href="[thispage]?[security]&clone_file=yes">Clone Files</a>
	
	[showif "[clone_file]"="yes"]
	<a href="[thispage]?[security]">ok</a>
	
	*copyfile from=[fldr]/client/50008/files/card/1000000115.db&to=box/1000000115.db*
	
	[/showif]
	<hr>

[/showif]
[!]
[include toc_ins.txt]
[/!]
















<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>

</body>
</html>