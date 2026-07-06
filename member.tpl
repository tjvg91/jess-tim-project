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
<div class="noprint">
	<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
	<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
	</div>
	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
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





<h1 class="noprint">Church Membership</h1>

[include [fldr]/inc/calendar_table.txt]



[!]===================================start<br>============================[/!]
<div class="noprint">

[if "[member]"="edit"][then]
<a href="[thispage]?[security]&display=[display]&the_status=[the_status]&add_member=yes"><button style="cursor:pointer;">Add Member</button></a>
[/then][else]
<button style="cursor:not-allowed;color:gray;">Add Member</button>
[/else][/if]

[showif "[add_member]"="yes"]
	<div style="z-index:3;display:block;padding-top:65px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
	 <div style="overflow-x:auto;">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		<i class="fa">&#xf234;</i> Add Member</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&display=[display]&the_status=[the_status]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr>
		<tr><td colspan=2 style="padding:10px;" class="top">
		<div style="width:500px; height: 300px; overflow: auto;">
	[!]=======start content modal======[/!]

[hideif "[save_new_member]"="yes"]
		<form method="post" action="[thispage]?[security]&add_member=yes&save_new_member=yes">
		<table border=1 cellpadding=7 cellspacing=0 style="border-collaps:collapse;">
		<tr><td>First Name</td><td><input type="text" name="firstname" value="" required></td></tr>
		<tr><td>Middle Name</td><td><input type="text" name="m_name" value=""></td></tr>
		<tr><td>Family Name</td><td><input type="text" name="surname" value="" required> 
		<input type="text" name="ext" value="" placeholder="Ext." size="5"></td></tr>
		<tr><td>Nick Name</td><td><input type="text" name="nick" value=""></td></tr>
		<tr><td>Sex</td><td>
		<select name="sex">
		<option></option>
		<option value="m">Male</option>
		<option value="f">Female</option>
		</select>
		</td></tr>
		<tr><td>Citizen</td><td><input type="text" name="citizen" value="Filipino"></td></tr>
		<tr><td>Birthday</td><td>
		<select name="bmon">
		[search table=calendar&nebuwandata=[blank]&buwansort=1&buwantype=number]
		<option value="">Month</option>
		[founditems]
		<option value="[buwan]">[m_init]</option>
		[/founditems]
		[/search]
		</select>
		<select name="bday">
		<option value="">Day</option>
		[loop start=1&end=31&advance=1]
		<option value="[format .2d][index][/format]">[format .2d][index][/format]</option>
		[/loop]
		</select>
		<input name="byear" value="" size=5 placeholder="YYYY">
		</td></tr>
		<tr><td>Address</td><td><input type="text" name="address" value=""></td></tr>
		<tr><td>Acceptance Date</td><td><input type="text" name="acceptance" value="" id="datepicker1" required></td></tr>
		<tr><td>Status</td><td><input type="text" name="status" value="regular" required></td></tr>
		<tr><td>Facebook ID</td><td>Facebook.com/<input type="text" name="facebook" value=""></td></tr>
		</table>
		<button>Save</button>
		</form>
[/hideif]

[showif "[save_new_member]"="yes"]

[search db=[fldr]/client/[theclient]/members.db&neentryiddata=[blank]]
[text]next_entry_id=[math][max field=entryid]+1[/math][/text][/search]

[append db=[fldr]/client/[theclient]/members.db]entryid=[next_entry_id][!]
[/!]&seq=[search db=[fldr]/client/[theclient]/members.db&neseqdata=[blank]][!]
[/!][math][max field=seq]+1[/math][/search][!]
[/!]&surname=[surname]&firstname=[firstname]&nick=[nick]&middle=[m_name]&ext=[ext]&sex=[sex][!]
[/!]&bmon=[bmon]&bday=[bday]&byear=[byear]&status=[status]&citizen=[citizen]&facebook=[facebook][/append]
[wait]
[append db=[fldr]/client/[theclient]/members_log.db][!]
[/!]seq=[search db=[fldr]/client/[theclient]/members_log.db&neseqdata=[blank]][!]
[/!][math][max field=seq]+1[/math][/search]&entryid=[next_entry_id]&action_id=1&act_date=[acceptance][!]
[/!][/append]
<a href="[thispage]?[security]&display=[display]&the_status=[the_status]"><h1>Sucessfully Added</h1></a>
[redirect url=[url][thispage]?[security]&display=[display]&the_status=[the_status][/url]]

[/showif]

	[!]=========end content modal======[/!]
		</div>
		</td></tr></table>
	</div>
	</div>
	</div>
	</center>
	</div>
[/showif]





[if [search table=client_databases&eqclient_dbsdata=members.db][numfound][/search]=0][then]
	<h2>No Record.[showif "[role]"="author"]Add Membership Dbase[/showif]</h2>
	create [fldr]/client/[theclient]/members.db
	create [fldr]/client/[theclient]/files/id_photo/
	copy avatars
	create [fldr]/client/[theclient]/members_log.db
[/then][else]

[!]=========================membership starts====================[/!]
[include [fldr]/inc/members_table.txt]



	<a href="[thispage]?[security]&display=active"><button>Active</button></a>
	<a href="[thispage]?[security]&display=sec"><button>SEC Membership Book</button></a>
	<a href="[thispage]?[security]&display=all"><button>All Members</button></a> 
	 /
	<a href="[thispage]?[security]&display=active&the_status=regular">Regular</a>
	<a href="[thispage]?[security]&display=active&the_status=associate">Associate</a>
	<a href="[thispage]?[security]&display=active&the_status=suspended">Suspended</a>
	<hr>

</div>[!]===================================<br>End============================[/!]




















[showif [display]=[raw][display][/raw]][text]display=active[/text][/showif]


[showif "[display]"="all"]
[search db=[fldr]/client/[theclient]/members.db&neentryiddata=[blank]&entryidsort=1&entryidtype=number]
[numfound] Active Members

<table cellpadding=7 cellspacing=0 border=1 bordercolor=#dddddd>

[founditems]
<tr><td>[index]</td><td>[firstname] "[nick]" [middle]  [surname] [ext]




<a href="[thispage]?[security]&display=[display]&edit_member_profile=yes&entryid=[entryid]" class="printable">edit</a>
</td><td>
[entryid]

</td><td>


[search db=[fldr]/client/[theclient]/members_log.db&eqentryiddatarq=[entryid]&eqaction_iddatarq=1]
[founditems][act_date][hideif [numfound]=1]<br>[/hideif][/founditems][/search]


</td><td>[status] 
</td><td>
[search db=[fldr]/client/[theclient]/members_act.db&eqmemb_statdatarq=[status]]
[founditems]

[hideif [action_id]=1][action]:
	
	[search db=[fldr]/client/[theclient]/members_log.db&eqentryiddatarq=[entryid]&eqaction_iddatarq=[action_id]]
	[founditems][act_date][hideif [numfound]=1]<br>[/hideif][/founditems][/search]
[/hideif]

[/founditems][/search]


</td><td>

	[search db=[fldr]/client/[theclient]/members_log.db&eqentryiddata=[entryid]]
	[founditems]
	
	[showif [search db=[fldr]/client/[theclient]/members_act.db&eqaction_iddata=[action_id]][!]
	[/!][founditems][change][/founditems][/search]=2]
		[act_date][search db=[fldr]/client/[theclient]/members_act.db&eqaction_iddata=[action_id]][!]
		[/!][founditems], [capitalize][action][/capitalize][/founditems][/search]
		
		
	[/showif]
	[/founditems][/search]
</td><td>

Status

<a href="[thispage]?[security]&display=all&get_log=yes&theentryid=[entryid]">Log 316</a>

</td></tr>
[/founditems]
</table>

[/search]






[showif "[get_log]"="yes"]

			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
							
				[search db=[fldr]/client/[theclient]/members.db&eqentryiddata=[theentryid]]
				[founditems]
				[firstname] [hideif [countchars][nick][/countchars]=0]"[nick]"[/hideif] [surname]
				[/founditems][/search]
				
				</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&display=[display]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">

<table><tr><td valign=top>
		Log Entry
				<table border=1>
				<tr><td>Event Log</td><td>Event Date</td></tr>
				[search db=[fldr]/client/[theclient]/members_log.db&eqentryiddata=[theentryid]&act_datesort=1&act_datetype=date]
				[founditems]
				<tr><td>[search db=[fldr]/client/[theclient]/members_act.db&eqaction_iddata=[action_id]]
					[founditems][action]
					[/founditems][/search]
					</td><td>[act_date]</td></tr>
				[/founditems]
				[/search]
				
				<tr><td>
				
				<form method="post" action="[thispage]?[security]&update_memberstat=yes&display=[display]">
				<input type="hidden" name="theentryid" value="[theentryid]">
					<select name="action_id" required>
					[search db=[fldr]/client/[theclient]/members_act.db&neaction_iddata=[blank]&actionsort=1]
					<option value=""></option>
					[founditems]
					<option value="[action_id]">[action]</option>
					[/founditems]
					[/search]
					</select>
				</td><td><input name="act_date" value="[date]" id="datepicker" required>
				<button>Update</button>
				</td></tr>
				</form>
				</table>
</td><td valign=top>
	[search db=[fldr]/client/[theclient]/members.db&eqentryiddata=[theentryid]]
				[founditems]
				[firstname] [surname] [status]
				[text]thestatus=[status][/text]
				[/founditems][/search]
	<form method="post" action="[thispage]?[security]&updatethismemberstatus=yes&display=[display]">
	<input type="hidden" name="theentryid" value="[theentryid]">
	[search db=[fldr]/client/[theclient]/members.db&neentryiddata=[blank]&statussumm=t&statussort=1]
	<select name=thisstatus>
	[founditems]
	<option value="[status]"[showif "[status]"="[thestatus]"] selected[/showif]>[status]</option>
	[/founditems]
	</select>
	[/search]
	<button>Update</button></form>
</td></tr></table>				
				
				
				<h1>occupies 80% of width responsive / max width of 600px</h1>
				
				<div style="width:500px;background:blue;">overflow 500px</div>
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
		
[/showif]

[showif "[updatethismemberstatus]"="yes"]
[replace db=[fldr]/client/[theclient]/members.db&eqentryiddata=[theentryid]]status=[lowercase][thisstatus][/lowercase][/replace]
[redirect url=[url][thispage]?[security]&display=[display][/url]]
[/showif]

[showif "[update_memberstat]"="yes"]
[append db=[fldr]/client/[theclient]/members_log.db][!]
[/!]seq=[search db=[fldr]/client/[theclient]/members_log.db&neseqdata=[blank]][math][max field=seq]+1[/math][/search][!]
[/!]&entryid=[theentryid]&action_id=[action_id]&act_date=[act_date][/append]
[redirect url=[url][thispage]?[security]&display=[display]&get_log=yes&theentryid=[theentryid][/url]]
[/showif]


[!]===end for all members===[/!]
[/showif]

[showif "[display]"="sec"]
	[search table=allmembers&eqactivedata=yes&entryidsort=1&entryidtype=number]
	[numfound] Active Members
	<table cellpadding=7 cellspacing=0 border=1 bordercolor=#dddddd>
	<tr><th>&nbsp;</th><th colspan=2>Name</th><th>Acceptance</th><th>Nationality</th><th>Status</th><th>Address</th>
	[!]<th>Signature</th>[/!]</tr>
	[founditems]
	<tr><td>[format thousands .2d][index][/format]</td><td>
	<img src="[fldr]/client/[theclient]/files/id_photo/[avatar]" width=50 style="border-radius:50%;">
	</td><td>
	<a href="member_prof.tpl?[security]&entryid=[entryid]" class="printable" title="[hideif [countchars][nick][/countchars]=0]"[nick]"[/hideif]">[!]
	[/!][firstname] [getchars start=1&end=1][middle][/getchars]. [surname]</a>
	</td><td align=center>
	
	[search db=[fldr]/client/[theclient]/members_log.db&eqentryiddatarq=[entryid]&eqactiondatarq=acceptance&act_datesort=1&act_datetype=date]
	[founditems]
	[act_date]
	[/founditems]
	[/search]
	
	</td>
	<td align=center>[citizen]</td><td>[status]</td><td>[unurl][address][/unurl]</td>
	[!]<td>[signature]</td>[/!]</tr>
	[/founditems]
	</table>
	[/search]

[/showif]


[showif "[display]"="active"]

[hideif "[open_file]"="t"]
<a href="[thispage]?[security]&export_to_xls=t" style="text-decoration:none;color:#fff;"[showif "[show_profile]"="yes"] class="noprint"[/showif]>[!]
[/!]<span style="padding: 2px 10px; border-radius: 15px; background: green;color#fff;" class="top right bottom left"><i class="fa">&#xf1c3;</i> [!]
[/!]Export to XLS</span></a>
[/hideif]


[!]==========oversight start========[/!]
<a href="[thispage]?[security]&p_oversight=yes" class="noprint">Oversight Lot Drawer</a>


[showif "[p_oversight]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Oversight</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

[table name=oversighter&fields=mem_id]
10004
10046
[/table]

	<table width=100% cellpadding=0 cellspacing=0>
		<tr><td>

random = [random]

==
[text]how_many=2[/text]
[text]choices=abcdefghijkmprstuvwxyz0123456789~@$^*ABCDEFGHJKLMNPQRSTUVWXYZ[/text]
[text]max=[countchars][choices][/countchars][/text]
[text]keyid=[/text]

[loop start=1&end=[how_many]]
  [text]x=[math]ceil([random format=float]*[max])[/math][/text]
  [text]keyid=[keyid][getchars start=[x]&end=[x]][choices][/getchars][/text]
[/loop]
==
<p>



is there another effecient way to group 10 IDs into 2 groups without repeating?
<p>

[table name=all_ids&fields=seq,mem_ids]
1	881
2	882
3	883
4	884
5	885
6	886
7	887
8	888
9	889
10	890
[/table]

[table name=shuffled&fields=seq,mem_ids][search table=all_ids&neseqdata=0&seqsort=1&seqtype=number][founditems]
[math]ceil([random format=float]*[numfound])[/math]	[mem_ids]
[/founditems][/search][/table]


Group 1: 
[search table=shuffled&neseqdata=[blank]&seqsort=&seqtype=number&max=5]
[founditems]
[mem_ids], 
[/founditems]
[/search]

<p>
Group 2: 
[search table=shuffled&neseqdata=[blank]&seqsort=&seqtype=number&startat=6]
[founditems]
[mem_ids], 
[/founditems]
[/search]


<P>
<pre>


</pre>


<p>
[table name=raffle_this&fields=membro][search table=allmembers&eqactivedata=yes&entryidsort=1&entryidtype=number][founditems]
[showif [search table=oversighter&eqmem_iddata=[entryid]][numfound][/search]=0][entryid][/showif]
[/founditems][/search][/table]

[search table=raffle_this&nemembrodata=[blank]]
[numfound]
[/search]

		</td></tr></table>

		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]


[!]==========oversight end==========[/!]



[showif "[export_to_xls]"="t"]
exporting to xls...
[text]temp_file=members_[math]{[date]}[/math][math]{[time]}[/math][/text]
[writefile [fldr]/temp/[temp_file].xls][!]
[/!][search table=allmembers&eqactivedata=yes&entryidsort=1&entryidtype=number]
[numfound] Active Members, as of [date]
#	Acceptance	Lastname	Firstname	Middlename	Birthday	Age[founditems]
[index]	[doa]	[surname]	[firstname]	[middle]	[!]
[/!][bmon]/[bday]/[byear][!]
[/!]	[if [countchars][age][/countchars]=0][then]?[/then][else][age][/else][/if][/founditems]
[/search][/writefile]
[redirect url=[url][thispage]?[security]&temp_file=[temp_file]&open_file=t[/url]]
[/showif]

[showif "[open_file]"="t"]
Open 
<a href="[fldr]/temp/[temp_file].xls" target=_blank style="text-decoration:none;color:#fff;">[!]
[/!]<span style="padding: 2px 10px; border-radius: 15px; background: green;color#fff;" class="top right bottom left">[!]
[/!] [temp_file].xls</span></a> 
<a href="[thispage]?[security]" class="printable">Close</a>
[/showif]

<div class="noprint">
	[text]by_age=&deagesort=1&agetype=number&bmonsort=2&bmontype=number&bdaysort=3&bdaytype=number[/text]
	[text]by_entry=&entryidsort=1&entryidtype=number[/text]
	[text]by_month=&bmonsort=1&bmontype=number&bdaysort=2&bdaytype=number[/text]
	[showif [arrange]=[raw][arrange][/raw]][text]arrange=by_entry[/text][/showif]

	<a href="[thispage]?[security]&display=[display]&arrange=by_entry">by Entry</a>
	<a href="[thispage]?[security]&display=[display]&arrange=by_age">by Age</a>
	<a href="[thispage]?[security]&display=[display]&arrange=by_month">by Month</a>

	[!][text]the_status=suspended[/text][/!]

	the_status=
	[!]"[interpret][[arrange]][/interpret]"[/!]
	[search table=allmembers&eqactivedatarq=yes[interpret][[arrange]][/interpret]&eqstatusdatarq=[hideif [the_status]=[raw][the_status][/raw]][the_status][/hideif]]
	[numfound] active members 
	([search table=allmembers&eqactivedatarq=yes&eqsexdatarq=m][numfound][/search] males
	[search table=allmembers&eqactivedatarq=yes&eqsexdatarq=f][numfound][/search] females)
</div>

[table name=testimonies&fields=my_testimony,the_size][listfiles path=[fldr]/client/[theclient]/files/testim/]
[filename]	[size]
[/listfiles][/table]

[!]=========[search table=testimonies&nemy_testimonydata=[blank]]
testim found = [numfound]<br>
[founditems]
[index]. [my_testimony] = [the_size]<br>
[/founditems]
[/search]====[/!]



[!]=========================================================START OF TABLE========================================[/!]


[showif "[show_profile]"="yes"]


<div style="padding-top:60px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;color:#000;">
<center>
	<table cellpadding=7 cellspacing=0 border=0 style="background:#fff;"><tr><td align=center>
	[search db=[fldr]/client/[theclient]/members.db&eqentryiddata=[entryid]]
	[founditems]
	<table border=1 cellpadding=7 cellspacing=0 style="border-collaps:collapse;min-width:350px;">
	<tr><td align=center colspan=2>
	
	[!]<a href="[thispage]?[security]" class="printable"><span style="float:right;font-size:32px;">&times;</span></a>[/!]
	
	<span class="noprint" style="float:right;font-size:32px;"><a href="[thispage]?[security]"><i class="fa" style="color:#000;">&#xf00d;</i></a></span>
	
		[search table=picfile&eqprofilepicdata=[entryid]]
		[if [numfound]=0][then]
		<img src="[fldr]/client/[theclient]/files/id_photo/[if "[sex]"="f"][then]female.png[/then][else]male.png[/else][/if]" width=120 style="border-radius:50%;">
		[/then][else]
		[founditems]
		<img src="[fldr]/client/[theclient]/files/id_photo/[filepic]" width=120 style="border-radius:50%;">
		[/founditems]
		[/else][/if]
		[/search]
		</td></tr>
	<tr><td>First Name</td><td>[firstname]</td></tr>
	<tr><td>Middle Name</td><td>[middle]</td></tr>
	<tr><td>Family Name</td><td>[surname] [ext]</td></tr>
	<tr><td>Nick Name</td><td>[nick]</td></tr>
	<tr><td>Sex</td><td>
				[showif "[sex]"="m"]Male[/showif]
				[showif "[sex]"="f"]Female[/showif]
				
	</td></tr>
	<tr><td>Citizen</td><td>[citizen]</td></tr>
	<tr><td>Birthday</td><td> 
	
	[hideif [countchars][bmon][bday][byear][/countchars]=0][bmon]/[bday]/[byear][/hideif]
	
	</td></tr>
	<tr><td>Address</td><td>[address]</td></tr>
				
	<tr><td>Acceptance Date</td><td>
	
	[search db=[fldr]/client/[theclient]/members_log.db&eqentryiddatarq=[entryid]&eqactiondatarq=acceptance&act_datesort=1&act_datetype=date]
	[founditems]
	[act_date]
	[/founditems]
	[/search]
	
	</td></tr>
				
	<tr><td>Status</td><td>[capitalize][status][/capitalize]</td></tr>
	<tr><td>Facebook ID</td><td><i class="fa" style="font-size:16px;">&#xf082;</i> &nbsp;[facebook]</td></tr>
	</table>
				
	[/founditems]
	[/search]
	</td></tr></table>
	</center>
</div>

[/showif]



	<table cellpadding=7 cellspacing=0 border=0[showif "[show_profile]"="yes"] class="noprint"[/showif]>
	<thead>
	<tr class="printthis"><th colspan=12 style="border: none;"><div style="padding-top: 30px; font-size: 18px;">
	RCBCCI Church Members</div></th></tr>
	<tr><th class="left top right bottom">&nbsp;</th><th colspan=2 class="top right bottom">Name</th><th class="top right bottom">Sex</th>
	<th class="top right bottom">
	[if "[arrange]"="by_month"][then]DOB[/then][else]
	<a href="[thispage]?[security]&display=[display]&arrange=by_month" class="printable">DOB</a> <i class="fa">&#xf0dc;</i>[/else][/if]
	</th><th class="top right bottom">
	[if "[arrange]"="by_age"][then]Age[/then][else]
	<a href="[thispage]?[security]&display=[display]&arrange=by_age" class="printable">Age</a> <i class="fa">&#xf0dc;</i>[/else][/if]
	</th><th class="top right bottom">[if "[arrange]"="by_entry"][then]Acceptance[/then][else]<a href="[thispage]?[security]&display=[display]&arrange=by_entry">[!]
	[/!]Acceptance</a> <i class="fa">&#xf107;</i>[/else][/if]
	</th><th class="top right bottom">
	[if "[arrange]"="by_entry"][then]Duration[/then][else]
	<a href="[thispage]?[security]&display=[display]&arrange=by_entry">Duration</a> <i class="fa">&#xf0dc;</i>[/else][/if]
	</th><th class="top right bottom">Status</th>
	<th class="top right bottom">Testimony</th>
	<th class="top right bottom">Social</th><th class="noprint top right bottom">Action</th></tr>
	</thead>
	
	[founditems]
	<tr><td class="left bottom right">[format thousands .2d][index][/format]</td><td class="bottom right">
	
	<div class="noprint"><a href="[thispage]?[security]&display=[display]&the_status=[the_status]&upload_member_photo=yes&entryid=[entryid]">[!]
	[/!]<img src="[fldr]/client/[theclient]/files/id_photo/[avatar]" width=50 style="border-radius:50%;"></a></div>
	<i class="printthis fa">&#xf2c0;</i>

	</td><td class="bottom right">
	<a href="[thispage]?[security]&show_profile=yes&entryid=[entryid]" class="printable">[surname][!]
	[/!][hideif [countchars][ext][/countchars]=0] [ext][/hideif], [firstname] [middle] [!]
	[/!][hideif [countchars][nick][/countchars]=0]"[nick]"[/hideif]</a>
	
	</td><td align=center class="bottom right">[uppercase][sex][/uppercase]</td><td align=center class="bottom right">

	[search table=calendar&eqbuwandata=[bmon]][founditems][m_init][/founditems][/search] [bday]

	</td><td align=center class="bottom right">
	[if [countchars][age][/countchars]=0][then]?[/then][else][age][/else][/if]
	
	</td><td align=center class="bottom right">
	[doa]	
	</td><td align=center class="bottom right">

[!]=========temporarily remove to simplify==========	
	[showif "[status]"="regular"][duration][/showif]
	[showif "[status]"="associate"][duration][/showif]
	[showif "[status]"="suspended"][duration][/showif]

[if [duration]=0][then]New[/then][else][duration][/else][/if]
[Format Days_To_Date %Y][math]{[doa]}[/math][/Format] 
	
===================================================[/!]
	
				[search db=[fldr]/client/[theclient]/members_log.db&eqaction_iddatarq=1&eqentryiddatarq=[entryid]&deact_datesort=1&act_datetype=date]
				[founditems]
					[if [format days_to_date %Y][math]{[date]}[/math][/format]=[!]
					[/!][format days_to_date %Y][math]{[act_date]}[/math][/format]]
					[then][!]
						  [/!][if [math][format days_to_date %m][math]{[date]}[/math][/format]-[!]
						  [/!][format days_to_date %m][math]{[act_date]}[/math][/format][/math]<1]
						  [then]&nbsp;[/then][else]
						  [math][format days_to_date %m][math]{[date]}[/math][/format]-[format days_to_date %m][math]{[act_date]}[/math][/format][/math] month[!]
						  
						  [/!][showif [!]
						  [/!][math][format days_to_date %m][math]{[date]}[/math][/format]-[format days_to_date %m][math]{[act_date]}[/math][/format][/math]>1]s[/showif]
						  
						  [/else][/if]
					[/then][else]
						[if [math][format days_to_date %Y][math]{[date]}[/math][/format]-[!]
						[/!][format days_to_date %Y][math]{[act_date]}[/math][/format][/math]=1][then]
							[math](12-[format days_to_date %m][math]{[act_date]}[/math][/format])+[!]
							[/!][format days_to_date %m][math]{[date]}[/math][/format][/math] months
							

							
						[/then][else]
							[math][format days_to_date %Y][math]{[date]}[/math][/format]-[!]
							[/!][format days_to_date %Y][math]{[act_date]}[/math][/format][/math] years
						[/else][/if]
					[/else][/if]
				[/founditems]
				[/search]
	
	</td><td class="bottom right">
	[capitalize][status][/capitalize]
	</td><td align=center class="bottom right">
	[search table=testimonies&bwmy_testimonydata=[entryid]]
	[if [numfound]=0][then]
	<a href="[thispage]?[security]&display=[display]&entryid=[entryid]&create_testimony=yes" class="printable"><i class="fa">&#xf016;</i></a>
	[/then][else]
		[if [founditems][the_size][/founditems]<10][then]
		<a href="[thispage]?[security]&display=[display]&entryid=[entryid]&open_testimony=yes" class="printable"><i class="fa" style="font-size:24px;">&#xf016;</i></a>
		[/then][else]
		<a href="[thispage]?[security]&display=[display]&entryid=[entryid]&open_testimony=yes" class="printable"><i class="fa" style="font-size:24px;">&#xf0f6;</i></a>
		[/else][/if]
	[/else][/if]
	[/search]
	
	</td><td align=center class="bottom right">
	[hideif [countchars][facebook][/countchars]=0][!]
	[/!]<a href="https://facebook.com/[facebook]" target="_blank" style="font-size:24px; text-decoration:none;" class="printable">[!]
	[/!]<span class="fa noprint">&#xf230;</span></a><span class="fa printthis">&#xf09a;</span>[/hideif]
	</td><td class="noprint bottom right">
	
	<a href="[thispage]?[security]&display=[display]&the_status=[the_status]&edit_member_profile=yes&entryid=[entryid]" class="printable"><i class="fa">&#xf040;</i> Edit</a>

	</td></tr>
	[/founditems]
	</table>
	[/search]

[!]=========================================================END OF TABLE========================================[/!]
	

[/showif]

[!]=========================membership ends======================[/!]

[/else][/if]


[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]


<a href="[thispage]?[security]&modal=yes" class="noprint">pax</a>
[showif "[modal]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Change Emp # ID</td><td align=right>
		<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
		[/!]style="text-decoration:none;" class="printable">&times;</a></span>
		</td></tr></table>
		<div style="overflow-x:auto;">

		<table width=100% cellpadding=0 cellspacing=0>
		<tr><td style="padding:10px;" class="top">
		<h1>occupies 80% of width responsive / max width of 600px</h1>
		
		<div style="width:500px;background:blue;">overflow 500px</div>
		</td></tr></table>

		<div style="padding: 13px;"></div>
		</div>
	</div>
	</div>
	</center>
	</div>
[/showif]

[showif "[create_testimony]"="yes"]
[writefile [fldr]/client/[theclient]/files/testim/[entryid].txt]
[redirect url=[url][thispage]?[security]&entryid=[entryid][/url]]
[/showif]

[showif "[open_testimony]"="yes"]


			<div style="z-index:3;display:block;padding-top:60px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:700px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
					[search table=allmembers&eqentryiddata=[entryid]][founditems]
					<table style="padding-top:7px;" border=0><tr><td>
					<img src="[fldr]/client/[theclient]/files/id_photo/[avatar]" width=50 style="border-radius:50%;">
					</td><td style="padding-left:5px;">
					[firstname] [hideif [countchars][nick][/countchars]=0]"[nick]" [/hideif][surname] - Testimony</td></tr></table>
					[/founditems][/search]
				</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&display=[display]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				<div style="overflow:auto; height: 360px; padding: 2px 10px 2px 2px;">
				[include [fldr]/client/[theclient]/files/testim/[entryid].txt]
				</div>
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]



[showif "[edit_member_profile]"="yes"]

	<div style="z-index:3;display:block;padding-top:70px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	<div style="max-width:90%;">
	<div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
	<div style="overflow-x:auto;">

	<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
	Edit Profile</td><td align=right>
	<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&display=[display]&the_status=[the_status]" [!]
	[/!]style="text-decoration:none;" class="printable">&times;</a></span>
	</td></tr><tr><td colspan=2 style="padding:10px;" class="top">


[search db=[fldr]/client/[theclient]/members.db&eqentryiddata=[entryid]]
<table>
[founditems]
<tr><td>
	<div id="close1">
	<a href="javascript:ReverseContentDisplay('close1'); ReverseContentDisplay('open1');">open1</a>
			<table border=1 cellpadding=7 cellspacing=0 style="border-collaps:collapse;">
			<tr><td>First Name</td><td>[firstname]</td></tr>
			<tr><td>Middle Name</td><td>[middle]</td></tr>
			<tr><td>Family Name</td><td>[surname] [ext]</td></tr>
			<tr><td>Nick Name</td><td>[nick]</td></tr>
			<tr><td>Sex</td><td>
			[showif "[sex]"="m"]Male[/showif]
			[showif "[sex]"="f"]Female[/showif]
			
			</td></tr>
			<tr><td>Citizen</td><td>[citizen]</td></tr>
			<tr><td>Birthday</td><td> [bmon]/[bday]/[byear]
			
			</td></tr>
			<tr><td>Address</td><td>[address]</td></tr>
			
			[!]===<tr><td>Acceptance Date</td><td><input type="text" name="acceptance" value="[acceptance]" id="datepicker1" required></td></tr>===[/!]
			
			<tr><td>Status</td><td>[status]</td></tr>
			<tr><td>Facebook ID</td><td>Facebook.com/[facebook]</td></tr>
			</table>
	</div>
	
	<div id="open1" style="display:none;">
	<a href="javascript:ReverseContentDisplay('close1'); ReverseContentDisplay('open1');">close1</a><br>
			<form method="post" action="[thispage]?[security]&edit_member_profile=yes&entryid=[entryid]&save_edit_member=yes">
			<table border=1 cellpadding=7 cellspacing=0 style="border-collaps:collapse;">
			<tr><td>First Name</td><td><input type="text" name="firstname" value="[firstname]" required></td></tr>
			<tr><td>Middle Name</td><td><input type="text" name="middle" value="[middle]"></td></tr>
			<tr><td>Family Name</td><td><input type="text" name="surname" value="[surname]" required> <input type="text" name="ext" value="[ext]" placeholder="Ext." size="5"></td></tr>
			<tr><td>Nick Name</td><td><input type="text" name="nick" value="[nick]"></td></tr>
			<tr><td>Sex</td><td>
			<select name="sex">
			<option></option>
			<option value="m"[showif "[sex]"="m"] selected[/showif]>Male</option>
			<option value="f"[showif "[sex]"="f"] selected[/showif]>Female</option>
			</select>
			</td></tr>
			<tr><td>Citizen</td><td><input type="text" name="citizen" value="[citizen]"></td></tr>
			<tr><td>Birthday</td><td>
			<select name="bmon">
			[search table=calendar&nebuwandata=[blank]&buwansort=1&buwantype=number]
			<option value="">Month</option>
			[founditems]
			<option value="[buwan]"[showif [buwan]=[bmon]] selected[/showif]>[m_init]</option>
			[/founditems]
			[/search]
			</select>
			<select name="bday">
			<option value="">Day</option>
			[loop start=1&end=31&advance=1]
			<option value="[format .2d][index][/format]"[showif [bday]=[index]] selected[/showif]>[format .2d][index][/format]</option>
			[/loop]
			</select>
			<input name="byear" value="[byear]" size=5 placeholder="YYYY">
			</td></tr>
			<tr><td>Address</td><td><input type="text" name="address" value="[address]"></td></tr>
			
			[!]===<tr><td>Acceptance Date</td><td><input type="text" name="acceptance" value="[acceptance]" id="datepicker1" required></td></tr>===[/!]
			
			<tr><td>Status</td><td><input type="text" name="status" value="[status]" required></td></tr>
			<tr><td>Facebook ID</td><td>Facebook.com/<input type="text" name="facebook" value="[facebook]"></td></tr>
			</table>
			<button>Save</button>
			</form>
	
	</div>
</td><td valign=top style="padding:14px;">


	[search table=picfile&eqprofilepicdata=[entryid]]
	[if [numfound]=0][then]
	<img src="[fldr]/client/[theclient]/files/id_photo/[if "[sex]"="f"][then]female.png[/then][else]male.png[/else][/if]" width=120 style="border-radius:50%;">
	[/then][else]
	[founditems]
	<img src="[fldr]/client/[theclient]/files/id_photo/[filepic]" width=120 style="border-radius:50%;">
	[/founditems]
	[/else][/if]
	[/search]
	<p>
	
	<a href="[thispage]?[security]&display=[display]&the_status=[the_status]&upload_member_photo=yes&entryid=[entryid]"><button>Upload</button></a>
	
</td></tr>
[/founditems]
</table>
[/search]		






[showif "[save_edit_member]"="yes"]


[replace db=[fldr]/client/[theclient]/members.db&eqentryiddata=[entryid]][!]
[/!]surname=[surname]&firstname=[firstname]&nick=[nick]&middle=[middle]&ext=[ext]&sex=[sex][!]
[/!]&address=[address]&bmon=[bmon]&bday=[bday]&byear=[byear][!]
[/!]&citizen=[citizen]&facebook=[facebook][!]
[/!][/replace]
<a href="[thispage]?[security]&display=[display]&the_status=[the_status]&edit_member_profile=yes&entryid=[entryid]"><h1>Updated</h1></a>

[redirect url=[url][thispage]?[security]&display=[display]&the_status=[the_status]&edit_member_profile=yes&entryid=[entryid][/url]]
[/showif]


</td></tr></table>
	</div>
	</div>
	</div>
	</center>
	</div>


[/showif]


[include [fldr]/inc/upload_mem.txt]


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





<div class="printthis[showif "[show_profile]"="yes"] noprint[/showif]" style="padding: 10px 25px;">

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