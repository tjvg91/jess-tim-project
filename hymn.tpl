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
<div id="container">[!]====container footer bottm-fix div===[/!]
[include [fldr]/inc/005_timeout.txt]
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>







[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

	[include [fldr]/inc/006_setup.txt]
	[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[!]<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>[/!]
	[/showif]
	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]
	

	<div style="padding:10px;"></div>
	<div style="overflow-x:auto;">
	[!]============content starts=================[/!]

[table name=respect&fields=from,to]
god	God
lord	Lord
jesus	Jesus
jehovah	Jehovah
 his	His
him	Him
 he	He
[/table]

[text]wordsearch=1[/text]
[text]how_many=20[/text]
[showif "[s]"="[raw][s][/raw]"][text]s=ws[/text][/showif]

[text]hymn_date=[if "[cal_date]"="[raw][cal_date][/raw]"][then][!]
[/!][search db=[fldr]/client/[theclient]/hymn.db&neseqdata=[blank]][!]
[/!][if [numfound]=0][then][math]{[date]}[/math][/then][else][max field=t_date][/else][/if][!]
[/!][/search][/then][else][cal_date][/else][/if][/text]


	<center>
	<table><tr><td>
			
			<table border=0 cellpadding=7 cellspacing=0 width=100% class="bottom"><tr>
			<td valign=center><a href="hymn.tpl?[security]" style="text-decoration:none;color:white;">[!]
			[/!]<button style="border:0px;width:40px;height:40px;background-color:gray;border-radius:50%;padding:4px;color:white;font-size:18px;cursor:pointer;outline: none;"><i class="fa">[!]
			[/!]&#xf015;</i></button></a></td><td valign=center><span class="nav_tab">[!]
			[/!]<a href="[thispage]?[security]&hymn_index=yes"><button style="border:0px;width:40px;height:40px;background-color:gray;border-radius:50%;padding:4px;color:white;font-size:18px;cursor:pointer;outline: none;">[!]
			[/!]<i class="fa">&#xf0c9;</i></button></a></span></td>
			<form method="post" action="[thispage]?[security]&this_t_date=[hymn_date]">
			<td valign=center align=center style="padding:0px;"><div><input type="text" name="q" autocomplete="off" [!]autofocus
			[/!]style="width:93%;font-size:18px;padding:7px;text-align:center;outline: none;border-radius:5px;" class="left top bottom right" placeholder="Search Hymns"></div></td>
			
			<td valign=center align=center><button style="border:0px;width:40px;height:40px;background-color:gray;border-radius:50%;padding:4px;color:white;font-size:18px;cursor:pointer;outline: none;"><i class="fa">&#xf002;</i></button>
			</td></form><td valign=center align=center>
			[showif "[hymn_add_more]"="edit"]<span class="nav_tab">
			<a href="[thispage]?[security]&hymn_add=yes">[!]
			[/!]<button style="border:0px;background-color:gray;border-radius:50%;padding:4px;color:white;font-size:18px;cursor:pointer;outline: none;">[!]
			[/!]<i class="fa">&#xf067;</i></button></a></span>
			[/showif]
			
			[if "[hymn_add_more]"="y"][then]<span class="nav_tab">
			<a href="[thispage]?[security]&hymn_add=yes">[!]
			[/!]<button style="border:0px;width:40px;height:40px;background-color:gray;border-radius:50%;padding:4px;color:white;font-size:18px;cursor:pointer;outline: none;">[!]
			[/!]<i class="fa">&#xf067;</i></button></a></span>[/then][else]
			<button style="border:0px;width:40px;height:40px;background-color:gray;border-radius:50%;padding:4px;color:white;font-size:18px;outline: none;">[!]
			[/!]&nbsp;</button>
			[/else][/if]

			</td></tr></table>

	</td></tr>
	<tr><td>

[table name=audio_gccsatx&fields=mp3file][listfiles path=hymn/audio/gccsatx/]
[filename]
[/listfiles][/table]	
		[!]=======hymn function section starts================[/!]

		[hideif "[hymn_index]"="yes"]
		[hideif "[hymn_add]"="yes"]
			[showif "[q]"="[raw][q][/raw]"]
		[!]===========================main page start======================[/!]
		<center>
		<div style="padding:5px;"></div>



[!]======	include [fldr]/inc/hymn/main.txt===[/!]







[table name=todays_session&fields=seq,the_session][!]
[/!][search db=[fldr]/client/[theclient]/hymn.db&eqt_datedata=[hymn_date]&session_tagsumm=t][founditems]
[search db=[fldr]/client/[theclient]/session.db&eqsession_stringdata=[session_tag]][founditems][session][/founditems][/search]	[session_tag]
[/founditems][/search][/table]

[!]====
Hym for [hymn_date] = [math date][hymn_date][/math]
[search table=todays_session&neseqdata=[blank]&seqsort=1&seqtype=num]
<table border=1>
[founditems]
<tr><td>[seq] - "[the_session]"</td><td>
[the_session]<br>
[search db=[fldr]/client/[theclient]/hymn.db&eqt_datedatarq=[hymn_date]&eqsession_tagdatarq=[the_session]]
[founditems]
[seq] - [hymns_no]<br>
[/founditems]
[/search]
</td></tr>

[/founditems]
</table>
[/search]
====[/!]

	[!]==[search db=[fldr]/client/[theclient]/hymn.db&eqt_datedata=[hymn_date]&seqsort=1&seqtype=number&session_tagsumm=t]
	[search table=todays_session&neseqdata=[blank]&seqsort=1&seqtype=num]
	==[/!]
	
	[search table=todays_session&neseqdata=[blank]&seqsort=1&seqtype=num]
	
	<table  cellpadding=14 cellspacing=0 border=0 style="width: 500px;">
	<tr><td colspan=3 style="padding: 7px; text-align: center; font-size: 24px;">
	[format days_to_date  %a %d %B, %Y][hymn_date][/format] 
	</td></tr>
	[founditems]
		[search db=[fldr]/client/[theclient]/hymn.db&eqt_datedatarq=[hymn_date]&eqsession_tagdatarq=[the_session]&seqsort=1&seqtype=num]
		
		[if [numfound]=1][then]
		<tr><td class="left top bottom right" style="border-radius:5px 0px 0px 5px;">
		[capitalize][the_session][/capitalize]</td><td class="top bottom">
		[founditems]
			<table cellpadding=2 cellspacing=0 border=0 width=100%><tr><td valign=top align=center width=30>
			<a href="[thispage]?[security]&q=[hymns_no]&this_t_date=[hymn_date]" class="printable">[hymns_no]</a></td><td>&nbsp;</td><td>
			[search db=hymn/data/lyrics.db&eqhymndata=[hymns_no]][founditems]
			[wording][/founditems][/search] 
			[hideif [search table=audio_gccsatx&eqmp3filedata=[hymns_no].mp3][numfound][/search]=0]<i class="fa">&#xf001;</i>[/hideif]
			</td></tr></table>
		[/founditems]
		</td>
		<td align=center class="top right bottom" style="border-radius:0px 5px 5px 0px;" valign=top>
		<a href="[thispage]?[security]&delete_hymn=yes&this_seq=[seq]" style="color:#d32f2f;" title="Delete"><i class="fa">&#xf00d;</i></a></td>
		</tr>
		[/then][else]
		
		<tr><td[showif [numfound]>1] rowspan=[numfound][/showif] class="left top bottom right" style="border-radius:5px 0px 0px 5px;">
			[capitalize][the_session][/capitalize]

			[founditems]
			[showif [index]=1]
			</td><td class="top">
				<table cellpadding=2 cellspacing=0 border=0 width=100%><tr><td valign=top align=center width=30>
				<a href="[thispage]?[security]&q=[hymns_no]&sthis_t_date=[hymn_date]" class="printable">[hymns_no]</a>
				</td><td>&nbsp;</td><td>
				[search db=hymn/data/lyrics.db&eqhymndata=[hymns_no]][founditems]
				[wording][/founditems][/search] 
				[hideif [search table=audio_gccsatx&eqmp3filedata=[hymns_no].mp3][numfound][/search]=0]<i class="fa">&#xf001;</i>[/hideif]
				</td></tr></table>
			</td><td[showif [index]=1] class="top right" style="border-radius:0px 5px 0px 0px;"[/showif] valign=top>
			<a href="[thispage]?[security]&delete_hymn=yes&this_seq=[seq]" style="color:#d32f2f;" title="Delete"><i class="fa">&#xf00d;</i></a>
			[showif "[role]"="author"]
			<a href="[thispage]?[security]&change_order=move_down&this_seq=[seq]&downseq=[seq]" class="printable">down</a> &nbsp;
			[/showif]
			</td></tr>
			[/showif]
			[/founditems]
			
			[founditems]
			[showif [index]!1]
			<tr><td align=center [showif [index]=[numfound]] class="bottom"[/showif]>
				<table cellpadding=2 cellspacing=0 border=0 width=100%><tr><td valign=top align=center width=30>
				<a href="[thispage]?[security]&q=[hymns_no]&this_t_date=[hymn_date]" class="printable">[hymns_no]</a>
				</td><td>&nbsp;</td><td>
					[search db=hymn/data/lyrics.db&eqhymndata=[hymns_no]][founditems]
					[wording][/founditems][/search]

					[hideif [search table=audio_gccsatx&eqmp3filedata=[hymns_no].mp3][numfound][/search]=0]<i class="fa">&#xf001;</i>[/hideif]
				</td></tr></table>
				
			</td><td valign=top [if [index]=[numfound]][then]class="bottom right" style="border-radius:0px 0px 5px 0px;"[/then][else]class="right"[/else][/if]>
			
			
			
			<a href="[thispage]?[security]&delete_hymn=yes&this_seq=[seq]" style="color:#d32f2f;" title="Delete"><i class="fa">&#xf00d;</i></a>
			
			[showif "[role]"="author"]
				[if [numfound]=[index]][then]
				<a href="[thispage]?[security]&change_order=move_up&this_seq=[seq]&upseq=[seq]" class="printable">up</a>
				[/then][else]
				<a href="[thispage]?[security]&change_order=move_up&this_seq=[seq]&upseq=[seq]" class="printable">up</a> &nbsp;
				
				<a href="[thispage]?[security]&change_order=move_down&this_seq=[seq]&downseq=[seq]" class="printable">down</a> 
				[/else][/if]
			[/showif]
			
			</td></tr>
				
			[/showif]
			[/founditems]
			
			
		[/else][/if]
		[/search]
		
		<tr><td colspan=3 style="padding:0px;">&nbsp;</td></tr>
		
	[/founditems]
	

	
	
	</table>
	[/search]
[showif "[role]"="author"]
RESORT (remove/pending SKU field)[/showif]
[showif "[change_order]"="move_up"]
	[search db=[fldr]/client/[theclient]/hymn.db&neseqdata=0&seqsort=1&seqtype=num]
	[replacefounditems][!]
	[/!]seq=[if [seq]=[upseq]][then][math][upseq]-1[/math][!]
	[/!][/then][else][!]
	[/!][showif [seq]=[math][upseq]-1[/math]][upseq][/showif][!]
	[/!][showif [seq]>[upseq]][seq][/showif][showif [seq]<[math][upseq]-1[/math]][seq][/showif][!]
	[/!][/else][/if][!]
	[/!][/replacefounditems] 
	[/search]
[redirect url=[url][thispage]?[security][/url]]
[/showif]

[showif "[change_order]"="move_down"]
	[search db=[fldr]/client/[theclient]/hymn.db&neseqdata=0&seqsort=1&seqtype=num]
	[replacefounditems][!]
	[/!]seq=[if [seq]=[downseq]][then][math][downseq]+1[/math][!]
	[/!][/then][else][!]
	[/!][showif [seq]=[math][downseq]+1[/math]][downseq][/showif][!]
	[/!][showif [seq]<[downseq]][seq][/showif][showif [downseq]>[math][downseq]+1[/math]][seq][/showif][!]
	[/!][/else][/if][!]
	[/!][/replacefounditems]
	[/search]
[redirect url=[url][thispage]?[security][/url]]
[/showif]




[showif "[the_year]"="[raw][the_year][/raw]"][text]the_year=[format days_to_date %Y][math]{[date]}[/math][/format][/text][/showif]
[showif "[the_month]"="[raw][the_month][/raw]"][text]the_month=[format days_to_date %m][math]{[date]}[/math][/format][/text][/showif]

<p>

[include file=[fldr]/inc/hymn/cal/calendar.inc&the_contents=[fldr]/inc/hymn/cal/c_cell.inc&the_month=[the_month]&the_year=[the_year]]

[showif "[role]"="author"]
<div style="padding-top:10px;"></div>
<div>
<a href="[thispage]?[security]&reset_this_hymn_date=yes&hymn_date=[hymn_date]"><button>Reset [format days_to_date  %b %d, %Y][hymn_date][/format] </button></a>
[showif "[reset_this_hymn_date]"="yes"]
[delete db=[fldr]/client/[theclient]/hymn.db&eqt_datedata=[hymn_date]]
[flushdatabases]
[redirect url=[url][thispage]?[security][/url]]
[/showif]
</div>
[/showif]


<div style="padding-top:10px;"></div>

<a href="[thispage]?[security]&q=[q]&this_t_date=[this_t_date]&manage_session=yes" class="printable" title="Manage Session"><button>Session</button></a>

<div style="padding-top:10px;"></div>


<div>
[search db=[fldr]/data/client.db&eqclient_iddata=[theclient]]
[founditems]
<a href="hymn/index.htm?r=[lowercase][logo][/lowercase]" target=_blank class="printable"><button>Public Hymnal</button></a>
[/founditems][/search]
</div>



					[!]========
					[include [fldr]/inc/hymn/sunday.txt]
					<div class="hymn_cloud">[include [fldr]/inc/hymn/cloud.txt]</div>
					==========[/!]

		</center>
		
		[!]===========================main page ends======================[/!]
			[/showif]
		[/hideif]
		[/hideif]

[!]============delete===========
table name=sunday_plot&fields=session,session_string]
1	date
2	Adult bible class
3	morning worship
4	vesper service
5	lord's supper
6	prayer meeting
[/table
========================[/!]




		[showif "[sunday_hymns]"="yes"]

			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Edit Sunday Hymns
<script>
function eraseText() {

document.getElementById("erase2").value = "";
document.getElementById("erase3").value = "";
document.getElementById("erase4").value = "";
document.getElementById("erase5").value = "";
document.getElementById("erase6").value = "";
document.getElementById("erase7").value = "";
document.getElementById("erase8").value = "";
document.getElementById("erase9").value = "";
document.getElementById("erase10").value = "";
document.getElementById("erase11").value = "";
document.getElementById("erase12").value = "";
document.getElementById("erase13").value = "";
}
</script>


<input type="button" value="Clear" onclick="javascript:eraseText();"> 				
				</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				
				
				
				<tr><td colspan=2 style="padding:10px;" class="top">


		<div style="height:250px;overflow-x:auto;">








					<center><table border=1>					
					[search db=[fldr]/client/[theclient]/hymn.db&neseqdata=[blank]&seqsort=1&seqtype=number&t_datesumm=t]
					[founditems]
					
					<tr><td colspan=4>[t_date]</td></tr>

						[search db=[fldr]/client/[theclient]/hymn.db&eqt_datedata=[t_date]&seqsort=1&seqtype=number&sessionsumm=t]
						[founditems]
						<tr><td>
							[search db=hymn/data/session.db&eqsessiondata=[session]]
							[founditems][session] - [tag]</td></tr>
							[/founditems][/search]
						[/founditems][/search]
					[/founditems][/search]
					
					
					
					

					<tr><td colspan=4><button style="cursor:pointer;padding:7px;">Save</button></td></tr>
		
					
					</table></center>
					</div>
				</td></tr></table>

			</div>
			</div>
			</center>
			</div>
		[/showif]
		
		[showif "[save_sunday_hymns]"="yes"]
[!]===[flushcache][flushdatabases]===[/!]
		[search db=[fldr]/client/[theclient]/hymn.db&neseqdata=[blank]&seqsort=1&seqtype=number]
		[replacefounditems]hymns_no=[interpret][hymns_no_[seq]][/interpret][/replacefounditems] 
		[/search]
		[commitdatabase db=[fldr]/client/[theclient]/hymn.db]
		[redirect url=[url][thispage]?[security][/url]]
		<a href="[thispage]?[security]" class="printable">Loading...</a>
		[/showif]

[table name=track&fields=hymn_track][listfiles path=hymn/data/sync/gccsatx/]
[filename]
[/listfiles][/table]



		[if [search db=hymn/data/lyrics.db&eqhymndata=[q]][numfound][/search]=1][then]
		[!]=====if found=1 <h1>Ok Found</h1>=========[/!]
		
				<div style="text-align:center;font-size:20px;padding:20px;">


				[showif "[if "[role]"="custom"][then][!]
				[/!][search db=hymn/data/local_right.db&equiddata=[uid]][!]
				[/!][founditems][hymn_editor][/founditems][/search][!]
				[/!][/then][else][hymn_editor][!]
				[/!][/else][/if]"="y"]
				<a href="[thispage]?[security]&q=[q]" class="printable"><i class="fa">&#xf021;</i></a> &nbsp;
				[/showif]

				Hymn No. [q] &nbsp; 
				


				
				[hideif [search table=track&eqhymn_trackdata=[q].db][numfound][/search]=0][!]
				[/!]<i class="fa" title="Synchronized Lyrics">&#xf022;</i>[/hideif]





[!]===========modal====[/!]


<i class="fa" title="Synchronized Lyrics" onclick="document.getElementById('hymn_list').style.display='block'" style="cursor:pointer;">&#xf02b;</i>



<div id="hymn_list" style="z-index:3;display:none;padding-top:70px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);">
<div style="margin:auto;position:relative;padding:0;outline:0;max-width:400px;" class="modal_bg">


<div style="padding:0.01em 16px;">

<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
Manage Hymn List</td><td align=right>
<span onclick="document.getElementById('hymn_list').style.display='none'" style="float:right;font-size:32PX;cursor:pointer;">&times;</span>
</td></tr>
<tr><td colspan=2 style="font-size:12px;">




<center>


<table border=1 cellpadding=7 cellspacing=0 width=100%>

[search db=[fldr]/client/[theclient]/hymn.db&eqt_datedata=[this_t_date]&seqsort=1&seqtype=number&session_tagsumm=t]
<tr><th colspan=3>[format days_to_date  %a %d %B, %Y][this_t_date][/format]</th><?tr>
[founditems]
	[search db=[fldr]/client/[theclient]/hymn.db&eqsession_tagdatarq=[session_tag]&eqt_datedatarq=[this_t_date]][founditems]
	<tr><td>[capitalize][session_tag][/capitalize]</td><td align=center[showif [hymns_no]=[q]] bgcolor=red[/showif]>
	[if [hymns_no]=[q]][then][hymns_no][/then][else]
	<a href="[thispage]?[security]&q=[hymns_no]&this_t_date=[t_date]" class="printable">[hymns_no]</a>
	[/else][/if]
	</td><td>
	<a href="[thispage]?[security]&delete_hymn=yes&this_seq=[seq]&this_t_date=[t_date]" class="printable" style="color:#d32f2f;"><i class="fa">&#xf00d;</i></a> 
	[hideif [hymns_no]=[q]]&nbsp; <a href="[thispage]?[security]&update_hymnary=yes&thisseq=[seq]&this_q=[q]&this_t_date=[t_date]" class="printable">Replace with hymn [q]</a>[/hideif]
	</td></tr>
	[/founditems][/search]
[/founditems]
[/search]



[table name=sessions&fields=seq,the_sessions]
[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]&sessionsort=1&session_tagsumm=t][founditems]
[session]	[session_string]
[/founditems][/search][!]
[/!][search db=[fldr]/client/[theclient]/hymn.db&neseqdata=[blank]&seqsort=1&seqtype=number&session_tagsumm=t][founditems]
[index]	[session_tag]
[/founditems][/search]
[/table]


<tr><form method="post" action="[thispage]?[security]&added_q=[q]&append_hymn=yes&this_t_date=[this_t_date]">
<td><select name="this_session_tag" required>
<option></option>
[search table=sessions&neseqdata=[blank]&seqsort=1&seqtype=number&the_sessionssumm=t]
[founditems]
<option value="[the_sessions]">[capitalize][the_sessions][/capitalize]</option>
[/founditems][/search]
</select>
&nbsp; 
<a href="[thispage]?[security]&q=[q]&this_t_date=[this_t_date]&manage_session=yes" class="printable" title="Manage Session"><i class="fa">&#xf0ad;</i></a>
</td><td>[q]</td><td>
<input type="text" name="ang_petsa" value="[date]" id="datepicker1" style="width:80px;" required>
<button>ADD</button></td></form></tr>
</table>

		

		
		
</center>



</td></tr>
</table>
<div>&nbsp;</div>


</div></div></div>

[!]===========modal====[/!]







	[showif "[if "[role]"="custom"][then][!]
	[/!][search db=hymn/data/local_right.db&equiddata=[uid]][!]
	[/!][founditems][hymn_editor][/founditems][/search][!]
	[/!][/then][else][hymn_editor][!]
	[/!][/else][/if]"="y"]
				
		<div style="cursor:pointer;padding:0px;" class="optiondown fa">&nbsp; 	&#xf107;  &nbsp;
		<div class="optiondown-content" style="font-family:arial;font-size:12px;background-color: #f9f9f9;[!]
		[/!]border:1px solid gray; text-align:left;left: 0;min-width: 250px;">
		<div style="padding-top:10px;"></div>
		<a href="[thispage]?[security]&q=[q]&hymn_edit=yes" class="printable"><i class="fa">&#xf14b;</i> &nbsp; Edit</a>
		<a href="https://gccsatx.com/hymns/search-hymn-lyrics?q=[search db=hymn/data/lyrics.db&eqhymndata=[q]][founditems][!]
		[/!][grep search= &replace=[url]+[/url]][wording][/grep][/founditems][/search]" [!]
		[/!]target=_blank class="printable"><i class="fa">&#xf002;</i>   Search</a>
		</div>
		</div>
	[/showif]


			
			

[!]===	
<hr>
	epelipsis for edit delete 
	<div style="cursor:pointer;" class="optiondown"> Drop
		<div class="optiondown-content top right bottom left" style="text-align:left;right: 0;min-width: 135px;">
			<a href="">&nbsp; xxx</a>
			
			<a href="">&nbsp; Delete</a>
		</div> 
	</div>
	
	[showif "[update_hymnary]"="yes"]
replace db=[fldr]/client/[theclient]/hymn.db&eqseqdata=[thisseq]]hymns_no=[this_q][/replace

[redirect url=[url][thispage]?[security]&q=[this_q][/url]]

<a href="[thispage]?[security]&q=[this_q]">Loading</a>
[/showif]
===[/!]









	<br>	
		[!]=======alternate=======[/!]
		[search db=hymn/data/lyrics.db&eqhseqdata=[!]
		[/!][search db=hymn/data/lyrics.db&eqhymndata=[q]][founditems][hseq][/founditems][/search][!]
		[/!]][showif [numfound]>1]
		([numfound] tunes: 
		[founditems]
		[if "[hymn]"="[q]"][then][hymn][/then][else]<a href="[thispage]?[security]&q=[hymn]" class="printable">[hymn]</a>[/else][/if]
		[hideif [index]=[numfound]],[/hideif]
		[/founditems])[/showif][/search]
		[!]=======alternate=======[/!]	
				</div>




	
				[if "[hymn_edit]"="yes"][then]
				
					[!]--Edit Hymn<br>--[/!]
					<table border=0 cellpadding=0 cellspacing=0 width=100%>
					<tr><td>
					
					<table border=1>
					[search db=hymn/data/lyrics.db&eqhymndata=[q]][founditems]
					<form method="post" action="[thispage]?[security]&q=[q]&hymntitle_edit_save=yes&lyrics=[lyrics]">
					<tr><td>First Line</td><td><input type="text" name="wording" value="[wording]" style="width:300px;"></td></tr>
					<tr><td>Alternate Title</td><td><input type="text" name="alt_title" value="[alt_title]" style="width:300px;"></td></tr>
					<tr><td>Author</td><td><input type="text" name="author" value="[author]" style="width:300px;"></td></tr>
					
					<tr><td>Year</td><td><input type="text" name="year" value="[year]" style="width:300px;"></td></tr>
					
					<tr><td>Verse</td><td><input type="text" name="verse_ref" value="[verse_ref]" style="width:300px;"></td></tr>
					
					<tr><td>Tune</td><td><input type="text" name="tune" value="[tune]" style="width:300px;"></td></tr>
					<tr><td>Metre</td><td><input type="text" name="metre" value="[metre]" style="width:300px;"></td></tr>
					
					
					<tr><td>Remark</td><td><input type="text" name="remark" value="[remark]" style="width:300px;"></td></tr>
					
					
					
					
					<tr><td colspan=2>					<button>Save</button></td></tr>
					</form>
					[/founditems]
					[/search]
					</table>
					
					</td><td align=right valign=top style="font-size:24px;">
					<a href="[thispage]?[security]&q=[q]" class="printable" title="Close"><i class="fa">&#xf00d;</i></a></td></tr>
					</table>
					
					
					<br>
					[search db=hymn/data/lyrics.db&eqhymndata=[q]]
					<center><table cellpadding=0 cellspacing=0 border=0>
					[founditems]
					<form method="post" action="[thispage]?[security]&q=[q]&hymn_save=yes&lyrics=[lyrics]">
					<tr><td align=center>
					
					<textarea name="song_content" rows=20 cols=50 style="padding:20px;width:90%;text-align:center;" class="left top right bottom">[!]
					[/!][include hymn/data/lyrics/[lyrics]]</textarea>
					
					</td></tr>
					<tr><td><button style="cursor:pointer;">Save</button></form>
					<a href="[thispage]?[security]&q=[q]"><button style="cursor:pointer;">Cancel</button></a>
					</td></tr>
					
					[/founditems]
					</table></center>
					[/search]
				[/then][else]
				[!]====display now====[/!]
		

					<div style="text-align:center;font-size:18px;font-family:serif;" id="lyrics">
					[search table=track&eqhymn_trackdata=[q].db]

					[if [numfound]=1][then]

[!]---with song tracker---[/!]
[search db=hymn/data/sync/gccsatx/[q].db&neseqdata=[blank]&seqsort=1&seqtype=number]
[founditems]

<span class="line_lyric"  data-start="[start]" data-end="[end]">
[lyric_string]</span><br>
[/founditems]
[/search]
<p>Amen.</p>


					[/then][else]
					
[!]---without song tracker---[/!]
[search db=hymn/data/lyrics.db&eqhymndata=[q]]
[founditems][grep search=
&replace=<br>][include hymn/data/lyrics/[lyrics]][/grep]
[/founditems]
[/search]
<p>Amen.</p>
<br>
					[/else][/if]
				
				[/search]


[search db=hymn/data/lyrics.db&eqhymndata=[q]]
<small><i>
[founditems]

[author] 
[hideif [countchars][year][/countchars]=0]([year])[/hideif]

[metre]<br>

[hideif [countchars][remark][/countchars]=0][remark]<br>[/hideif]
[/founditems]
</i></small>
[/search]
				</div>				
		
		
				[/else][/if]




[search table=audio_gccsatx&eqmp3filedata=[q].mp3]
[showif [numfound]=1]
<div style="text-align:center;">
<audio controls muted id="song">
<source src="hymn/audio/gccsatx/[q].mp3" type="audio/mpeg">
Your browser does not support the audio element.
</audio>
</div>
[/showif]
[/search]


[hideif [search table=track&eqhymn_trackdata=[q].db][numfound][/search]=0]

<script>
const audio = document.getElementById('song');
const lyrics = document.getElementById('lyrics');
const lineLyrics = lyrics.querySelectorAll('.line_lyric');

audio.addEventListener('timeupdate', function() {
  const currentTime = audio.currentTime;

  for (const lineLyric of lineLyrics) {
    const dataStart = parseInt(lineLyric.dataset.start);
    const dataEnd = parseInt(lineLyric.dataset.end);

    if (currentTime >= dataStart && currentTime < dataEnd) {
      lineLyric.classList.add('focus_hymn');
    } else {
      lineLyric.classList.remove('focus_hymn');
    }
  }
});
</script>
[/hideif]


[!]====
<audio style="border:10px solid lightblue;paDDING:10px; border-radius: 50px;" controls>
<source src="hymn/audio/gccsatx/133s.mp3" type="audio/mpeg">
Your browser does not support the audio element.
</audio>
===[/!]


		[/then][else]
		[!]=====if not found <h1>Not Found</h1>=========[/!]
		

		
			[if [countchars][q][/countchars]=0][then]
			<h3>Its like you didn't search for anything yet  or is blank</h3>
			[/then][else]

				[if [math][q]-[search db=hymn/data/lyrics.db&neseqdata=[blank]][max field=hseq][/search][/math]<[!]
				[/!][search db=hymn/ddata/lyrics.db&neseqdata=[blank]][max field=hseq][/search]][then]
				<h1>Hymn #[q] is not available. <br>Last hymn no. is [search db=hymn/data/lyrics.db&neseqdata=[blank]][max field=hseq][/search].</h1>
				[/then][else]
				[include [fldr]/inc/hymn/look_for_it.txt]
				[/else][/if]

			[/else][/if]
		
		[/else][/if]






		[!]=========index begin====[/!]
		
		[showif "[hymn_index]"="yes"]
		
		[!]=INDEX OF HYMNS = [search db=hymn/data/lyrics.db&neseqdata=[blank]][numfound][/search]
			verify engine limit:
			http://localhost/scripts/WebCatalogEngine/Admin/AdminPrefs.dna<br>
			http://157.230.9.81/WebDNA/Admin/AdminPrefs.dna
			max=[max_hymn]
		=[/!]
		
		[text]max_hymn=50[/text]
			
			<center>
			[search db=hymn/data/lyrics.db&neseqdata=[blank]&seqsort=1&seqtype=number&max=[max_hymn]&startat=[starthere]]
			

			<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;">
			<tr><td colspan=3>[numfound] hymn tunes</td></tr>
			<tr><td colspan=3>
			
				<table><tr>
				[shownext position=begin]
				<td style="padding:2px 5px;" class="top right bottom left"><a href="[thispage]?[security]&hymn_index=yes&starthere=[start]" class="printable" style="text-decoration:none;">
				[math]ceil([end]/[max_hymn])[/math]</a></td>
				[/shownext]
				
				[shownext position=middle]
				<td style="padding:2px 5px;background:#bb86fc;color:#000;" class="top right bottom left"><b>[math]ceil([end]/[max_hymn])[/math]</b></td>
				[/shownext]
				
				[shownext position=end]
				<td style="padding:2px 5px;" class="top right bottom left"><a href="[thispage]?[security]&hymn_index=yes&starthere=[start]" class="printable"  style="text-decoration:none;">[math]ceil([end]/[max_hymn])[/math]</a></td>
				[/shownext]
				</tr></table>
							
			</td></tr>
			[founditems]
			<tr><td><a href="[thispage]?[security]&q=[hymn]" class="printable">Hymn No. [hymn]</a></td><td>[wording]</td>
			<td>
		[showif "[hymn_add_more]"="y"]
			<a href="[thispage]?[security]&whathymn=[hymn]&hymn_index=yes&hymn_title_edit=yes&main_page=off" class="printable">edit</a>
			[/showif]
			</td>
			
			</tr>
			[/founditems]

			<tr><td colspan=3>

				<table><tr>
				[shownext position=begin]
				<td style="padding:2px 5px;" class="top right bottom left"><a href="[thispage]?[security]&hymn_index=yes&starthere=[start]" class="printable" style="text-decoration:none;">
				[math]ceil([end]/[max_hymn])[/math]</a></td>
				[/shownext]
				
				[shownext position=middle]
				<td style="padding:2px 5px;background:#bb86fc;color:#000;" class="top right bottom left"><b>[math]ceil([end]/[max_hymn])[/math]</b></td>
				[/shownext]
				
				[shownext position=end]
				<td style="padding:2px 5px;" class="top right bottom left"><a href="[thispage]?[security]&hymn_index=yes&starthere=[start]" class="printable"  style="text-decoration:none;">[math]ceil([end]/[max_hymn])[/math]</a></td>
				[/shownext]
				</tr></table>

			</td></tr>

			</table>
			[/search]
			</center>
					
		[/showif]
		
		[!]=========index end======[/!]







		[!]=======hymn function section ends================[/!]
	
	</td></tr>
	</table>



	</center>
	[!]============content ends===================[/!]
	</div>
	
	[/else][/if]
	[/hideif]

[!]===============Modal=========[/!]
[showif "[hymn_add]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Add Hymn No. [math][search db=hymn/data/lyrics.db&nehymndata=[blank]][max field=hymn][/search]+1[/math]</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">

							<table border=0 cellpadding=5 cellspacing=0><tr><td valign=top>
							<form method="post" action="[thispage]?[security]&addedhymn_save=yes">
							<input type="hidden" name="thehymn" value="[math][search db=hymn/data/lyrics.db&nehymndata=[blank]][max field=hymn][/search]+1[/math]">
							<input type="text" name="wording" style="padding:10px;width:430px;" placeholder="Firstline of hymn" required class="left top right bottom">
							</td></tr>
							<tr>
							<td><textarea name="song_content" rows=15 style="padding:10px;width:430px;" required class="left top right bottom" placeholder="Lyris here"></textarea></td></tr>
							<tr><td align=right>
							<button style="padding:2px;cursor:pointer;">Save</button>
							</td></tr>
							</form>
							</table>


				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]




[showif "[hymn_title_edit]"="yes"]

	<div style="z-index:3;display:block;padding-top:200px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:80%;padding-left:20px;padding-right:20px;" class="modal_bg">
	 <div style="overflow-x:auto;">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Edit title Hymn [whathymn]
	
				
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&hymn_index=yes" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
      

			[search db=hymn/data/lyrics.db&eqhymndata=[whathymn]]
			<center><table>
			[founditems]
			<form method="post" action="[thispage]?[security]&whathymn=[whathymn]&hymntitle_save=yes&hymn_index=yes">
			<tr><td><input type="text" name="wording" value="[wording]" style="width:600px;padding:20px;font-size:16px;"></td></tr>
			[!]====
			<tr><td><textarea name="song_content" rows=17 cols=50 style="padding:20px;width:430px;text-align:center;" class="left top right bottom">[!]
			[/!][include hymn/data/lyrics/[lyrics]]</textarea></td></tr>
			====[/!]
			<tr><td><button style="cursor:pointer;padding:7px;">Save</button></td></tr>
			</form>
			[/founditems]
			</table></center>
			[/search]
		
		</td></tr></table>
		</div>
	</div>
	</center>
	</div>


[/showif]

[showif "[manage_session]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
			 
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Manage Session				
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&q=[q]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
      

			[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]&sessionsort=1&sessiontype=number]
			<table cellpadding=7 cellspacing=0 border=1>
			<tr><th>Display<br>Order</th><th>Session</th><th colspan=4>Action</th></tr>
			[founditems]
			
[showif "[session_action]"="insert[session]"]
<tr>
<form method="post" action="[thispage]?[security]&manage_session=yes&create_new_session=yes">
<input type="hidden" name="q" value="[q]">
<input type="hidden" name="the_session" value="[session]">
<td align=center>[session]

</td><td><input type="text" name="create_this_session" value=""></td><td colspan=4>
<button>Save</button>
<a href="[thispage]?[security]&q=[q]&manage_session=yes"class="printable"><i class="fa">&#xf00d;</i></a>
</td>
</form>
</tr>
[/showif]

			<tr><td align=center>[session]</td><td>[capitalize][unurl][session_string][/unurl][/capitalize]</td><td>
			
			[hideif [session]=1]
			<a href="[thispage]?[security]&q=[q]&manage_session=yes&move_action=moveup&upline=[session]" [!]
			[/!]style="text-decoration:none;" title="Move Up" class="printable">&#9650;</a>
			[/hideif]
			</td><td>
			[hideif [session]=[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]][max field=session][/search]]
			<a href="[thispage]?[security]&q=[q]&manage_session=yes&move_action=movedown&downline=[session]" [!]
			[/!]style="text-decoration:none;" title="Move Down" class="printable">&#9660;</a>
			[/hideif]
			</td><td>
			<a href="[thispage]?[security]&q=[q]&manage_session=yes&session_action=insert[session]" class="printable" title="Add above this line">
			<i class="fa">&#xf148;</i></a>
			</td><td>
			<a href="[thispage]?[security]&q=[q]&manage_session=yes&delete_hymn_session=yes&this_hymn_session=[session]" class="printable" title="Delete">
			<i class="fa">&#xf00d;</i></a>
			</td></tr>
			[/founditems]
			</table>
			[/search]
		
		</td></tr></table>
		<div style="padding:10px;"></div>
[showif "[delete_hymn_session]"="yes"]
[delete db=[fldr]/client/[theclient]/session.db&eqsessiondata=[this_hymn_session]]
[writefile [fldr]/client/[theclient]/session.db]session	session_id	session_string
[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]&sessionsort=1&sessiontype=num][!]
[/!][founditems][!]
[/!][index]	[session_id]	[session_string]
[/founditems][/search]
[/writefile]
[flushcache][flushdatabases]
[wait]
[redirect url=[url][thispage]?[security]&q=[q]&manage_session=yes[/url]]
[/showif]

[showif "[create_new_session]"="yes"]
[writefile [fldr]/client/[theclient]/session.db]session	session_id	session_string
[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]&sessionsort=1&sessiontype=num][!]
[/!][founditems][!]
[/!][if [the_session]=[session]][then][math][session]+1[/math][/then][else][!]
[/!][if [the_session]<[session]][then][math][session]+1[/math][/then][else][session][/else][/if][/else][/if]	[session_id]	[session_string]
[/founditems][/search][the_session]	[math][search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]][max field=session_id]+1[/search][/math]	[!]
[/!][url][create_this_session][/url]
[/writefile]
[flushcache][flushdatabases]
[wait]
[redirect url=[url][thispage]?[security]&q=[q]&manage_session=yes[/url]]
[/showif]


[showif "[move_action]"="moveup"]
[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]&sessionsort=1&sessiontype=number]
[replacefounditems][!]
[/!]session=[if [session]=[upline]][then][math][upline]-1[/math][!]
[/!][/then][else][!]
[/!][showif [session]=[math][upline]-1[/math]][upline][/showif][!]
[/!][showif [session]>[upline]][session][/showif][showif [session]<[math][upline]-1[/math]][session][/showif][!]
[/!][/else][/if][!]
[/!][/replacefounditems] 
[/search]
[wait]
[redirect url=[url][thispage]?[security]&q=[q]&manage_session=yes[/url]]
[/showif]

[showif "[move_action]"="movedown"]
[search db=[fldr]/client/[theclient]/session.db&nesessiondata=[blank]&sessionsort=1&sessiontype=number]
[replacefounditems][!]
[/!]session=[if [session]=[downline]][then][math][downline]+1[/math][!]
[/!][/then][else][!]
[/!][showif [session]=[math][downline]+1[/math]][downline][/showif][!]
[/!][showif [session]<[downline]][session][/showif][showif [session]>[math][downline]+1[/math]][session][/showif][!]
[/!][/else][/if][!]
[/!][/replacefounditems]
[/search]
[wait]
[redirect url=[url][thispage]?[security]&q=[q]&manage_session=yes[/url]]
[/showif]

		</div>
	</div>
	</center>
	</div>

[/showif]

[!]=====ACTION=====[/!]




[showif "[hymntitle_edit_save]"="yes"]
[replace db=hymn/data/lyrics.db&eqhymndata=[q]]wording=[wording]&alt_title=[alt_title]&author=[author]&tune=[tune][!]
[/!]&metre=[metre]&verse_ref=[verse_ref]&year=[year]&remark=[remark][/replace]
[redirect url=[url][thispage]?[security]&q=[q][/url]]
[/showif]




[showif "[addedhymn_save]"="yes"]
[flushcache]
[flushdatabases]
[append db=hymn/data/lyrics.db][!]
[/!]sku=[search db=hymn/data/lyrics.db&neskudata=[blank]][math][max field=sku]+1[/math][/search][!]
[/!]&hymn=[thehymn]&lyrics=[thehymn].txt&wording=[wording][!]
[/!][/append]
[writefile hymn/data/lyrics/[thehymn].txt][song_content][/writefile]
<center style="padding-top:10px;">
<a href="[thispage]?[security]&q=[thehymn]" class="printable">Hymn [thehymn] has been added</a>
</center>
[/showif]

[showif "[hymntitle_save]"="yes"]
[flushcache]
[replace db=hymn/data/lyrics.db&eqhymndata=[whathymn]]wording=[wording][/replace]
[redirect url=[url][thispage]?[security]&hymn_index=yes[/url]]
<a href="[thispage]?[security]&hymn_index=yes">Loading...</a>
[/showif]

[showif "[hymn_save]"="yes"]
[writefile hymn/data/lyrics/[lyrics]][song_content][/writefile]
[waitforfile file=hymn/data/lyrics/[lyrics]]
[redirect url=[url][thispage]?[security]&q=[q][/url]]
<a href="[thispage]?[security]&q=[q]">Loading...</a>
[/waitforfile]
[/showif]



<div style="padding-bottom:20px;"></div>



</div></center>
</div>




[showif "[update_hymnary]"="yes"]
[replace db=[fldr]/client/[theclient]/hymn.db&eqseqdata=[thisseq]]hymns_no=[this_q][/replace]
[redirect url=[url][thispage]?[security]&q=[this_q][/url]]
<a href="[thispage]?[security]&q=[this_q]">Loading</a>
[/showif]


[showif "[delete_hymn]"="yes"]
[delete db=[fldr]/client/[theclient]/hymn.db&eqseqdata=[this_seq]]
[redirect url=[url][thispage]?[security][/url]]
[/showif]


[showif "[append_hymn]"="yes"]
[append db=[fldr]/client/[theclient]/hymn.db]sku=[search db=[fldr]/client/[theclient]/hymn.db&neskudata=[blank]][!]
[/!][if [numfound]=0][then]1[/then][else][math][max field=sku]+1[/math][/else][/if][!]
[/!][/search]&seq=[search db=[fldr]/client/[theclient]/hymn.db&neseqdata=[blank]][!]
[/!][if [numfound]=0][then]1[/then][else][math][max field=seq]+1[/math][/else][/if][!]
[/!][/search][!]
[/!]&t_date=[math]{[ang_petsa]}[/math]&hymns_no=[added_q]&session_tag=[this_session_tag][!]
[/!][/append]
[wait]
[redirect url=[url][thispage]?[security]&q=[added_q]&this_t_date=[this_t_date][/url]]


[/showif]





<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>




<button onclick="topFunction()" id="myBtn" title="Go to top">Top</button>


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