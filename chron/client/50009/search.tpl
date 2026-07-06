<!HAS_WEBDNA_TAGS>
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]

<title>Water Meter Search</title>
[include inc/style.txt]
  <link rel="stylesheet" href="js/jquery-ui.css">

  <script src="js/jquery-1.12.4.js"></script>
  <script src="js/jquery-ui.js"></script>
  <script>
  $( function() {
    $( "#datepicker" ).datepicker();
  } );
  </script>
  



[!]=============modal============[/!]
<style>
<!--
/* @group Blink */
.blink {
	-webkit-animation: blink .75s linear infinite;
	-moz-animation: blink .75s linear infinite;
	-ms-animation: blink .75s linear infinite;
	-o-animation: blink .75s linear infinite;
	 animation: blink .75s linear infinite;
}
@-webkit-keyframes blink {
	0% { opacity: 1; }
	50% { opacity: 1; }
	50.01% { opacity: 0; }
	100% { opacity: 0; }
}
@-moz-keyframes blink {
	0% { opacity: 1; }
	50% { opacity: 1; }
	50.01% { opacity: 0; }
	100% { opacity: 0; }
}
@-ms-keyframes blink {
	0% { opacity: 1; }
	50% { opacity: 1; }
	50.01% { opacity: 0; }
	100% { opacity: 0; }
}
@-o-keyframes blink {
	0% { opacity: 1; }
	50% { opacity: 1; }
	50.01% { opacity: 0; }
	100% { opacity: 0; }
}
@keyframes blink {
	0% { opacity: 1; }
	50% { opacity: 1; }
	50.01% { opacity: 0; }
	100% { opacity: 0; }
}
/* @end */
-->







.w3-modal{z-index:3;display:none;padding-top:100px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.4)}
.w3-modal-content{margin:auto;background-color:#fff;position:relative;padding:0;outline:0;width:600px}
.w3-container{padding:0.01em 16px}.w3-panel{margin-top:16px;margin-bottom:16px}

.thumbnail{
position: relative;
z-index: 0;
}

.thumbnail:hover{
background-color: transparent;
z-index: 50;
}

.thumbnail span{ /*CSS for enlarged image*/
position: absolute;
background-color: #ddd;
padding: 5px;
left: -1000px;
visibility: hidden;
color: black;
text-decoration: none;
}

.thumbnail span img{ /*CSS for enlarged image*/
border-width: 0;
padding: 2px;
}

.thumbnail:hover span{ /*CSS for enlarged image on hover*/
visibility: visible;
top: -270px;
left: 100px; /*position where enlarged image should offset horizontally */

}


/* DROP LINKS */

.dropmore {
  position: relative;
  display: inline-block;
  
}

.dropmore-content {
  display: none;
  position: absolute;
  right: 0;
  background-color: #fff;
  min-width: 160px;
  border:1px solid #000;
  z-index: 1;
  padding:10px;
}

.dropmore-content a {
  color: black;
  padding: 5px;
  text-decoration: none;
  display: block;
}


.dropmore:hover .dropmore-content {display: block;}

</style>


<div class="noPrint">
[include inc/nav.txt]
</div>

<div class="dontdisplay">
[include inc/navi_print.txt]
</div>



<div style="padding:30px;">





<br>
<HR>

[showif "[query]"="serial number"]
<meta http-equiv="refresh"  content="0; url=serial.tpl">
Loading...
[/showif]


<p>
[text]findthis=[query][/text]



[!]
1 - [ListWords Words=[query]&Delimiters=,!-][word][/listwords]<br>
<li> Whole text Grep eg HERMAG VILLAGE A LIM DEVELOPMENT INC
<li> Dual Meters, 135562
<li> Part of text w/ single match (Hermag)
<li> Familiar strings ( PLAZA, CAPITOL)
<li> Concode
<li> Search Lilo-an or Liloan
<LI> Full Text
<p> Query = [query]
[/!]

[!]
Query=[query] / Ref_id=[ref_id]
<br>
Count = 
[HIDEIF [QUERY]=[RAW][QUERY][/RAW]]filled[/hideif],
[HIDEIF [ref_id]=[RAW][ref_id][/RAW]]naa[/hideif]
[/!]


[text]instance=[math][hideif [query]=[raw][query][/raw]]+1[/hideif][!]
[/!][hideif [ref_id]=[raw][ref_id][/raw]]+1[/hideif][/math][/text]



[search db=db/profile.db&eqaccount_namedata=[blank]&concodesort=1]

[hideif [numfound]=0]
	[hideif [instance]=1]
	<table border=1 cellpadding=7 cellspacing=0>
	<tr><th>index</th><th>REF_ID</th><th colspan=2>
	NEW Concode[showif [numfound]>1]s[/showif]
	</th></tr>
	[founditems]
	<tr><td>[index]</td><td>[ref_id]</td><td>

	[!]<a href="[thispage]?ref_id=[ref_id]&concode=[concode]&action=add">[concode]</a>[/!]
	
	<a href="add_concode.tpl?ref_id=[ref_id]">[concode]</a>
	
	</td>
	<td><a href="[thispage]?ref_id=[ref_id]&action=remove"><button>Remove</button></a>
	<td><a href="[thispage]?ref_id=[ref_id]&action=remove"><button>Remove</button></a>
	</td></tr>
	[/founditems]
	</table>
	<p>
	[/hideif]
	[hideif [instance]=0]
	<span style="border:1px solid #000; padding:7px;">
	<a href="search.tpl" style="text-decoration:none;Color:#000;">Incomplete </a> = <span class="counter">[numfound]</span> items.</span><p>[/hideif]
[/hideif]

[/search]



[search table=profile&wsquerydata=[query]]




[text]opencode=[!]
[/!][if "[query]"=[founditems]"[concode]"[/founditems]][then][!]
[/!]yes[/then][else]no[/else][/if][!]
[/!][/text]

[!]
OPENCODE? [opencode]
[/!]


[showif "[opencode]"="yes"]
[search db=db/profile.db&eqconcodedata=[query]]
	[showif [numfound]=1]

	[founditems]
		[search db=db/profile.db&eqref_iddata=[ref_id]]
		[text]ref_id=[ref_id][/text]
		[/search]
	[/founditems]
	[/showif]

	[showif [numfound]>1]
	[founditems]
	[index]. <a href="[thispage]?ref_id=[ref_id]">[concode]</a> - [account_name]<br>
	[/founditems]
	[/showif]
[/search]
[/showif]

[showif "[opencode]"="no"]
	[hideif [query]=[raw][query][/raw]]
	
		[search table=profile&waquerydata=[query]]
			[text]stringfound=[numfound][/text]
			[showif [numfound]=1]
			[founditems]
			[text]theref=[ref_id][/text][/founditems]
			[/showif]
		[/search]	
		[text]actualfind=[numfound][/text]
<span style="font-size:20px;">
		[hideif [stringfound]=0]
			[showif [actualfind]=0]
			Search for "<B>[findthis]</B>" found [stringfound] matching result.<p>
			[/showif]
		[/hideif]
		
		[showif [numfound]=1]Search for "<b>[findthis]</b>" found [numfound] matching result.<p>[/showif]
		
		[hideif [stringfound]=1]
			[showif [numfound]=0]Sorry, your s[/showif][showif [numfound]!0]S[/showif]earch for "<b>[findthis]</b>" 
		
		
		[showif [numfound]=0]has [/showif]
		
		 found 
		[hideif [numfound]=0][numfound][/hideif] 
		[showif [numfound]=0]no[/showif] 
		result[hideif [numfound]<2]s[/hideif] [showif [query]=isnumber]#[/showif].
</span>

[showif [numfound]=0]	
[search db=db/profile.db&neconcodedata=[blank]]

[text]nextref_id=[math][max field=ref_id]+1[/math][/text]
[/search]



<script type="text/javascript">
 var str1 = "[query]"
 if(isNaN(str1)){
	document.write();
 }else{
	document.write(" <a href='add_concode.tpl?command=append&db=db/profile.db&ref_id=[nextref_id]&concode=[query]'>ADD this</a>");
 }
</script>

[!]
	document.write(" <a href='[thispage]?command=append&db=db/profile.db&ref_id=[nextref_id]&concode=[query]'>ADD this</a>");
[/!]

	[showif [countchars][query][/countchars]>7]or <a href="serial.tpl?query=[query]">search it as a serial no. Here.</a>[/showif]


[/showif]
		<p>
		[/hideif]
	[/hideif]


<h2>

[search db=db/jobs.db&eqjo_nodata=[query]]
[hideif [numfound]=0]
[founditems] Found JO# 
<a href="job_order.tpl?sku=[sku]">[jo_no]</a>
[/founditems]
[/hideif]
[/search]

[search db=db/jobs.db&eqsndata=[query]&SNSumm=T]
[hideif [numfound]=0]
[founditems]SN. Found <a href="serial.tpl?query=[sn]">[sn]</a>
[/founditems]
[/hideif]
[/search]


[search table=profile&eqquerydata=[query]]
[hideif [numfound]=0]
[founditems]Concode <a href="search.tpl?ref_id=[ref_id]">[concode]</a>
[/founditems]
[/hideif]
[/search]

</h2>


<table cellpadding=7 cellspacing=0 border=0>
	[showif [numfound]>1]
		
		[founditems]
<tr><td style="border-bottom:1px solid #5a5a5a;" valign=top>[format .2d][index][/format]
	</td><td style="border-bottom:1px solid #5a5a5a;" align=center valign=top>
			[search db=db/profile.db&eqref_iddata=[ref_id]]
			[founditems]
			<a href="[thispage]?Ref_id=[ref_id]">[concode]</a> 
	</td><td style="border-bottom:1px solid #5a5a5a;">
	
				
				[search db=db/jobs.db&eqref_iddatarq=[ref_id]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date]
				[founditems]
				[showif [index]=1]([brand]-
				[search db=db/sizes.db&eqsizedata=[size]][founditems][sign][/founditems][/search]"&#216;)
[!]=======
[if [countchars][jo_no][/countchars]=0][then]first install[/then][else]
<a href="job_order.tpl?sku=[sku]">JO #[jo_no]</a> - ([ins_date])
[/else][/if]
======[/!]				
				
				[/showif]
			
			
				[/founditems]
				[/search]
		</td><td style="border-bottom:1px solid #5a5a5a;">	
			[search db=db/jobs.db&eqref_iddatarq=[ref_id]&deins_datesort=1&ins_datetype=date]
			[founditems]
			[hideif [countchars][ins_date][/countchars]!0]JO #<a href="job_order.tpl?sku=[sku]">[jo_no]</a>[/hideif]
			[/founditems]
			[/search]
			
		</td><td style="border-bottom:1px solid #5a5a5a;">	
			[boldwords words=[findthis]]
			[!][query][/!]
			[account_name]
			

				
			[showif [countchars][address][/countchars]!0], 
			[capitalize][address][/capitalize]
			[/showif]
			[/boldwords]
			<br>
			[/founditems][/search]
	</td><td style="border-bottom:1px solid #5a5a5a;">
	[search db=db/jobs.db&eqref_iddatarq=[ref_id]&nesndatarq=[blank]&deins_datesort=1&ins_datetype=date]
	[founditems]
	[showif [index]=1]
	
	[!][sku][/!]
	[ins_date] - [brand]-[size]" SN [sn]
	
	[/showif]
	[/founditems]
	[/search]
	</td></tr>		
	
		[/founditems]
</table>
<p>Search powered by: webDNA.
	[/showif]
	[showif [numfound]=1]
		[founditems]
			[search db=db/profile.db&eqref_iddata=[ref_id]]
			[founditems]
				[index]. 
				<a href="[thispage]?ref_id=[ref_id]">[concode]</a> [!]
				[/!]- [grep search=and&replace=[url]&[/url]][boldwords words=[findthis]][account_name][/boldwords][/grep][!]
				[/!][showif [countchars][address][/countchars]!0], 
				[capitalize][address][/capitalize]
				[/showif]
				
			[/founditems][/search]
		[/founditems]
	[/showif]
[/showif]







[/search]



[showif "[action]"="remove"]
[delete db=db/profile.db&eqref_iddata=[ref_id]]

[delete db=db/jobs.db&eqref_iddata=[ref_id]]
Ref ID #[ref_id] has been remove. 
<a href="[thispage]"><button>OK</button></a>
[/showif]

[showif [actualfind]=0]
			[search db=db/profile.db&eqref_iddata=[theref]]
			[founditems]
			[index]. 
			<a href="[thispage]?ref_id=[ref_id]">
				[concode]</a> [account_name][!]
				[/!][showif [countchars][address][/countchars]!0], 
				[capitalize][address][/capitalize]
				[/showif]
			[/founditems][/search]


[/showif]



















[!]===========================LEDGER BEGINS======================================[/!]

[hideif [ref_id]=[raw][ref_id][/raw]]

<table border=0><tr><td valign=top>[!]------------left pane--------------[/!]
	
	[include inc/detail_01.txt]
	



</td><td><div style="padding:4px;"></div></td>
<td style="border-left: 1px solid #000;"><div style="padding:4px;"></div></td>

<td valign=top>[!]------------right pane--------------[/!]


[table name=serialdate&fields=mtr,count,sku,ins_date,jo_no,brand,size,sn,remarks]
[search db=db/jobs.db&eqref_iddata=[ref_id]&ins_datesort=1&ins_datetype=date][founditems]
[showif [countchars][sn][/countchars]!0]1[/showif][!]
[/!][showif [countchars][sn][/countchars]=0]0[/showif]	[!]
[/!][showif [countchars][ins_date][/countchars]!0]0[/showif][!]
[/!][showif [countchars][ins_date][/countchars]=0]1[/showif]	[sku]	[math]{[ins_date]}[/math]	[jo_no]	[brand]	[size]	[sn]	[remarks]
[/founditems]
[/search]
[/table]



[search table=serialdate&neskudata=[blank]&countsort=1&ins_datesort=2&skusort=3]
[text]lastdate=[max field=ins_date][/text]
[/search]


[search table=serialdate&eqins_datedata=[lastdate]][founditems]
[text]lastsku=[sku][/text][/founditems][/search]





[table name=meter&fields=seq,mtr,count,sku,ins_date,jo_no,brand,size,sn,remarks]
[search table=serialdate&neskudata=[blank]&countsort=1&ins_datesort=2&skusort=3][founditems]
[math]100+[index][/math]	[mtr]	[count]	[sku]	[ins_date]	[jo_no]	[brand]	[size]	[sn]	[remarks]
[/founditems][/search]
[/table]





[!]=====================close BELOW here=================

				[include inc/debug_search.txt]

=====================close ABOVE here=================[/!]


[!]===final table===============[/!]

[table name=tablesort&fields=ref,seq,mtr,count,sku,serialdate,ref_sku,tab,jo_no]
[search table=meter&neskudata=[blank]&seqsort=1]
[founditems]
[text]ref=[!]
[/!][search table=meter&neskudata=[blank]&seqsort=1&max=[index]][!]
[/!][math]100+[founditems]+[mtr][/founditems][/math][!]
[/!][/search][!]
[/!][/text][ref]	[seq]	[mtr]	[count]	[sku]	[ins_date][!]
[/!][text]look=[if [ref]=101][then][ref][/then][else][math][ref]-1[/math][/else][/if][/text][!]
[/!][text]here=[!]
[/!][if [count]=0][then][text]tab=test[/text][!]
[/!][look][/then][else][text]tab=map[showif "[mapfile]"="[concode].png"]&subtab=photo[/showif][/text][!]
[/!][search table=meter&eqskudata=[lastsku]][!]
[/!][founditems][seq][/founditems][/search][!]
[/!][/else][/if][/text][!]
[/!][text]ref_sku=[!]
[/!][search table=meter&eqseqdata=[here]][!]
[/!][founditems][sku][/founditems][/search][!]
[/!][/text]	[ref_sku]	[tab]	[jo_no]
[/founditems]
[/search]
[/table]










	[include inc/detail_02.txt]


</td></tr>
</table>
[/hideif]

[!]===========================LEDGER ENDS======================================[/!]




















[hideif [ref_id]=[raw][ref_id][/raw]]







Default SKU = 


[search table=tablesort&eqmtrdata=1]
[text]lastdate=[max field=serialdate][/text]
[/search]
[text]defaultsku=[!]
[/!][search table=tablesort&eqserialdatedata=[lastdate]][!]
[/!][founditems][sku][/founditems][/search][!]
[/!][/text]

"[defaultsku]"

[text]size=[search db=db/jobs.db&eqskudata=[defaultsku]][founditems][size][/founditems][/search][/text]
[size]



<br>











<p>

<fieldset style="padding:5px; border:1px solid #000; width:600px;">
<legend align=left style="padding:4px; background-color:#000; color:#fff;font-family:sans-serif;">&nbsp; Action: &nbsp;</legend>
<div>


[showif "[action]"="parse"]

	[hideif [coords]![raw][coords][/raw]]
	<form method="post" action="[thispage]?ref_id=[ref_id]&action=parse">
	<input type="text" name="coords" value="" size="50">
	<input type=submit value="parse">
	</form>
	[/hideif]

[table name=coords&fields=lat,long]
[hideif [coords]=[raw][coords][/raw]][grep search=[ ]&replace=][coords][/grep][/hideif]
[/table]

	[search table=coords&nelongdata=[blank]]
	[founditems]

	
	<form method="post" action="[thispage]?ref_id=[ref_id]">
<input type="hidden" name="command" value="replace">
<input type="hidden" name="template" value="[thispage]">
<input type="hidden" name="db" value="db/profile.db">
<input type="hidden" name="eqref_iddata" value="[ref_id]">
<li> Latitude <input type="text" value="[lat]" name="lat">
<li> Longitude <input type="text" value="[long]" name="long">
<input type="submit" value="save">
<input type="button" value="cancel" onclick="window.location.href='[thispage]?ref_id=[ref_id]'">
	[/founditems]
	[/search]

[/showif]


[showif [action]=[raw][action][/raw]]Waiting for action / command.[/showif]

[!]
[defaultsku] =
[search db=db/jobs.db&eqSkuData=[defaultsku]]
[numfound][/search]
[/!]

ADD <a href="[thispage]?ref_id=[ref_id]&concode=[concode]&action=add">[concode]</a>

[showif "[action]"="add"]

add_concode.tpl

[/showif]





[showif "[action]"="profile"]
	<form method="post" action="[thispage]?ref_id=[ref_id]">
	<input type="hidden" name="command" value="replace">
	<input type="hidden" name="template" value="[thispage]">
	<input type="hidden" name="db" value="db/profile.db">
	<input type="hidden" name="eqref_iddata" value="[ref_id]">
	[search db=db/profile.db&eqref_iddata=[ref_id]]
	[founditems]
	<li> Concode: 
	[hideif "[subaction]"="editconcode"]
	<a href="[thispage]?ref_id=[ref_id]&action=profile&subaction=editconcode">[Concode]</a>
	[/hideif]
	[showif "[subaction]"="editconcode"]
	<input type="text" name="concode" value="[concode]">
	[/showif]
	
	<li> Ref ID: [ref_id]
	<li> Accoun Name <input type="text" name="account_name" value="[account_name]" size=50>
	<li> Address <input type="text" value="[address]" name="address" size=50>
	<li> Status: 
	
	
	
	<input list="status" type="text" name="status" value="[status]">
	[search db=db/profile.db&neref_iddata=[blank]&statussumm=t]
	<datalist id="status">
	[founditems][!]
	[/!]<option>[status]</option>[!]
	[/!][/founditems]
	</datalist>
	[/search]
	
	
	<li> Group 
	<input LIST="GROUP" type="text" value="[group]" name="group">
	[search db=db/profile.db&neref_iddata=[blank]&groupsumm=t]
	<datalist id="GROUP">
	[founditems][!]
	[/!]<option>[group]</option>[!]
	[/!][/founditems]
	</datalist>
	[/search]	
	
	<small> PROD, COMM, DMA, HYDRANT</small>
	<li> Acct No. <input type="text" value="[acct_no]" name="acct_no">
	<li> Tel No <input type="text" value="[tel_no]" name="tel_no">
	<li> Contact Person <input type="text" value="[contact]" name="contact">
	<li> Latitude <input type="text" value="[lat]" name="lat">
	<li> Longitude <input type="text" value="[long]" name="long">


	[/founditems][/search]<br>
	<input type="submit" value="save">
	
	<input type="button" value="cancel" onclick="window.location.href='[thispage]?ref_id=[ref_id]'">


	[!]<button>update</button>[/!]
	</form>

[/showif]

[showif "[action]"="edit"]
Edit SKU = [sku]

<form method="post" action="[thispage]?ref_id=[ref_id]">
<input type="hidden" name="command" value="replace">
<input type="hidden" name="template" value="[thispage]">
<input type="hidden" name="db" value="db/jobs.db">
<input type="hidden" name="eqskudata" value="[sku]">
[search db=db/jobs.db&eqskudata=[sku]]
[founditems]
<li> Installation Date <input type=date name="ins_date" value="[ins_date]" id="datepicker">**
<li> Brand: 
	<select name="brand">
	<option value=""></option>
[text]thisbrand=[brand][/text]

[search db=db/brands.db&nerefdata=[blank]&brandsort=1]
[founditems]
<option value="[brand]"[showif "[brand]"="[thisbrand]"] selected[/showif]>[brand_name]</option>
[/founditems]
[/search]
	</select>




<li> Size 



	<select name="size">
	<option value=""></option>
[text]thesize=[size][/text]
[search db=db/sizes.db&nesizedata=[blank]&sizesort=1&sizetype=number]
[founditems]
<option value="[size]"[showif "[size]"="[thesize]"] selected[/showif]>[sign]"</option>
[/founditems][/search]
</select>



<li> Serial No. 


<input type=text list="sn" name="sn" value="[sn]" class="select">
<datalist id="sn">
[search db=db/jobs.db&neskudata=[blank]&snsumm=t&snsort=1]
[founditems]
<option>[sn]</option>
[/founditems]
[/search]
</datalist>

<select name="mtr_cond">
<option></option>
<option value="rec"[showif "[mtr_cond]"="rec"] selected[/showif]>Recon</option>
<option value="new"[showif "[mtr_cond]"="new"] selected[/showif]>Brand New</option>
</select>



[mtr_cond]

	<li> Remarks :<br> <textarea name="remarks" rows=2 cols=50>[remarks]</textarea>
	
[/founditems]<br>
[/search]
<input type="submit" value="save">
<input type="button" value="cancel" onclick="window.location.href='[thispage]?ref_id=[ref_id]'">
</form>
[/showif]

[showif "[action]"="delete"]
	Are you sure to delete SKU [sku]? 
	<a href="[thispage]?ref_id=[ref_id]&sku=[sku]&erase=yes"><button>Yes</button></a> &nbsp; 
	<a href="[thispage]?ref_id=[ref_id]"><button>No</button></a> 
	[/showif]
	
	[showif "[erase]"="yes"]
	SKU = [sku] has been deleted!
	[delete db=db/jobs.db&eqskudata=[sku]] 
	<a href="[thispage]?ref_id=[ref_id]"><button>OK</button></a> 
[/showif]


[showif "[action]"="create"]


Create
[/showif]
</div>


[/hideif]

</fieldset>



