<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<head>
<title>[thislogo][!]
[/!][search table=page_title&eqpage_filedata=[thispage]][!]
[/!][hideif [numfound]=0] - [founditems][page_label][/founditems][/hideif][!]
[/!][/search][!]
[/!]
[hideif "[idno]"-"[raw][idno][/raw]"]
- 
[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]]
[founditems]
[firstname] [lastname] 
[/founditems][/search]
[/hideif]

</title>
[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]

[!]====conflicts with datepciker script @ 004_header.TXT
<script src="[fldr]/lib/jquery-3.3.1.min.js" type='text/javascript'></script>
===[/!]

<script type='text/javascript'>
            $(document).ready(function(){
                // Check or Uncheck All checkboxes
                $("#checkall").change(function(){
                   var checked = $(this).is(':checked');
                   if(checked){
                     $(".checkbox").each(function(){
                       $(this).prop("checked",true);
                     });
                   }else{
                     $(".checkbox").each(function(){
                       $(this).prop("checked",false);
                     });
                   }
               });
                
               // Changing state of CheckAll checkbox 
               $(".checkbox").click(function(){
    
                  if($(".checkbox").length == $(".checkbox:checked").length) {
			         $("#checkall").prop("checked", true);
		          } else {
			         $("#checkall").removeAttr("checked");
		          }

               });
            });
  </script>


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

[!]==== 
<div class="noprint">
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
[founditems]
<h1>[title] 
<span class="printthis">
<span style="border:1px solid #000;padding:4px;border-radius:15px;float:right;">&nbsp;CONFIDENTIAL&nbsp;</span></h1>
</span>
[/founditems][/search]
</div></center>
<hr>
</div>
====[/!]



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]

<div style="padding:7px;"[showif "[school_action]"="form137"] class="noprint"[/showif]>[!]========SPACER===========[/!]</div>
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




[!]============content starts=================[/!]








<div class="noprint">
[include [fldr]/inc/school/search.txt]
</div>




[table name=folder&fields=folder][listfiles path=[fldr]/client/[theclient]/files/photo_stud/]
[hideif [isfolder]=f][filename][/hideif]
[/listfiles][/table]

[table name=photos&fields=folderyear,photoid][search table=folder&gefolderdata=0&foldersort=1][founditems]
[folder]	[listfiles path=[fldr]/client/[theclient]/files/photo_stud/[folder]/&name=[idno]&exact=f][!]
[/!][filename][/listfiles]
[/founditems][/search][/table]


[table name=covidmode&fields=syear,modality]
2019	online mode
2020	online mode
2021	online mode
2022	blended mode
[/table]

[showif "[school_action]"="search"]
	<div style="min-height:300px;padding:10px;">
	[include [fldr]/inc/school/result.txt]
	</div>
[/showif]

<div style="padding:7px;"[showif "[school_action]"="form137"] class="noprint"[/showif]></div>






[table name=folder&fields=folder][listfiles path=[fldr]/client/[theclient]/files/photo_stud/]
[hideif [isfolder]=f][filename][/hideif]
[/listfiles][/table]

[table name=photos&fields=folderyear,photoid][search table=folder&gefolderdata=0&foldersort=1][founditems]
[folder]	[listfiles path=[fldr]/client/[theclient]/files/photo_stud/[folder]/&name=[idno]&exact=f][!]
[/!][filename][/listfiles]
[/founditems][/search][/table]


[!]=============================
		************************
		LINUX:
		An unknown error occurred:
		FileNotFound
		[idno]
		
		************************
		have a look at the WebDNA ErrorMessages.db
		
		add a new record
		
		FileNotFound<tab>
		
		Flush your db’s and then when there is no file found it will return a blank message.
		************************
============================[/!]

[!]table name=card[/!]
[include [fldr]/inc/school/table_school_cards.txt]

[table name=grades&fields=grade][listfiles path=[fldr]/client/[theclient]/grades/]
[filename][/listfiles]
[/table]

[!]
[search table=grades&negradedata=[blank]]
[founditems]
[index]. [grade]<br>
[/founditems]
[/search]
[/!]




[!]========tab start========[/!]

<div class="noprint" style="overflow-x:auto;">
[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]]
[showif [numfound]=1]
<table cellpadding="0" cellspacing=0 border=0 width=100%><tr>
<td class="bottom" style="padding:7px;font-size:24px;"><i class="fa">&#xf007;</i>
[founditems]
[capitalize][firstname] [!]
[/!][hideif [countchars][mdlname][/countchars]=0][!]
[/!][getchars start=1&end=1][mdlname][/getchars].[!]
[/!][/hideif] [lastname] [extn][/capitalize]

[showif [search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodata=[idno]][numfound][/search]=0]
<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&delete_thisprofile=yes">[!]
[/!]<button style="background:red;color:#fff;cursor:pointer;border:none;padding:2px 4px;">Delete</button></a>
[/showif]


[showif "[delete_thisprofile]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Please Confirm</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				<h3 class="blink">Deleting [capitalize][firstname] [!]
				[/!][hideif [countchars][mdlname][/countchars]=0][!]
				[/!][getchars start=1&end=1][mdlname][/getchars].[!]
				[/!][/hideif] [lastname] [extn][/capitalize]</h3>
				<h2>Are you sure?</h2>
				<div style="padding:18px;">
				<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&delete_thisprofile_confirmed=yes">[!]
				[/!]<button style="font-size:24px;padding:7px;cursor:pointer;">Yes</button></a> &nbsp; &nbsp; [!]
				[/!]<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]">[!]
				[/!]<button style="font-size:24px;padding:7px;cursor:pointer;">No</button></a>
				</div>
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]
[showif "[delete_thisprofile_confirmed]"="yes"]
[delete db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]]
 [redirect url=[url]main.tpl?[security][/url]]
[/showif]

</td>
<td class="bottom noprint" style="padding:7px;font-size:24px;" title="Latest School Year">
<div style="padding:4px;" class="left top right bottom">
	[!]========detect start===[/!]
		[search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodata=[idno]&desyearsort=1&syeartype=number]
		[if [numfound]=0][then]
		Inactive / No class enrollment
		[/then][else][text]latestsy=[max field=syear][/text][/else][/if]
		[text]initialsy=[min field=syear][/text]
		[/search]
		
		[search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqsyeardatarq=[latestsy]]
		[founditems][text]latestlevel=[level][/text][text]latestclass=[class][/text]
		[/founditems]
		[/search]
	[!]========detect end===[/!]
[hideif [search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodata=[idno]][numfound][/search]=0]
	[if [theyear]=[latestsy]][then]
	<a href="school_list.tpl?[security]&tab=grade&subtab=[latestlevel]" class="printable">
	[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latestlevel]][founditems][grade][/founditems][/search] -
	SY-[latestsy]-[math][latestsy]+1[/math]</a>[/then][else]
	<a href="school_list.tpl?[security]&listing=all&what_sy=[latestsy]&what_grade=[latestlevel]" class="printable">
	[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latestlevel]][founditems][grade][/founditems][/search] -
	SY-[latestsy]-[math][latestsy]+1[/math]</a>[/else][/if]
[/hideif]
</div>
</td>
[/founditems]

<td class="bottom">&nbsp;</td>
[text]profile_tab=padding:7px;width:70px;text-align:center;font-weight:bold;[/text]

<td class="left top right[hideif "[school_action]"="getprofile"] bottom[/hideif]" style="[profile_tab]" title="Student Profile">[!]
[/!]<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=getprofile" style="text-decoration:none;" class="printable">Profile</a></td>
<td class="bottom"><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[school_action]"="bill"] bottom[/hideif]" style="[profile_tab]" title="Billing">[!]
[/!]<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=bill" style="text-decoration:none;" class="printable">Billing</a></td>

<td class="bottom"><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="left top right[hideif "[school_action]"="form137"] bottom[/hideif]" style="[profile_tab]" title="Student Grades">[!]
[/!]<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=form137" style="text-decoration:none;" class="printable">Form 137</a></td>	

<td class="bottom"><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>


<td class="left top right[hideif "[school_action]"="req_ltr"] bottom[/hideif]" style="[profile_tab]" title="Letter of Request">[!]
[/!]<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=req_ltr" style="text-decoration:none;" class="printable">Req. Letter[!]
[/!][hideif [search db=[fldr]/client/[theclient]/form137_req.db&eqidnodata=[idno]&req_datesort=1&req_datetype=date][numfound][/search]=0][!]
[/!] <span style="color:[if "[t]"="d"][then]#fff[/then][else]red[/else][/if];">*</span>[/hideif]</a>
</td>	

[!]===this table is found in student.tpl (thispage) & list_current.TXT====[/!]
[table name=diploma&fields=diploma_grade,ang_grado,papel,canva_cert]
104	K2	pre-elementary education	pre_elem.png
110	G6	elementary	elem.png
114	G10	junior high school	junior_high.png
[/table]


[search table=diploma&eqdiploma_gradedata=[latestlevel]]
[if [numfound]=0][then]

<td class="bottom"><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>
<td class="left top right bottom" style="[profile_tab]color:#555;cursor:not-allowed;" title="Diploma">Diploma

</td>

[/then][else]
<td class="bottom"><img src="[fldr]/img/indent.gif" width="5" height="1" border="0"></td>

<td class="left top right[hideif "[school_action]"="diploma"] bottom[/hideif]" style="[profile_tab]" title="Diploma">[!]
[/!]<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=diploma&get_diploma_id=[idno]" style="text-decoration:none;" class="printable">[!]
[/!]Diploma /<br>Loyalty[!]
[/!][hideif [search db=[fldr]/client/[theclient]/form137_req.db&eqidnodata=[idno]&req_datesort=1&req_datetype=date][numfound][/search]=0][!]
[/!] <span style="color:[if "[t]"="d"][then]#fff[/then][else]red[/else][/if];">*</span>[/hideif]</a>
[!]===&what_sy=[latestsy]&what_grade=[latestlevel]=====[/!]
</td>
[/else][/if]

[/search]


<td class="bottom" style="padding:7px;">&nbsp; &nbsp;</td>
</tr></table>
<div style="padding:4px;"></div>
[/showif]
[/search]
</div>
[!]========tab ends========[/!]



<div style="overflow-y:auto;" >
[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]]
[founditems]
[text]thisidno=[idno][/text]

[table name=related&fields=idnos][search db=[fldr]/client/[theclient]/school_profile.db&eqlastnamedatarq=[lastname]][founditems]
[idno]
[/founditems][/search][!]
[/!][search db=[fldr]/client/[theclient]/school_profile.db&neidnodatarq=[thisidno]&eqmdlnamedatarq=[lastname]][founditems]
[idno]
[/founditems][/search][!]
[/!][hideif [countchars][mdlname][/countchars]=0][search db=[fldr]/client/[theclient]/school_profile.db&neidnodatarq=[thisidno]&eqlastnamedatarq=[mdlname]][founditems]
[idno]
[/founditems][/search][/hideif][!]
[/!][hideif [countchars][mdlname][/countchars]=0][search db=[fldr]/client/[theclient]/school_profile.db&neidnodatarq=[thisidno]&eqmdlnamedatarq=[mdlname]][founditems]
[idno]
[/founditems][/search][/hideif][/table]

[/founditems]
[/search]

[showif "[school_action]"="enroll"]
<table><tr><td valign=top style="width:200px;">
<h1>Enrollment</h1>




[!]===
[if "[role]"="author"][then]
<a href="school_set.tpl?[security]&display_set=school_days"><button style="padding:7px;cursor:pointer;width:100%;">Add School Year</button></a>
<p>
	[if "[mass_enroll]"="on"][then]
	<a href="[thispage]?[security]&theyear=[theyear]&school_action=[school_action]"><button style="padding:7px;cursor:pointer;width:100%;">Individual Enroll</button></a>
	[/then][else]
	<a href="[thispage]?[security]&school_action=enroll&mass_enroll=yes"><button style="padding:7px;cursor:pointer;width:100%">Batch Enroll</button></a>
	[/else][/if]
[/then][else]Add School Year[/else][/if]
<p>
====[/!]

[if "[role]"="author"][then]
<a href="school_set.tpl?[security]&display_set=school_days"><button style="padding:7px;cursor:pointer;width:100%;">Add School Year</button></a>
[/then][else]
<button style="padding:7px;cursor:not-allowed;width:100%;">Add School Year</button>
[/else][/if]


<p>
<a href="[thispage]?[security]&theyear=[theyear]&school_action=[school_action]"><button style="padding:7px;cursor:pointer;width:100%;">Individual Enroll</button></a>
<p>
[if "[role]"="author"][then]
<a href="[thispage]?[security]&school_action=enroll&enroll_mode=mass"><button style="padding:7px;cursor:pointer;width:100%">Batch Enroll</button></a>
[/then][else]
<button style="padding:7px;cursor:not-allowed;width:100%;">Batch Enroll</button>
[/else][/if]

<p>
[if "[role]"="author"][then]
<a href="[thispage]?[security]&school_action=enroll&enroll_mode=csv"><button style="padding:7px;cursor:pointer;width:100%">CSV Method</button></a>
[/then][else]
<button style="padding:7px;cursor:not-allowed;width:100%">CSV Method</button>
[/else][/if]
</td><td>&nbsp;</td><td>



[showif "[enroll_mode]"="mass"]
[include [fldr]/inc/school/enroll_mass.txt]
[/showif]

[showif "[enroll_mode]"="csv"]
[include [fldr]/inc/school/enroll_csv.txt]
[/showif]

[showif "[raw][enroll_mode][/raw]"="[enroll_mode]"]
[include [fldr]/inc/school/enroll.txt]
[/showif]



</td></tr></table>
[/showif]

[showif "[school_action]"="bill"]

<table>
<tr><td valign=top>
<div style="font-size:32px;">Billing:</div>



[!]====table=related @ student.tpl=======[/!]
	[search table=related&neidnosdata=[blank]&idnossumm=t]

	[showif [numfound]=0]No [/showif]Related search:<p>
	[founditems]
		[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idnos]]
		[founditems]
		[showif [thisidno]=[idno]]x[/showif]
		<a href="student.tpl?[security]&theyear=[theyear]&idno=[idno]&school_action=bill" [!]
			[/!]style="color:[if "[t]"="d"][then]#bb86fc[/then][else]#3700b3[/else][/if];">[capitalize][firstname] [mdlname] [lastname][/capitalize]</a>
		[/founditems][/search]
	<br>
	[/founditems]
	[/search]

</td><td valign=top>

	[search db=[fldr]/client/[theclient]/tuition.db&neseqdata=[blank]&seqsort=1&seqtype=number]
	<table border=1 style="border-collapse:collapse;" cellpadding=10 cellspacing=>
	[founditems]
	<tr><td>[seq]</td><td>[particulars]</td><td align=right>
	[format thousands .2f][!]
	[/!][interpret][!]
	[/!][[lowercase][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latestlevel]][founditems][grade][/founditems][/search][/lowercase]][!]
	[/!][/interpret][!]
	[/!][/format]
	</td></tr>
	[/founditems]
	<tr><td>&nbsp;</td><td>TOTAL</td><td align=right>
	[format thousands .2f][!]
	[/!][math][founditems][!]
	[/!][hideif [countchars][interpret][!]
	[/!][[lowercase][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latestlevel]][founditems][grade][/founditems][/search][/lowercase]][!]
	[/!][/interpret][/countchars]=0][!]
	[/!]+[interpret][!]
	[/!][[lowercase][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latestlevel]][founditems][grade][/founditems][/search][/lowercase]][!]
	[/!][/interpret][!]
	[/!][/hideif][!]
	[/!][/founditems][/math][!]
	[/!][/format]
	</td></tr>
	</table>
	[/search]
</td><td valign=top>
Payment Schemes<p>
Terms<p>
Free Tuition<p>

Priveledge discount<br>
Scholarship discount<br>
FAPE Grant<br>
Arbitrary / discrestionary discount<br>
Installment Fee, premium<br>




</td></tr>
</table>


[/showif]

[showif "[school_action]"="req_ltr"]
[include [fldr]/inc/school/sch_letter.txt]
[/showif]

[showif "[school_action]"="diploma"]
[include [fldr]/inc/school/diploma.txt]
[/showif]



[showif "[school_action]"="getprofile"]
[include [fldr]/inc/school/get_profile.txt]
[/showif]

[showif "[school_action]"="form137"]
	<table width=100% border=0 cellpadding=0 cellspacing=0>
	<tr><td colspan=3 class="noprint">&nbsp;</td><td class="bottom noprint">&nbsp;</td><td class="noprint">&nbsp</td></tr>
	<tr><td valign=top class="noprint" align=center style="width:200px;">
	
	
	[include [fldr]/inc/school/history.txt]
	</td><td valign=top class="noprint" align=center style="width:300px;">
	

	<div class="left top right bottom" style="padding:7px;">
	[include [fldr]/inc/school/form137_opt.txt]





	</div>
	</td><td[showif "[school_action]"="form137"] class="noprint right"[/showif]>&nbsp;

<style>
.smallfont	{font-size: 9px;}
.school {border-left: 1px solid #000; border-bottom: 1px solid #000;}
.header {border-left: 1px solid #000; border-bottom: 1px solid #000; text-align: center; width: 20px;}
.grade {border-left: 1px solid #000; border-bottom: 1px solid #000; text-align: center;}
.wrap {border-left: 1px solid #000; border-bottom: 1px solid #000; padding: 5px;}
</style>

	</td><td valign=top align=center style="background:#fff;color:#000;padding:none;">


[!]====
[if "[wall]"="logo.png"][then]
background-image: url('[fldr]/client/[theclient]/files/secubg/logo.png');background-repeat:no-repeat;background-position:right bottom;background-size:500px 783px;
[/then][else]
[hideif "[wall]"="[raw][wall][/raw]"]background-image: url([fldr]/client/[theclient]/files/secubg/[wall]);[/hideif]
[/else][/if]
[hideif "[wall]"="[raw][wall][/raw]"]background-image: url([fldr]/client/[theclient]/files/secubg/[wall]);[/hideif]
background-image: url('[fldr]/client/[theclient]/files/secubg/logo_gray.png');background-repeat:no-repeat;background-position:right bottom;background-size:500px 783px;
[from] / [temp] boxes / next grade=[promotion] / wall=[wall]
<br><img src=[fldr]/client/[theclient]/files/photo_stud/[myphoto]/[idno].jpg width=75 height=75><br>
[myphoto]
	[showif [temp]=4][include [fldr]/inc/form137/box4.txt][/Showif]
	[showif [temp]=6]
	<div style="padding: 6px;"></div>
	[include inc/box6.txt][/Showif]
	[showif [temp]=9][include inc/box9.txt][/Showif]
<hr>
<div style="padding:10px;" class="noprint">Paper Size: Long Bond  / 8.5 x 11</div>
====[/!]


<div style="[hideif "[wall]"="[raw][wall][/raw]"]background-image: url([fldr]/client/[theclient]/files/secubg/[wall]);[/hideif]position:relative;padding:12px;">
<div[showif "[seal]"="yes"] style="background-image:url([fldr]/client/[theclient]/files/logo_seal.png);background-repeat:no-repeat;background-position:right bottom;background-size:500px 783px;z-index:-1;"[/showif]>
	<div style="width:100%;height:100%;">
	[!]=====start form137======[/!]
	<div style="padding:4px;"></div>
	<div style="padding:2px;"></div>
	[include [fldr]/inc/form137/01_header.txt]
	<div style="padding:2px;"></div>
	[include [fldr]/inc/form137/02_profile.txt]
	<div style="padding:2px;"></div>
[!]=========delete?[search db=[fldr]/client/[theclient]/school_levels.db&geseqdata=0]
[text]lastlevel=[max field=seq][/text][/search]===[/!]

[table name=layout&fields=level,grade,syear,class]
[search db=[fldr]/client/[theclient]/school_levels.db&rnseqdata=[from] [!]
[/!][search db=[fldr]/client/[theclient]/school_levels.db&geseqdata=0][max field=seq][/search]&seqtype=num&seqsort=1][founditems][!]
[/!][search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqleveldatarq=[seq]&syearsort=1][showif [numfound]=0]
[seq]	[grade]	none	none[/showif][showif [numfound]!0][founditems]
[level]	[grade]	[syear]	[class][/founditems][/showif][/search][/founditems][/search]
[/table]

[table name=relayout&fields=level,grade,syear,class]
[search table=layout&geleveldata=0&levelsort=1&max=[temp]][founditems]
[level]	[grade]	[syear]	[class][/founditems][/search]
[/table]

[text]widths=[if [temp]=4][then]356[/then][else]236[/else][/if][/text]
	[showif [temp]=4][include [fldr]/inc/form137/box4.txt][/showif]
	[showif [temp]=6][include [fldr]/inc/form137/box6.txt][/showif]
	[showif [temp]=9][include [fldr]/inc/form137/box9.txt][/showif]
	[showif [temp]=6]
	<div style="padding: 2px;"></div>
	<table width=728 border=0 cellpadding=0 cellspacing=0 style="border: 1px solid #000;"><tr>
	<td style="padding: 12px; text-align: center; font-weight: bold; font-size: 12px;">
	-------------- Nothing Follows -------------- </td></tr></table>
	<div style="padding: 2px;"></div>
	[/showif]

	[if [temp]=9][then]
	[include [fldr]/inc/form137/box9_seal.txt]
	[/then][else]
	[include [fldr]/inc/form137/box_seal.txt]
	[/else][/if]
	[!]==========
		[include [fldr]/inc/form137/03_content.txt]
	============[/!]

	[!]=====end form137======[/!]
	</div>
</div>
</div>




	
</td><td class="noprint left">&nbsp;</td></tr>
<tr><td colspan=3 class="noprint">&nbsp;</td><td class="top noprint">&nbsp;</td><td class="noprint">&nbsp</td></tr>
</table>
[/showif]








[showif "[unenroll]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:800px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Unenroll [class]
			[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
		
			[founditems]
				[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]]
				[founditems][k12][/founditems]
				[/search]
			[syear]-[math][syear]+1[/math]
			[/founditems]
			[/search]
				
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
        <div style="overflow:auto;height:300px;">
	
		<h1><i class="fa" style="font-size:32px;color:red;">&#xf071;</i> &nbsp; Are you sure to unenroll?</h1>
		
		<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&unenroll=yes&deleteclass=yes&class=[class]">
		<button style="cursor:pointer;">Yes</button></a>
		
		<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]"><button style="cursor:pointer;">No / Cancel</button></a>
		</div>
		

        </td></tr>
        </table>
        <br><br>
     [showif "[deleteclass]"="yes"]
     
     
     
      [delete db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
      [redirect url=[url][thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action][/url]]
     <a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]">Unenrolling...</a>
     [/showif]
	</div>
	</center>
	</div>
[/showif]


[showif "[uploadstudpic]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:800px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		<i class="fa">&#xf093;</i> Upload Photo (ID# [idno])</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
        <div style="overflow:auto;height:300px;">



[!]===========upload script starts======[/!]
<table border=1><tr><td valign=top>

<iframe src="uploadpic.dna?[security]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes&prepare=yes&t=[t]" name="upload_frame" width=300 height=240 class="left top right bottom" style="overflow:none;"></iframe>
</td><td valign=top>
	[search table=photos&nefolderyeardata=[blank]&defolderyearsort=1]
	<table border=1>
	<tr><th>#</th><th>Year</th><th>Folder</th><th>Enrollment</th><th>Action</th></tr>
	[founditems]
	<tr><td>[index]</td><td>[folderyear]</td><td align=center>
	
	
	
	[if [countchars][photoid][/countchars]=0][then]
	<a href="[thispage]?[security]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes&move2year=yes&tuig=[folderyear][!]
	[/!]&filename=[idno].jpg"><button>save</button></a>[/then][else]
	
	<img src=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/[idno].jpg width=32 style="border-radius:50%;">
	[/else][/if]
	
	</td><td>
	[search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqsyeardatarq=[folderyear]]
	[founditems]
	[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]][founditems]
	[k12]
	[/founditems][/search]
	
	[/founditems][/search]
	</td><td>

	[hideif [countchars][photoid][/countchars]=0]
	<a href="[thispage]?[security]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[!]
	[/!]&photoid=[photoid]&folderyear=[folderyear]&target_delete_pic=yes" class="printable">Delete</a>
	<br><a href="[thispage]?[security]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[!]
	[/!]&photoid=[photoid]&folderyear=[folderyear]&target_rename_pic=yes" class="printable">Copy</a>
	
	
	[/hideif]
	
	</td></tr>
	[/founditems]
	</table>
	[/search]
</td><td style="padding:7px;">

[showif "[target_rename_pic]"="yes"]<center>
<img src=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/[idno].jpg width=100 style="border-radius:50%;"><br>
[folderyear]<br>
copy this pic<br>
from [idno].jpg to 
<form method="post" action="[thispage]?[security]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[!]
	[/!]&photoid=[photoid]&folderyear=[folderyear]&save_newpicname=yes">
		
<input type="text" name="newpicname" value="">.jpg
<button>save</button>
</form></center>
[/showif]

[showif "[save_newpicname]"="yes"]



[table name=folder_photoid&fields=photoid]
[listfiles path=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/][!]
[/!][filename]
[/listfiles]
[/table]




[if [search table=folder_photoid&eqphotoiddata=[newpicname].jpg][numfound][/search]=0]
[then]
[!]pic copied to as [fldr]/client/[theclient]/files/photo_stud/[folderyear]/[newpicname].jpg[/!]
[copyfile from=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/[idno].jpg&to=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/[newpicname].jpg]
<h1>Copied</h1>
[!]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[/url]]
[/!]
[/then][else]
	
	<div style="background:red;color:#fff;">
	[newpicname].jpg already EXISTS IN Folder:[folderyear], check
	</div>
	<form method="post" action="[thispage]?[security]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[!]
	[/!]&photoid=[photoid]&folderyear=[folderyear]&save_newpicname=yes">
	<input type="text" name="newpicname" value="[newpicname]">.jpg
	<button>save</button>
	</form>
	
[/else][/if]
[/showif]







[showif "[target_delete_pic]"="yes"]
<center>
Are you sure to delete<br> this picture?<br>
<img src=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/[idno].jpg width=100 style="border-radius:50%;">
<br>
<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes&delete_thispic=yes&folderyear=[folderyear]"><button>Yes</button></a> &nbsp; 
<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes"><button>No</button></a>
</center>
[/showif]

[showif "[delete_thispic]"="yes"]
[deletefile file=[fldr]/client/[theclient]/files/photo_stud/[folderyear]/[idno].jpg]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[/url]]
[/showif]
 

[showif "[move2year]"="yes"]
[listfiles path=[fldr]/upload/&name=[idno]&exact=f] 
<img src="[fldr]/upload/[filename]" height=100>
[/listfiles]


[movefile from=[fldr]/upload/[filename]&to=[fldr]/client/[theclient]/files/photo_stud/[tuig]/[filename]]
[redirect url=[url][thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes[/url]]
<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&uploadstudpic=yes">ok</a>
[/showif]

</td></tr></table>



[!]=========upload scrirpt ends==========[/!]

		</div>
        </td></tr>
        </table>
        <br><br>

	</div>
	</center>
	</div>
[/showif]	



[showif "[school_subaction]"="edit_card"]


	[!]=============modal==============[/!]
	<div style="z-index:3;display:block;padding-top:60px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:1200px;;padding-left:10px;padding-right:10px;" class="modal_bg">

		<table width=100% cellpadding=0 cellspacing=0>
		<tr><td style="font-size:18px;" valign=center>
		Manage Class # 
		
			[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
			
			<span[hideif [countchars][class][/countchars]=10] id="error"[/hideif][hideif [numfound]=1] id="error"[/hideif]>[class]</span>
			[hideif [numfound]=1]Multiple copies detected[/hideif]
			[showif [numfound]=1]
				[founditems]
				
					[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]]
					[founditems]ID# [idno] [k12],[!][text]grade=[grade][/text][/!]
					[/founditems][/search] 
					
					[if "[syear]"="accr"][then]Accelerated[/then][else]
						SY: <span style="padding:2px 6px;border-radius:15px;" class="top right bottom left">
						[if [syear]=[theyear]][then]
						<a href="school_list.tpl?[security]&tab=grade&subtab=[latestlevel]" class="printable">[/then][else]
						<a href="school_list.tpl?[security]&listing=all&what_sy=[syear]&what_grade=[level]" class="printable">[/else][/if]
						[syear]-[math][syear]+1[/math]</a></span>
					[/else][/if]
				
				
				<span style="padding:2px 6px;border-radius:15px;" class="top right bottom left">
				<a href="school_set.tpl?[security]&display_set=school_grades&totit_spreadsheet=[syear]" class="printable"><i class="fa">&#xf1c0;</i> [!]
				[/!]T. Totit's Grades</a></span>
				
				[/founditems]
			[/showif]			
			[/search]
			&nbsp; 
			
			[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]][founditems]
			[firstname] [lastname][/founditems][/search]

	
			
			
			

		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr><tr><td colspan=2 style="padding:10px;" class="top">




        <div style="overflow:auto;height:410px;">
     
        [search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
		[hideif [numfound]=1]<h1>This class no. ([class]) has been used by more than (1) student or grade level.
		<br>For assistance, pls. contact: Jess Villamor</h1>
		<table border=1 style="border-collapse:collapse;" cellpadding=4 cellspacing=0>
		[founditems]
		<tr><td>[index]</td><td>
		<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]" class="printable">[idno]</a></td><td>
		[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]]
		[founditems]
		[firstname] [lastname] 
		[/founditems][/search]
		</td><td>[syear]</td><td>
		
		[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]]
		[founditems][k12][/founditems][/search]
		</td><td>
		[showif "[role]"="author"]delete[/showif]
		class=[class]/level=[level]/idno=[idno]/syear=[syear]
		</td></tr>
		
				
		[/founditems]
		</table>
		
		<p>
		[search table=card&eqcarddata=[class].db]
		db?=[numfound] / clf_class =[clf_class]
		
		[showif "[clf_class]"="y"]
			awards? [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqidnodatarq=[idno]][numfound][/search]
			
			[if [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqidnodatarq=[idno]][numfound][/search]!0][then]
			<button class="disallow">cant destroy card (remove awards first)</button>
			<div style="width: 400px;padding:10px;" class="top right bottom left">[include [fldr]/inc/school/awarding.txt]</div>
			[/then][else]
			<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&delete_card=yes">
			<button style="background:#CD0511;color:#fff;cursor:pointer;">delete card [class]</button></a>
			[/else][/if]
			[/showif]
		[/search]

		
		[/hideif]
		[/search]

[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
[!]===start of hideif_multiple class nos====[/!][showif [numfound]=1]

        
        [text]this_syear=[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][!]
		[/!][founditems][syear][/founditems][/search][/text]

<table width=100% cellpadding=2 cellspacing=0 border=0>
<tr><td valign=top class="nav_laptop">

[!]===Source File start====[/!]
<div class="nav_laptop">
	[search table=grades&eqgradedata=[this_syear].db]
	[if [numfound]=0][then]
	No Source File for SY [this_syear][/then][else]
	[numfound] Source File[/else][/if]
	[/search]




[if [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0][then]
<div style="font-size:72px;text-align:center;padding-top:30%;width:100%;" class="fa">&#xf00d;</div>
[!]===no db from totit====[/!]
[/then][else]

	[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]]
	[if [numfound]=0][then]
	<div style="font-size:72px;text-align:center;padding-top:30%;width:100%;" class="fa">&#xf00d;</div>
	no entry
	[!]==no record file====[/!]
	[/then][else]

		[!]==check card generated begins==[/!]
		[if [search table=card&eqcarddata=[class].db][numfound][/search]=0][then]
		<div style="font-size:72px;text-align:center;padding-top:30%;width:100%;" class="fa">&#xf00c;</div>
		[!]===card.DB not yet generated====[/!]
		[/then][else]
			[search db=[fldr]/client/[theclient]/files/card/[class].db&neseriesdata=[blank]&seriessort=1]
			<table border=1 style="border-collapse:collapse;" cellpadding=3 cellspacing=0 width=100%>
			<tr><th>&nbsp;</th><th>Subject Code</th><th>Q1</th><th>Q2</th><th>Q3</th><th>Q4</th><th>FG</th></tr>
			[founditems]
			<tr><td><small style="color:gray;">[series]</small></td>
					<td>
					[if [countchars][subject][/countchars]>22][then][!]
					[/!][getchars start=1&end=18][subject][/getchars]...[/then][else][subject][/else][/if]
	
					[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqgradedatarq=[lowercase][grade][/lowercase][!]
					[/!]&eqidnodatarq=[idno]][founditems]
					[hideif "[interpret][[series]_fg][/interpret]"="[[series]_fg]"]
					[interpret][[series]_fg][/interpret]
					[/hideif]
					[/founditems][/search]
					</td>
				[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]]
				[founditems]
					<td align=center>[hideif "[interpret][[series]_q1][/interpret]"="[[series]_q1]"]
					[interpret][[series]_q1][/interpret]
					[/hideif]</td>
					<td align=center>[hideif "[interpret][[series]_q2][/interpret]"="[[series]_q2]"]
					[interpret][[series]_q2][/interpret]
					[/hideif]</td>
					<td align=center>[hideif "[interpret][[series]_q3][/interpret]"="[[series]_q3]"]
					[interpret][[series]_q3][/interpret]
					[/hideif]</td>
					<td align=center>[hideif "[interpret][[series]_q4][/interpret]"="[[series]_q4]"]
					[interpret][[series]_q4][/interpret]
					[/hideif]</td>
					<td align=center>[hideif "[interpret][[series]_fg][/interpret]"="[[series]_fg]"]
					[interpret][[series]_fg][/interpret]
					[/hideif]</td>
				[/founditems]
				[/search]
			</tr>
			[/founditems]
			</table>
			[/search]
		[/else][/if]
		[!]==check card generated ends===[/!]

	[/else][/if]
	[/search]


[/else][/if]


[!]
<div style="font-size:64px;text-align:center;color:#ccc;margin-top:100px;" class="fa">&#xf00d;</div>

<div style="font-size:72px;text-align:center;padding-top:30%;width:100%;" class="fa">&#xf00c;</div>
[/!]
	






</div>

[!]===Source File ends====[/!]
</td><td>

<div class="nav_laptop">
[hideif [search table=card&eqcarddata=[class].db][numfound][/search]=0]

	[if [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0][then]no source[/then][else]
		[showif "[clf_class]"="y"]
		[!]blue from 0078d4 to 006cbe[/!]
		<div class="left top right bottom" onmouseout="this.style.backgroundColor='';" onmouseover="this.style.backgroundColor='[if "[t]"="d"][then]#222[/then][else]#ddd[/else][/if]';" style="border-radius:10px;cursor:hand;">
		<a href="[thispage]?[security]&this_syear=[this_syear]&level=[level]&class=[class]&idno=[idno][!]
			[/!]&school_action=[school_action]&school_subaction=[school_subaction]&transfer_grades=yes" style="text-decoration:none;" class="printable">[!]
			[/!]<table border=0 >[!]
			[/!]<tr><td style="font-size:24px;" valign=center>Copy</td><td><i class="fa" style="font-size:24px;">&#xf152;</i></td></tr>
			<tr><td colspan=2>Warning: <br>Undoable action</td></tr>
			</table></a>
		</div>	
		[/showif]
	[/else][/if]
[/hideif]
</div>



</td><td valign=top class="left top right bottom" width=400>

Current File [showif "[clf_class]"="y"](editable <i class="fa">&#xf040;</i>)[/showif]


[showif "[transfer_grades]"="yes"]

[search db=[fldr]/client/[theclient]/files/card/[class].db&neseriesdata=[blank]&seriessort=1]

[replacefounditems][!]
[/!]q1=[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]][founditems][!]
[/!][hideif "[interpret][[series]_q1][/interpret]"="[[series]_q1]"][interpret][[series]_q1][/interpret][/hideif][!]
[/!][/founditems][/search][/replacefounditems]

[replacefounditems][!]
[/!]q2=[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]][founditems][!]
[/!][hideif "[interpret][[series]_q2][/interpret]"="[[series]_q2]"][interpret][[series]_q2][/interpret][/hideif][!]
[/!][/founditems][/search][/replacefounditems]

[replacefounditems][!]
[/!]q3=[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]][founditems][!]
[/!][hideif "[interpret][[series]_q3][/interpret]"="[[series]_q3]"][interpret][[series]_q3][/interpret][/hideif][!]
[/!][/founditems][/search][/replacefounditems]


[replacefounditems][!]
[/!]q4=[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]][founditems][!]
[/!][hideif "[interpret][[series]_q4][/interpret]"="[[series]_q4]"][interpret][[series]_q4][/interpret][/hideif][!]
[/!][/founditems][/search][/replacefounditems]


[replacefounditems][!]
[/!]fg=[search db=[fldr]/client/[theclient]/grades/[this_syear].db&eqidnodata=[idno]][founditems][!]
[/!][hideif "[interpret][[series]_fg][/interpret]"="[[series]_fg]"][interpret][[series]_fg][/interpret][/hideif][!]
[/!][/founditems][/search][/replacefounditems]

[/search]


[redirect url=[url][thispage]?[security]&this_syear=[this_syear]&level=[level]&class=[class]&idno=[idno][!]
[/!]&school_action=[school_action]&school_subaction=[school_subaction][/url]]

<a href="[thispage]?[security]&this_syear=[this_syear]&level=[level]&class=[class]&idno=[idno][!]
[/!]&school_action=[school_action]&school_subaction=[school_subaction]">loading...</a>
			
[/showif]




[!]=====current file start====[/!]

[search table=card&eqcarddata=[class].db]
[if [numfound]=0][then]
	<div style="text-align:center;padding-top:100px;">
	[if "[clf_class]"="y"][then]
	<i class="fa" style="font-size:72px;">&#xf016;</i><p>
	<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
	[/!]&generate_card=yes&level=[level]" class="printable"><button style="cursor:pointer;">Generate Card</button></a>
	
	[/then][else]
	<button class="disallow"">Generate Card</button>
	[/else][/if]

	</div>
[/then][else]
	[showif "[clf_class]"="y"]
	[if [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqidnodatarq=[idno]][numfound][/search]!0][then]
	<button class="disallow">cant destroy card (remove awards first)</button>[/then][else]
	<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&delete_card=yes">
	<button style="background:#CD0511;color:#fff;cursor:pointer;">delete card [class]</button></a>
	[/else][/if]
	[/showif]

[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][founditems][syear][/founditems][/search]



[search db=[fldr]/client/[theclient]/files/card/[class].db&geseriesdata=0&seriessort=1&seriestype=number]



[if "[clf_class]"="y"][then]

	[!]==============no card if accelarated begins=============[/!]
	[if "[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][founditems][syear][/founditems][/search]"="accr"][then]
	<table cellpadding=7 cellspacing=0 border=0 style="width:100%;"><tr>
	<td style="text-align:center;padding-top:100px;"><i style="font-size:72px;" class="fa">&#xf135;</i><p style="font-size:18px;">Accelerated</p>
	</td></tr></table>
	[/then][else]
		<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;">
		<tr><th>Subject</th><th>Q1</th><th>Q2</th><th>Q3</th><th>Q4</th><th>Final</th><th>Credit</th><th>&nbsp;</th></tr>
		<form method="post" action="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
		[/!]&level=[level]&saveallgrade=yes">
		[founditems]
		<tr><input type="hidden" name="series[index]" value="[series]">
			<td style="padding:0px;"><input name="subject[index]" value="[subject]" style="border:none;padding-left:5px;"></td>
			<td style="padding:0px;">
				<input size=2 name="q1[index]" value="[q1]" style="border:none;text-align: center;[!]
				[/!][if ([q1]<80) & ([q1]>1)][then]color:red;[/then][else][/else][/if]"></td>
			<td style="padding:0px;"><input size=2 name="q2[index]" value="[q2]" style="border:none;text-align: center;[!]
				[/!][if ([q2]<80) & ([q2]>1)][then]color:red;[/then][else][/else][/if]"></td>
			<td style="padding:0px;">
			[showif "[grade]"="pg"]n/a[/showif]
			[showif "[grade]"!"pg"]<input size=2 name="q3[index]" value="[q3]" style="border:none;text-align: center;[!]
				[/!][if ([q3]<80) & ([q3]>1)][then]color:red;[/then][else][/else][/if]">[/showif]
			</td><td style="padding:0px;">
			[showif "[grade]"="pg"]n/a[/showif]
			[showif "[grade]"!"pg"]<input size=2 name="q4[index]" value="[q4]" style="border:none;text-align: center;[!]
				[/!][if ([q4]<80) & ([q4]>1)][then]color:red;[/then][else][/else][/if]">[/showif]
			</td>
			<td style="padding:0px;"><input size=3 name="fg[index]" value="[fg]" style="border:none;text-align: center;[!]
				[/!][if ([fg]<80) & ([fg]>1)][then]color:red;[/then][else][/else][/if]"></td>
			<td style="padding:0px;"><input size=4 name="credits[index]" value="[credits]" style="border:none;text-align: center;"></td>
			<td style="padding:0px;" align=center><small style="color:gray;">[series]</small></td>
		</tr>
		[/founditems]
		</table>
		<button style="cursor:pointer;">Save</button>
		</form>
	[/else][/if][!]==============no card if accelarated ends=============[/!]
[/then][else]
	<table cellpadding=4 cellspacing=0 border=1 style="border-collapse:collapse;">
	<tr><th>Subject</th><th>Q1</th><th>Q2</th><th>Q3</th><th>Q4</th><th>Final</th><th>Credit</th><th>&nbsp;</th></tr>

	[founditems]
	<tr><td>[subject]</td><td align=center>[q1]</td><td align=center>[q2]</td><td align=center>[q3]</td><td align=center>[q4]</td><td align=center>
	[fg]</td><td align=center>[credits]</td><td align=center>[series]</td></tr>
	[/founditems]
	</table>
[/else][/if]

[/search]

[include [fldr]/inc/school/table_awards.txt]



[showif "[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][founditems][school][/founditems][/search]"="clf"]
	[search db=[fldr]/client/[theclient]/files/card/[class].db&eqseriesdata=99]
	[hideif [countchars][founditems][fg][/founditems][/countchars]=0]
		[text]awarddetected=[showif [math][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq1datarq=40 79.999&neq1datarq=0&seriessort=1&q1type=number][numfound][/search]+[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq2datarq=40 79.999&neq2datarq=0&seriessort=1&q2type=number][numfound][/search]+[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq3datarq=40 79.999&neq3datarq=0&seriessort=1&q3type=number][numfound][/search]+[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq4datarq=40 79.999&neq4datarq=0&seriessort=1&q4type=number][numfound][/search][/math]=0][!]
			[/!][founditems][!]
					[/!][if ([fg]>96) & ([fg]<100.1)][then]4[!]gold[/!][/then][else][!]
						[/!][if ([fg]>93.09 & ([fg]<96.1))][then]3[!]silver[/!][/then][else][!]
								[/!][if ([fg]>89.99) & ([fg]<93.1)][then]5[!]bronze[/!][/then][else][/else][/if][!]
						[/!][/else][/if][!]
					[/!][/else][/if][!]
			[/!][/founditems][!]
		[/!][/showif][/text]

		[hideif [countchars][awarddetected][/countchars]=0]
			<span style="background:yellow;color:#000;padding:2px 6px;">Detect Award: 
			[search db=[fldr]/client/[theclient]/award_title.db&eqaward_codedata=[awarddetected]][founditems]
			[award_label][/founditems][/search] </span>&nbsp;
	
	
			
			[if [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqaward_codedatarq=[awarddetected]][!]
			[/!][numfound][/search]=0][then]
			<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=form137&school_subaction=edit_card&level=[level]&setaward=yes&thisawardcode=[awarddetected]">[!]
			[/!]<button style="cursor:pointer;">Save this award</button></a>
			[/then][else]Posted <i class="fa">&#xf00c;</i>[/else][/if]
		[/hideif]
	[/hideif]
	[/search]
[/showif]




<br>


[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][founditems]
<fieldset style="padding:3px 0px 0px 5px;">
    <legend>Comments / Remarks:</legend>
    [if "[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][founditems][school][/founditems][/search]"="clf"]
    [then]Grading plan used: Averaging with highest grade of 100%[/then][else]
    <script>
    function countChars(obj){
		document.getElementById("charNum").innerHTML = obj.value.length+'';
    }
    </script>
    <form method="post" action="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action][!]
		[/!]&school_subaction=[school_subaction]&level=[level]&saveremarks=yes">
	<input type="text" style="width:300px;padding:3px 4px;border:0px;" name="remarks" value="[remarks]" placeholder="Remarks / Comment box" [!]
	[/!]maxlength="20" onkeyup="countChars(this);">
	<button>Save</button><br>
	<span id="charNum">0</span>/20 character limit
	<br>
	
	<small>(eg. Default entry: <u>Grading plan used: Averaging with highest grade of 100%</u>)
	</form>
	[/else][/if]
</fieldset>
[/founditems][/search]

[showif "[saveremarks]"="yes"]

[replace db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]remarks=[remarks][/replace]
[redirect url=[url][thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level][!]
[/!][/url]]
[/showif]


[showif "[saveallgrade]"="yes"]
[table name=bulkgrade&fields=series,subject,q1,q2,q3,q4,fg,credits]
[loop start=1&end=14][interpret][series[index]][/interpret]	[url][interpret][subject[index]][/interpret][/url]	[interpret][q1[index]][/interpret]	[!]
[/!][interpret][q2[index]][/interpret]	[interpret][q3[index]][/interpret]	[interpret][q4[index]][/interpret]	[!]
[/!][interpret][fg[index]][/interpret]	[interpret][credits[index]][/interpret]
[/loop]
[/table]

[search table=bulkgrade&neseriesdata=[blank]&seriessort=1&seriestype=number]

[!]===<table border=1>
[founditems]
<tr><td>[series]</td><td>[subject]</td><td>[q1]</td><td>[q2]</td><td>[q3]</td><td>[q4]</td><td>[fg]</td><td>[credits]</td></tr>
[/founditems]
</table>===[/!]

[founditems]
[replace db=[fldr]/client/[theclient]/files/card/[class].db&eqseriesdata=[series]][!]
[/!]subject=[subject]&q1=[q1]&q2=[q2]&q3=[q3]&q4=[q4]&fg=[fg]&credits=[credits][!]
[/!][/replace]
[/founditems]

[redirect url=[url][thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level][!]
[/!][/url]]

<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
[/!]&level=[level]">loading..</a>
[/search]

pax end
[/showif]

[!]===================

		[search db=[fldr]/client/[theclient]/files/card/[class].db&geseriesdata=0&seriessort=1&seriestype=number]
		<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;">
		<tr><th>Subject</th>
		<th>Q1</th><th>Q2</th><th>Q3</th><th>Q4</th>
		<th>Final</th><th>Credit</th><th>Action</th></tr>
		[founditems]
			[if "edit_[series]"="edit_[interpret][edit_[series]][/interpret]"][then]
				<tr>
				<form method="post" action="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
				[/!]&level=[level]&savethisgrade=yes">
				<input type="hidden" name="series" value="[series]">
				<td style="padding:0px;"><input name="subject" value="[subject]" style="border:none;padding-left:5px;"></td>
				<td style="padding:0px;"><input size=2 name="q1" value="[q1]" style="text-align: center;"></td>
				<td style="padding:0px;"><input size=2 name="q2" value="[q2]" style="text-align: center;"></td>
				<td style="padding:0px;">
				[showif "[grade]"="pg"]n/a[/showif]
				[showif "[grade]"!"pg"]<input size=2 name="q3" value="[q3]" style="text-align: center;">[/showif]
				</td>
				<td style="padding:0px;">
				[showif "[grade]"="pg"]n/a[/showif]
				[showif "[grade]"!"pg"]<input size=2 name="q4" value="[q4]" style="text-align: center;">[/showif]
				</td>
				<td style="padding:0px;"><input size=2 name="fg" value="[fg]" style="text-align: center;"></td>
				<td style="padding:0px;"><input size=2 name="credits" value="[credits]"></td>
				<td style="padding:0px;" align=center><button style="padding:none;font-size:18px;" class="fa">&#xf0c7;</button>
			</td></form></tr>
			[/then][else]
				<tr><td>[subject]</td>
				<td>[q1]</td><td>[q2]</td><td>[q3]</td>
				<td>[q4]</td><td>[fg]</td><td>[credits]</td><td align=center>
				[if "[role]"="author"][then]
				<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
				[/!]&level=[level]&edit_[series]=[series]" class="printable" style="font-size:16px;text-decoration:none;cursor:pointer;"><i class="fa">&#xf023;</i></a>	
				[/then][else]<span class="disallow">Edit</span>[/else][/if]
				</td></tr>	
			[/else][/if]
		[/founditems]
		<tr><td><i class="fa">&#xf00c;</i> (auto compute)</td>
		<td>[format .1f][!]
		[/!][math]([founditems][hideif [series]=99][hideif [countchars][q1][/countchars]=0]+[q1][/hideif][/hideif][/founditems])/[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&lsseriesdatarq=99&neq1datarq=[blank]][numfound][/search][/math][!]
		[/!][/format]
		</td>
		<td>[format .1f][!]
		[/!][math]([founditems][hideif [series]=99][hideif [countchars][q2][/countchars]=0]+[q2][/hideif][/hideif][/founditems])/[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&lsseriesdatarq=99&neq2datarq=[blank]][numfound][/search][/math][!]
		[/!][/format]</td>
		<td>[format .1f][!]
		[/!][math]([founditems][hideif [series]=99][hideif [countchars][q3][/countchars]=0]+[q3][/hideif][/hideif][/founditems])/[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&lsseriesdatarq=99&neq3datarq=[blank]][numfound][/search][/math][!]
		[/!][/format]</td>
		<td>[format .1f][!]
		[/!][math]([founditems][hideif [series]=99][hideif [countchars][q4][/countchars]=0]+[q4][/hideif][/hideif][/founditems])/[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&lsseriesdatarq=99&neq4datarq=[blank]][numfound][/search][/math][!]
		[/!][/format]</td>
		<td>[format .1f][!]
		[/!][math]([founditems][hideif [series]=99][hideif [countchars][fg][/countchars]=0]+[fg][/hideif][/hideif][/founditems])/[!]
		[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&lsseriesdatarq=99&nefgdatarq=[blank]][numfound][/search][/math][!]
		[/!][/format]</td>
		<td>Cr</td>
		<td>x</td>
		</tr>
		</table>
		[/search]


	IS THIS USED?
		[showif "[savethisgrade]"="yes"]
		[replace db=[fldr]/client/[theclient]/files/card/[class].db&eqseriesdata=[series]]subject=[subject]&q1=[q1]&q2=[q2]&q3=[q3]&q4=[q4][!]
		[/!]&fg=[fg]&credits=[credits][/replace]

		[redirect url=[url][thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
		[/!]&level=[level][/url]]

		
		<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
		[/!]&level=[level]">Loading...</a>
		[/showif]

===============[/!]	

[/else][/if]
[/search]



[showif "[generate_card]"="yes"]

[writefile [fldr]/client/[theclient]/files/card/[class].db]series	subject	q1	q2	q3	q4	fg	credits
[search db=[fldr]/client/[theclient]/subjects.db&gelinedata=0&linesort=1][!]
[/!][founditems][!]
[/!][line]	[interpret][[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]][!]
[/!][founditems][grade][/founditems][/search]][/interpret]						[search db=[fldr]/client/[theclient]/credits.db&eqseqdata=[line]][!]
[/!][founditems][interpret][[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]][!]
[/!][founditems][grade][/founditems][/search]][/interpret][/founditems][/search]
[/founditems][/search][!]
[/!][/writefile]

[redirect url=[url][thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level][/url]]


<small><a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level]">Loading...</a></small>
[/showif]

[!]=====current file ends====[/!]
</td><td valign=top>


	<table cellpadding=0 cellspacing=0 border=0><tr><td valign=top>
	
	[!]=====start other info====[/!]
	Other Info
	[if "[edit_class_info]"="yes"][then]
	<a href="[thispage]?[security]&class=[class]&idno=[idno]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level][!]
	[/!]&oldlevel=[level]" class="printable"><i class="fa">&#xf13e;</i> Cancel</a>
	[/then][else]
	<a href="[thispage]?[security]&class=[class]&idno=[idno]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level][!]
	[/!]&oldlevel=[level]&edit_class_info=yes" class="printable"><i class="fa">&#xf023;</i> Edit</a>
	[/else][/if]	
	
		<table cellpadding=7 cellspacing=0 border=1 style="border-collapse:collapse;">
		[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
	[if "[edit_class_info]"="yes"][then]
	<form method="post" action="[thispage]?[security]&theyear=[theyear]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level]&saveedit_class=yes">
		[founditems]
		<tr><td>Class</td><td>[class]</td></tr>
		<tr><td>Grade</td><td style="padding:0px;">
						[search db=[fldr]/client/[theclient]/school_levels.db&neseqdata=[blank]&seqsort=1&seqtype=number]
						<select name="new_level">
						[founditems]
						<option value="[seq]"[showif [seq]=[oldlevel]] selected[/showif]>[k12]</option>
						[/founditems]
						</select>
						[/search]
		</td></tr>
		<tr><td>School Year [syear]</td><td style="padding:0px;">
						<select name="forsyear" style="font-size:12px;border:none;">
						[loop start=[math][theyear]-30[/math]&end=[theyear]&advance=1]
						<option value="[index]"[showif [index]=[syear]] selected[/showif]>[index]-[math][index]+1[/math]</option>
						[/loop]
						</select>
		</td></tr>
		<tr><td>School</td><td>
			[if "[school]"="clf"][then]
				<input type="text" name="theschool" value="[school]" size="15">[/then][else]
				<input type="text" name="theschool" value="[school]" size="15">
			[/else][/if]
		</td></tr>
		<tr><td>Payment Terms</td><td>[terms]</td></tr>
		<tr><td>Free Tuition?</td><td>[tuition]</td></tr>
		<tr><td>Learning Modality</td><td>[modal]</td></tr>
		<tr><td>Remarks</td><td>[remarks]</td></tr>
		<tr><td>Character Grade 
		[hideif [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0]
		([search db=[fldr]/client/[theclient]/grades/[syear].db&eqidnodata=[idno]][!]
		[/!][founditems][char][/founditems][/search])
		[/hideif]
		</td><td style="padding:0px;"><input type="text" name="thecharac" value="[charac]" size="2">&nbsp; %
		
	
		
		</td></tr>
		<tr><td>Homeroom Adviser</td><td>
			[if "[school]"="clf"][then]
				[search db=[fldr]/client/[theclient]/adviser.db&eqyeardata=[syear]]
				[founditems]
					[search db=[fldr]/client/[theclient]/homeroom.db&eqroom_iddata=[interpret][[level]][/interpret]]
					[founditems][advisername][/founditems]
					[/search]
				[/founditems]
				[/search]
			[/then][else]
				<input type="text" name="theadviser" value="[adviser]" size="15">
			[/else][/if]
		</td></tr>
		<tr><td>Days Present 
		[hideif [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0]
		([search db=[fldr]/client/[theclient]/grades/[syear].db&eqidnodata=[idno]][!]
		[/!][founditems][present][/founditems][/search])
		[/hideif]
		
	
		</td><td style="padding:0px;">
		[if [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0]
		[then]No File[/then][else]
			<input type="text" name="thepresent" value="[!]
			[/!][if [countchars][present][/countchars]=0][then][!]
					[/!][showif "[school]"="clf"][!]
					[/!][search db=[fldr]/client/[theclient]/grades/[syear].db&eqidnodata=[idno]][!]
					[/!][founditems][present][/founditems][/search][!]
					[/!][/showif][!]
				[/!][/then][else][present][/else][/if][!]
			[/!]" size="5">
		[/else][/if]

			 / 
		[if "[school]"="clf"][then]
			[search db=[fldr]/client/[theclient]/calendar.db&eqsyearsdata=[syear]]
			[founditems][sdays][/founditems][/search]
		[/then][else]
		
			<input type="text" name="thesdays" value="[sdays]" size="5">
		[/else][/if] days</td></tr>
		[/founditems]
		<tr><td colspan=2 style="padding:0px;"><button style="cursor:pointer;">Save</button></td></tr>
		</form>
	[/then][else]	
		[founditems]
		<tr><td>Class</td><td>[class]</td></tr>
		<tr><td>Grade</td><td>
		[showif "[school]"="clf"]<a href="school_list.tpl?[security]&listing=all&what_sy=[syear]&what_grade=[level]&custom_display=class_tab" class="printable">[/showif][!]
		[/!][search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]][!]
		[/!][founditems][k12][/founditems][/search][!]
		[/!][showif "[school]"="clf"]</a>[/showif]
		</td></tr>
		<tr><td>School Year [syear]</td><td>
		[if "[syear]"="accr"][then]Accelerated[/then][else][syear]-[math][syear]+1[/math][/else][/if]
		</td></tr>
		<tr><td>School</td><td>[school]</td></tr>
		<tr><td>Payment Terms</td><td>[terms]</td></tr>
		<tr><td>Free Tuition?</td><td>[tuition] Y/N</td></tr>
		<tr><td>Learning Modality</td><td>[modal]</td></tr>
		<tr><td>Remarks</td><td>[remarks]</td></tr>
		<tr><td>Character Grade 
		[hideif [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0]
		([search db=[fldr]/client/[theclient]/grades/[syear].db&eqidnodata=[idno]][!]
		[/!][founditems][char][/founditems][/search])
		[/hideif]
		</td><td>
		
		[if [countchars][charac][/countchars]=0][then]_____[/then][else][charac][/else][/if] %</td></tr>
		<tr><td>Homeroom Adviser</td><td>
		[if "[school]"="clf"][then]
			[search db=[fldr]/client/[theclient]/adviser.db&eqyeardata=[syear]]
			[founditems]
			[search db=[fldr]/client/[theclient]/homeroom.db&eqroom_iddata=[interpret][[level]][/interpret]]
			[founditems][advisername][/founditems][/search]
			[/founditems]
			[/search]
		[/then][else][adviser][/else][/if]
		</td></tr>
		<tr><td>Days Present 
		[hideif [search table=grades&eqgradedata=[this_syear].db][numfound][/search]=0]
		([search db=[fldr]/client/[theclient]/grades/[syear].db&eqidnodata=[idno]][!]
		[/!][founditems][present][/founditems][/search])
		[/hideif]
		</td><td>
		
		

		[if [countchars][present][/countchars]=0][then]
	
			[if [search db=[fldr]/client/[theclient]/grades/[syear].db&eqidnodata=[idno]][numfound][/search]=0][then]
			<u>&nbsp; (No Data) &nbsp;</u>[/then][else]_____[/else][/if]
		
		[/then][else][present][/else][/if] / 
			[if "[school]"="clf"][then]
				[search db=[fldr]/client/[theclient]/calendar.db&eqsyearsdata=[syear]][founditems]
				[sdays][/founditems][/search]
			[/then][else][sdays][/else][/if]
		days</td></tr>
		[/founditems]
	
	
	[/else][/if]
		[/search]
		</table>
	
	

	
	[showif "[saveedit_class]"="yes"]
	
	
	[replace db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]][!]
	[/!]&syear=[forsyear]&level=[new_level][!]
	[/!]&charac=[thecharac]&present=[!]
	[/!][hideif "[raw][thepresent][/raw]"="[thepresent]"][thepresent][/hideif][!]
	[/!]&school=[theschool][!]
	[/!][hideif "[raw][theadviser][/raw]"="[theadviser]"]&adviser=[theadviser][/hideif][!]
	[/!][hideif "[raw][thesdays][/raw]"="[thesdays]"]&sdays=[thesdays][/hideif][!]
	[/!][/replace]

	[redirect url=[url][thispage]?[security]&theyear=[theyear]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction]&level=[level][/url]]

	<a href="[thispage]?[security]&idno=[idno]&class=[class]&school_action=[school_action]&school_subaction=[school_subaction][!]
	[/!]&level=[level]">loading...</a>
	[/showif]
	
	
	[!]=====end other info====[/!]
	
	</td><td valign=top>
	
	[!]=========awards section====[/!]
	
	[!]===showif "[clf_class]"="y"===[/!]

	[include [fldr]/inc/school/awarding.txt]

	</td></tr></table>



</td></tr>
</table>


[!]=====end of hideif_multiple class nos====[/!][/showif][/search]


</div>

       </td></tr>
        </table>


	</div>

	</center>
	</div>

[/showif]







[showif "[delete_card]"="yes"]
	<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
	[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
	<center>
	 <div style="width:800px;;padding-left:20px;padding-right:20px;" class="modal_bg">
		<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
		Delete Awards & Card [class]
			[search db=[fldr]/client/[theclient]/school_enroll.db&eqclassdata=[class]]
		
			[founditems]
				[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[level]]
				[founditems][k12][/founditems]
				[/search]
			[syear]-[math][syear]+1[/math]
			[/founditems]
			[/search]
				
		</td><td align=right>
        <span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]" [!]
        [/!]style="text-decoration:none;" class="printable">&times;</a></span>
        </td></tr>
        <tr><td colspan=2 style="padding:10px;" class="top">
      
	
		<h1>Are you sure to destroy this card?</h1>
		Card # [class]
		[hideif [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqidnodatarq=[idno]][numfound][/search]=0]<h1>With Award/s</h1>[/hideif]
		
		<p></p>
		<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]&class=[class]&destroy_card=yes"><button>Yes</button>
		<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]"><button>No</button></a>
		
		</td></tr></table>

	</div>
	</center>
	</div>
[/showif]

[showif "[destroy_card]"="yes"]
[!]remove [fldr]/client/[theclient]/awards.db&eqclassdata=[class][/!]
[closedatabase db=[fldr]/client/[theclient]/files/card/[class].db]
[deletefile file=[fldr]/client/[theclient]/files/card/[class].db]

[redirect url=[url][thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action][/url]]
<a href="[thispage]?[security]&theyear=[theyear]&idno=[idno]&school_action=[school_action]">loading...</a>
[/showif]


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