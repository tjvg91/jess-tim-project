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

<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
	<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile">
<div style="padding-bottom:13px;"></div>
</div>
</div>

<div class="noprint">
<div style="padding:10px;"></div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[include [fldr]/inc/mssd/small_meter_menu.txt]

</div></center>
</div>




[!]===================container begins     style="overflow:auto;"   ==============[/!]<div style="overflow:hidden;">


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[include [fldr]/inc/006_setup.txt]

<center>




		



		
		
	[if "[q]"="[raw][q][/raw]"][then]
		[search db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[concode]]
		[showif [numfound]=0]
		
		
		
		[include [fldr]/inc/mssd/small_meter_half.txt]
		
		[/showif]
		[/search]
	[/then][else]
	[text]inner_width=736[/text]
	
	<div style="float:right;font-size:32px;" class="noprint">
	<a href="[thispage]?[security]" class="printable"><i class="fa">&#xf00d;</i></a></div>
		[search db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[q]]
	
		[if [numfound]=1][then]
		
		[!]===========display job order contents begins=============[/!]
		[founditems]
		<div style="padding: 10px;">
			
			<div style="height: 5px;"></div>
			<table border=0 cellpadding=0 cellspacing=0>
			<tr><td colspan=3 class="noprint" style="background:#fff;"><div style="padding:7px;"></div></td></tr>
			<tr><td class="noprint" style="background:#fff;padding:7px;">&nbsp;</td>
			<td style="background:#fff;color:#000;">
			[include [fldr]/inc/mssd/small_meter_jo.txt]
		
			
			
	
			<table width=736 border=0 cellpadding=0 cellspacing=0>
			<tr><td align=left valign=top>
			<div style="font-size:10px; padding-left:2px;"><i class="fa">&#xf05a;</i> 
			For Water Meter Maintenance use only | 
			[hideif [countchars][serial_2][/countchars]=0]
			Printed: [format days_to_date %m.%d.%Y][math]{[date]}[/math][/format] | [/hideif] A4 paper size</div>
			</td><td style="font-size:10px; padding-right:2px;" align=right>
			Form Version 15 (2020) | Developed & Maintained for & by MSSD&nbsp;</td></tr></table>



			
			</td><td class="noprint" style="background:#fff;padding:7px;">&nbsp;</td></tr>
			<tr><td colspan=3 class="noprint" style="background:#fff;"><div style="padding:7px;"></div></td></tr></table>
		</div>
		[/founditems]
		[!]===========display job order contents ends=============[/!]
		[/then][else]
		
		<h1 style="margin-top:60px;">[q] Not Found <a href="mssd_sm.tpl?[security]&create_custom_joborder=yes&q=[q]"><button>Add</button></a></h1>
		[/else][/if]
		
		[/search]
	
	[/else][/if]




</center>



	












[showif "[edit_custom_joborder]"="yes"]
<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
<center>
<div style="max-width:90%;">
 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
 <div style="overflow-x:auto;">
	<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
	q=[q]</td><td align=right>
	<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&q=[q]" [!]
	[/!]style="text-decoration:none;" class="printable">&times;</a></span>
	</td></tr>
	<tr><td colspan=2 style="padding:10px;" class="top">

		[search db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[q]]
		<table border=0 cellpadding=4 cellspacing=0>
		<form method="post" action="[thispage]?[security]&q=[q]&update_this_small_jo=yes">
		[founditems]
		<tr><td>Account Name</td><td>:</td><td><input type="text" name="account_name" value="[account_name]"></td></tr>
		<tr><td>Account Number</td><td>:</td><td><input type="text" name="acct_no" value="[acct_no]"></td></tr>
		<tr><td>Lattitude</td><td>:</td><td><input type="text" name="lat" value="[lat]"></td></tr>
		<tr><td>Longitude</td><td>:</td><td><input type="text" name="long" value="[long]"></td></tr>
		<tr><td>Address</td><td>:</td><td><input type="text" name="address" value="[address]"></td></tr>
		<tr><td>Tel No.</td><td>:</td><td><input type="text" name="tel_no" value="[tel_no]"></td></tr>
		<tr><td>contact</td><td>:</td><td><input type="text" name="contact" value="[contact]"></td></tr>
		<tr><td>Date Installed</td><td>:</td><td><input type="text" name="ins_date" value="[ins_date]"></td></tr>
		<tr><td>Job Order No.</td><td>:</td><td><input type="text" name="jo_no" value="[jo_no]"></td></tr>
		<tr><td>Brand</td><td>:</td><td><input type="text" name="brand" value="[brand]"></td></tr>
		<tr><td>Size</td><td>:</td><td><input type="text" name="size" value="[size]"></td></tr>
		<tr><td>Serial Number</td><td>:</td><td><input type="text" name="sn" value="[sn]"></td></tr>
		[/founditems]
		<tr><td colspan=3><button>Save</button></td></tr>
		</form>
		</table>
		[/search]

	</td></tr></table>
</div>
</div>
</div>
</center>
</div>
[/showif]


[showif "[update_this_small_jo]"="yes"]
[replace db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[q]][!]
[/!]account_name=[account_name][!]
[/!]&acct_no=[acct_no][!]
[/!]&lat=[lat][!]
[/!]&long=[long][!]
[/!]&address=[address][!]
[/!]&tel_no=[tel_no][!]
[/!]&contact=[contact][!]
[/!]&ins_date=[ins_date][!]
[/!]&jo_no=[jo_no][!]
[/!]&brand=[brand][!]
[/!]&size=[size][!]
[/!]&sn=[sn][!]
[/!][/replace]
[redirect url=[url][thispage]?[security]&q=[q][/url]]
[/showif]



[showif "[create_custom_joborder]"="yes"]

TRANSFERRED TO BE OPENED IN MSSD_SM.TPL

<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
<center>
<div style="max-width:90%;">
 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
 <div style="overflow-x:auto;">
	<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
	Create New Concode</td><td align=right>
	<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&q=[q]" [!]
	[/!]style="text-decoration:none;" class="printable">&times;</a></span>
	</td></tr>
	<tr><td colspan=2 style="padding:10px;" class="top">

		
		<table border=0 cellpadding=4 cellspacing=0>
		<form method="post" action="[thispage]?[security]&q=[q]&create_concode=yes">
		
		<tr><td>Concode</td><td>:</td><td>
		
		[if "[q]"="[raw][q][/raw]"][then]
		<input type="text" name="concode" value="" required>
		[/then][else][q]
		<input type="hidden" name="concode" value="[q]">
		
		[/else][/if]</td></tr>
		<tr><td>Account Name</td><td>:</td><td><input type="text" name="account_name" value="" required autocomplete="off"></td></tr>
		<tr><td>Account Number</td><td>:</td><td><input type="text" name="acct_no" value=""></td></tr>
		<tr><td>Lattitude</td><td>:</td><td><input type="text" name="lat" value="" placeholder="Starts at 10..."></td></tr>
		<tr><td>Longitude</td><td>:</td><td><input type="text" name="long" value="" placeholder="Starts at 123..."></td></tr>
		<tr><td>Address</td><td>:</td><td><input type="text" name="address" value="" autocomplete="off"></td></tr>
		<tr><td>Tel No.</td><td>:</td><td><input type="text" name="tel_no" value="" autocomplete="off"></td></tr>
		<tr><td>contact</td><td>:</td><td><input type="text" name="contact" value=""></td></tr>
		<tr><td>Date Installed</td><td>:</td><td><input type="text" name="ins_date" value="" id="datepicker" autocomplete="off"></td></tr>
		<tr><td>Job Order No.</td><td>:</td><td><input type="text" name="jo_no" value="" required autocomplete="off"></td></tr>
		<tr><td>Brand</td><td>:</td><td><input type="text" name="brand" value="ARAD"></td></tr>
		<tr><td>Size</td><td>:</td><td>1/2"</td></tr>
		<tr><td>Serial Number</td><td>:</td><td><input type="text" name="sn" value="" autocomplete="off"></td></tr>
		
		<tr><td colspan=3><button>Save</button></td></tr>
		</form>
		</table>
		

	</td></tr></table>
</div>
</div>
</div>
</center>
</div>
[/showif]



[showif "[create_concode]"="yes"]

TRANSFERRED TO BE OPENED IN MSSD_SM.TPL

[search db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[concode]]
[if [numfound]=0][then]

[append db=[fldr]/client/[theclient]/db/profile_small.db][!]
[/!]ref_id=[search db=[fldr]/client/[theclient]/db/profile_small.db&neref_iddata=[blank]][math][max field=ref_id]+1[/math][/search][!]
[/!]&concode=[concode][!]
[/!]&account_name=[lowercase][account_name][/lowercase][!]
[/!]&acct_no=[acct_no][!]
[/!]&lat=[lat][!]
[/!]&long=[long][!]
[/!]&address=[address][!]
[/!]&tel_no=[tel_no][!]
[/!]&contact=[contact][!]
[/!]&ins_date=[ins_date][!]
[/!]&jo_no=[jo_no][!]
[/!]&brand=[lowercase][brand][/lowercase][!]
[/!]&size=0.5[!]
[/!]&sn=[sn][!]
[/!][/append]

[redirect url=[url][thispage]?[security]&q=[concode][/url]]

[/then][else]<center><h1>Concode [concode] already exist</h1></center>
[/else][/if]

[/search]
[/showif]

</div></center>
</div>










[!]===========modal====[/!]



<div class="noprint">
<div id="custom_remarks" style="z-index:3;display:none;padding-top:100px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);">
<div style="margin:auto;position:relative;padding:0;outline:0;width:1000px;" class="modal_bg">


<div style="padding:0.01em 16px;">
<span onclick="document.getElementById('custom_remarks').style.display='none'" style="float:right;font-size:32PX;cursor:pointer;">&times;</span>

<div style="height: 20px;"></div>
<div style="height: 300px; padding: 10px;">


<table>
<form method="post" action="[thispage]?[security]&q=[q]&save_remarks=yes">
<tr><td valign=top>

<script>
function eraseText() {
    document.getElementById("erase").value = "";
}
</script>

<input type="button" value="Clear" onclick="javascript:eraseText();"> <br>


<script type="text/javascript">
function add_sub(el)
{
   if (el.checked)
   {
	var total = el;
	total.form.elements['theremarks'].value+=el.value;
    }
else
{
var re=new RegExp('(.*)'+el.value+'(.*)$');
	el.form.elements['remarks'].value=el.form.elements['type'].value.replace(re,'$1$2');
		}
}
</script>



<input type="checkbox" value="<span class='remarks'><span class='remarks_p'><i class='fa'>&#xf0a2;</i> Follow-up</span></span> " onclick="add_sub(this);">
<i class='fa'>&#xf0a2;</i> &nbsp; Follow-up<br>
<input type="checkbox" value="<span class='remarks'><span class='remarks_p'><i class='fa'>&#xf00c;</i> &nbsp; Ready na</span></span> " onclick="add_sub(this);">
<i class='fa'>&#xf00c;</i> &nbsp; Ready na<br>

<input type="checkbox" value="<span class='remarks'><span class='remarks_p'><i class='fa'>&#xf0e5;</i> &nbsp; Consumer</span></span> " onclick="add_sub(this);">
<i class='fa'>&#xf0e5;</i> &nbsp; Consumer<br>

<input type="checkbox" value="<span class='remarks'><span class='remarks_p'><i class='fa'>&#xf095;</i> &nbsp; Contact: </span></span> " onclick="add_sub(this);">
<i class='fa'>&#xf095;</i> &nbsp; Contact<br>

<input type="checkbox" value="<span class='remarks'><span class='remarks_p'><i class='fa'>&#xf007;</i> &nbsp; Nikki </span></span> " onclick="add_sub(this);">
<i class='fa'>&#xf007;</i> &nbsp; Nikki<br>



<input type="checkbox" value="<span class='remarks'><span class='remarks_p'><i class='fa'>&#xf0e3;</i> &nbsp; Stolen Meter </span></span> " onclick="add_sub(this);">
<i class='fa'>&#xf0e3;</i> &nbsp; Stolen Meter<br>


</td><td>

[search db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[q]]
[founditems]
<textarea id="erase" name="theremarks" rows="12" cols="70" style="padding: 10px;">[remarks]</textarea>
[/founditems]
[/search]

</td></tr>
<tr><td colspan=2>
<button>Save</button>
</td>
</form>
</tr></table>





</div>

</div></div></div>
</div>

[!]===========modal====[/!]


[showif "[add_serial_nos]"="yes"]

			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:800px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Add Serial Nos</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				
				Paste from excel (10 columns) (multiple blank lines after last entry doesn't matter)
				
<form method="post" action="[thispage]?[security]&append_this_sn=yes&theyear=[theyear]">
<textarea name="encoder" rows="7" cols="100" style="font-size: 11px;" onclick="this.select()">1	5/10/2024	1623	201317314	201317314					
2	5/10/2024	1623	2018-09908	201809908					
4903	01/30/2024	952	201206308	201206308	229787	11465	248275	222	test
3	5/10/2024	1623	2011-07443	201107443					
4	5/10/2024	1623	2016-04826	201604826					</textarea>
<br>
<button>Tabulate</button>
</form>				
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>

[/showif]





[showif "[append_this_sn]"="yes"]



[table name=the_encoded&fields=rank,draw_date,req_id,half_sn,q_sn,concode,end_no,srs_ref,srs_no,remarks]
[encoder]
[/table]





			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:700px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Add Serial Nos</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">

	<table cellpadding=4 cellspacing=0 border=1>
	<tr><td>

			Are you sure? (this cannot be undone)
			<table border=0 cellpadding=14 cellspacing=0>
			<form method="post" action="[thispage]?[security]&confirm_append_this_sn=yes&theyear=[theyear]"><tr>
			<td>
			
			<textarea style="display:none;" name="encoder_final" rows="7" cols="50">[encoder]</textarea>
			<button>Yes</button></td>
			</form>
			<td><a href="[thispage]?[security]"><button>No</button></a></td></tr>
			</table>
	
	</td></tr>
	<tr><td>
	
		[search table=the_encoded&nedraw_datedata=[blank]&ranksort=1&ranktype=number]
		The following [numfound] item[showif [numfound]>1]s[/showif] will be appended to database:
		<div style="width:100%;height:200px;overflow-x:auto;">
		
		
		
		<table border=1>
		<tr><th>seq</th><th>draw_date</th><th>req_id</th><th>haf_sn</th><th>q_sn</th>
		<th>concode</th><th>end_no</th><th>srs_ref</th><th>srs_no</th><th>remarks</th>
		<th>verify</th></tr>
		[founditems]
		<tr><td>[math][last_number]+[index][/math]</td><td>[draw_date]</td><td>[req_id]</td>
		<td[showif [search db=[fldr]/client/[theclient]/[theyear]/half_sn.db&eqhalf_sndata=[half_sn]][numfound][/search]>0] style="background:red;color:#fff;"[/showif]>
		
		[half_sn]</td><td>[q_sn]</td><td>[concode]</td><td>[end_no]</td><td>[srs_ref]</td><td>[srs_no]</td><td>[remarks]</td>
	
		<td align=center>
		[if [countchars][q_sn][/countchars]=9][then]<i class="fa">&#xf00c;</i>[/then][else]<i class="fa" style="color:red;">&#xf00d;</i>[/else][/if]
	
		</td></tr>
		[/founditems]
		</table>
		</div>
		[/search]
	
	</td></tr>
	</table>

				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]


[showif "[confirm_append_this_sn]"="yes"]




[table name=the_encoded&fields=rank,draw_date,req_id,half_sn,q_sn,concode,end_no,srs_ref,srs_no,remarks]
[encoder_final]
[/table]



[text]last_number=[search db=[fldr]/client/[theclient]/[theyear]/half_sn.db&neseqdata=[blank]][!]
[/!][if [numfound]=0][then]1[/then][else][max field=seq][/else][/if][/search][/text]

[search table=the_encoded&nedraw_datedata=[blank]&ranksort=1&ranktype=number]
[founditems]
[append db=[fldr]/client/[theclient]/[theyear]/half_sn.db]seq=[math][last_number]+[index][/math][!]
[/!]&draw_date=[draw_date]&req_id=[req_id]&half_sn=[half_sn]&q_sn=[q_sn]&concode=[concode][!]
[/!]&end_no=[end_no]&srs_ref=[srs_ref]&srs_no=[srs_no]&remarks=[remarks][/append]
[/founditems]
[/search]



			
[redirect url=[url][thispage]?[security][!]
[/!]&query_mode=yes-yes-no[!]
[/!]&req_id=[search table=the_encoded&nereq_iddata=[blank]&req_idsumm=t][!]
[/!][founditems][req_id][/founditems][/search][!]
[/!]&draw_date=[search table=the_encoded&nedraw_datedata=[blank]&draw_datesumm=t][!]
[/!][founditems][draw_date][/founditems][/search][!]
[/!]&theyear=[theyear][/url]]

[/showif]






[showif "[save_remarks]"="yes"]
[replace db=[fldr]/client/[theclient]/db/profile_small.db&eqconcodedata=[q]]remarks=[url][theremarks][/url][/replace]
[redirect url=[url][thispage]?[security]&q=[q][/url]]
[/showif]






<div style="height: 20px;" class="noprint"></div>



[!]===================container ends==============[/!]</div>


<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>