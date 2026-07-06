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




<div style="overflow-x:auto;">

<br>Editor = [showif "[coa]"="edit"]Edit COA [/showif]

[!]============content starts=================[/!]

<h1>Admin Settings ([role])</h1>



client_mgt=[client_mgt]<p>

for users when role is "custom"
<br>

[!]=======add existing custom uid====[/!]

<form method="post" action="[thispage]?[security]&append_custom_uid=yes">

[search db=[fldr]/data/client_u.db&eqclient_iddata=[theclient]]
<select name="thisuid" required>
<option></option>
[founditems]
[showif [search db=[fldr]/client/[theclient]/role_local.db&equiddata=[uid]][numfound][/search]=0]
	<option value="[uid]">[uid] 
		[search db=[fldr]/data/uid.db&equiddata=[uid]][founditems]
		([if [countchars][nick][/countchars]=0][then][first_name][/then][else][nick][/else][/if])
		[/founditems][/search]
	</option>
[/showif]
[/founditems]
</select>

[/search]

[search db=[fldr]/data/role.db&neseqdata=[blank]&seqsort=1&sectype=number]

<select name="thissection" required>
<option></option>
[founditems]
<option value="[section]">[section]</option>
[/founditems]
</select>
[/search]

<select name="thisright" required>
<option><option>
<option value="edit">Edit</option>
<option value="view">View</option>
</select>

<input name="thisclient_id" value="[theclient]">
<button>Save</button>
</form>




[showif "[append_custom_uid]"="yes"]
[append db=[fldr]/client/[theclient]/role_local.db][!]
[/!]section=[thissection][!]
[/!]&seq=[search db=[fldr]/client/[theclient]/role_local.db][!]
[/!][if [numfound]=0][then]1[/then][else][math][max field=seq]+1[/math][/else][/if][!]
[/!][/search][!]
[/!]&uid=[thisuid][!]
[/!]&client_id=[thisclient_id][!]
[/!]&right=[thisright][!]
[/!][/append]
[redirect url=[url][thispage]?[security][/url]]
[/showif]


[search db=[fldr]/client/[theclient]/role_local.db&neuiddata=[blank]&uidsumm=t]
<table border=1>
[founditems]
<tr><td>[index]</td><td>[uid]
[search db=[fldr]/data/uid.db&equiddata=[uid]][founditems]

([if [countchars][nick][/countchars]=0][then][first_name][/then][else][nick][/else][/if])

[/founditems][/search]
</td><td>
<a href="[thispage]?[security]&addmorerights=yes"><button>add</button></a></td><td>
	<table>
	[search db=[fldr]/client/[theclient]/role_local.db&equiddata=[uid]]
	[founditems]
	<tr><td>
	[client_id]</td><td>[section]</td><td>[right]</td><td>del/edit</td></tr>
	[/founditems]
	
	[showif "[addmorerights]"="yes"]
	<form method="post" action="[thispage]?[security]&append_more_right=yes">
	<tr><td><input type="hidden" name="thisclient_id" value="[theclient]">
	<input type="hidden" name="thisuid" value="[uid]">
	[client_id]</td><td>
	[search db=[fldr]/data/role.db&neseqdata=[blank]&seqsort=1&sectype=number]
	<select name="thissection" required>
	<option></option>
	[founditems]
	[showif [search db=[fldr]/client/[theclient]/role_local.db&eqsectiondata=[section]][numfound][/search]=0]
	<option value="[section]">[section]</option>[/showif]
	[/founditems]
	</select>
	[/search]
	</td><td>
	<select name="thisright" required>
	<option><option>
	<option value="edit">Edit</option>
	<option value="view">View</option>
	<option value="y">Yes acctgyr_limit</option>
	
	</select>
	</td><td><button>Save</button> 
	<a href="[thispage]?[security]"><button>Cancel</button></a></td></tr>
	[/showif]
	[/search]
	</table>
</td>

</tr>
[/founditems]
</table>
[/search]





[showif "[append_more_right]"="yes"]
[append db=[fldr]/client/[theclient]/role_local.db][!]
[/!]section=[thissection][!]
[/!]&seq=[search db=[fldr]/client/[theclient]/role_local.db&neseqdata=[blank]][if [numfound]=0][then]1[/then][else][math][max field=seq]+1[/math][/else][/if][/search][!]
[/!]&uid=[thisuid][!]
[/!]&client_id=[thisclient_id][!]
[/!]&right=[thisright][!]
[/!][/append]
[redirect url=[url][thispage]?[security][/url]]
[/showif]

[!]============content ends===================[/!]

</div>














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