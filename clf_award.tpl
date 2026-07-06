<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>[thislogo] - Awards[!]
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

<div>
	<div class="selector navshadow noprint" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
	<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
	</div>
	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile noprint"><div style="padding-bottom:13px;"></div></div>
</div>





[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[!]============removed
============[/!]
	[include [fldr]/inc/006_setup.txt]
	[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[!]<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>[/!]
	[/showif]
	[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
	[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
	<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
	<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
	[/then][else]
	
	<div style="overflow-x:auto;">
	


	
	[!]============content starts=================[/!]


	<div class="noprint">[include [fldr]/inc/school/search.txt]</div>
	<h1>Honor Roll</h1>
	<hr>
	
	
	[include [fldr]/inc/school/table_all_studs.txt]
	


[!]==============table version begins============[/!]
[!]==========
	[search table=all_studs&eqlatest_sydata=[theyear]&lastnamesort=1&firstnamesort=2][numfound]
	<table>
	[founditems]
	
	<tr><td>[index]</td><td>[idno]</td><td>[latest_gr]</td><td>[latest_sy]</td>
	<td>[lastname], [firstname]</td>
	<td>
	
	[search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqsyeardatarq=[latest_sy]]
	[founditems]

	[hideif [countchars][listfiles path=[fldr]/client/[theclient]/files/card/&name=[class]&exact=f][filename][/listfiles][/countchars]=0]
	[text]grade_[idno]=[search db=[fldr]/client/[theclient]/files/card/[class].db&eqseriesdata=99][founditems][fg][/founditems][/search][/text]
	[interpret][grade_[idno]][/interpret] = 
	
		[if [latest_gr]>108][then]
			[showif [math][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq1datarq=40 79.999&neq1datarq=0&seriessort=1&q1type=number][numfound][/search]+[!]
			[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq2datarq=40 79.999&neq2datarq=0&seriessort=1&q2type=number][numfound][/search]+[!]
			[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq3datarq=40 79.999&neq3datarq=0&seriessort=1&q3type=number][numfound][/search]+[!]
			[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq4datarq=40 79.999&neq4datarq=0&seriessort=1&q4type=number][numfound][/search][/math]=0]
		
					[if ([math]([interpret][grade_[idno]][/interpret])[/math]>96) & ([math]([interpret][grade_[idno]][/interpret])[/math]<100.1)]
								[then]Gold[/then][else][!]
							[/!][if ([math]([interpret][grade_[idno]][/interpret])[/math]>93.09 & ([math]([interpret][grade_[idno]][/interpret])[/math]<96.1))]
							[then]Silver[/then][else][!]
								[/!][if ([math]([interpret][grade_[idno]][/interpret])[/math]>89.99) & ([math]([interpret][grade_[idno]][/interpret])[/math]<93.1)]
								[then]Bronze[/then][else][!]
								[/!]&nbsp;[/else][/if][!]
							[/!][/else][/if][!]
					[/!][/else][/if]
			[/showif]
		[/then][else]<small>n/a</small>[/else][/if]
	
	[/hideif]
	[/founditems]
	[/search]

	
	</td>
	</tr>
	[/founditems]
	</table>
	[/search]
===========[/!]
[!]==============table version ends============[/!]







[table name=awarding&fields=seq,idno,class,latest_gr,latest_sy,fg,award]
[search table=all_studs&eqlatest_sydata=[theyear]&lastnamesort=1&firstnamesort=2][founditems]
[index]	[idno]	[search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqsyeardatarq=[latest_sy]&eqleveldatarq=[latest_gr]][!]
[/!][founditems][class][/founditems][/search]	[latest_gr]	[latest_sy]	[!]
	[/!][search db=[fldr]/client/[theclient]/school_enroll.db&eqidnodatarq=[idno]&eqsyeardatarq=[latest_sy]][!]
	[/!][founditems][!]
	[/!][hideif [countchars][listfiles path=[fldr]/client/[theclient]/files/card/&name=[class]&exact=f][filename][/listfiles][/countchars]=0][!]
	[/!][text]grade_[idno]=[search db=[fldr]/client/[theclient]/files/card/[class].db&eqseriesdata=99][founditems][fg][/founditems][/search][/text][!]
	[/!][interpret][grade_[idno]][/interpret]	[!]
	[/!][!]
	[/!][if [latest_gr]>108][then][!]
		[/!][showif [math][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq1datarq=40 79.999&neq1datarq=0&seriessort=1&q1type=number][numfound][/search]+[!]
			[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq2datarq=40 79.999&neq2datarq=0&seriessort=1&q2type=number][numfound][/search]+[!]
			[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq3datarq=40 79.999&neq3datarq=0&seriessort=1&q3type=number][numfound][/search]+[!]
			[/!][search db=[fldr]/client/[theclient]/files/card/[class].db&rnq4datarq=40 79.999&neq4datarq=0&seriessort=1&q4type=number][numfound][/search][/math]=0][!]
				[/!][if ([math]([interpret][grade_[idno]][/interpret])[/math]>96) & ([math]([interpret][grade_[idno]][/interpret])[/math]<100.1)][!]
				[/!][then]gold[/then][else][!]
					[/!][if ([math]([interpret][grade_[idno]][/interpret])[/math]>93.09 & ([math]([interpret][grade_[idno]][/interpret])[/math]<96.1))][!]
						[/!][then]silver[/then][else][!]
								[/!][if ([math]([interpret][grade_[idno]][/interpret])[/math]>89.99) & ([math]([interpret][grade_[idno]][/interpret])[/math]<93.1)][!]
								[/!][then]bronze[/then][else][!]
								[/!]&nbsp;[/else][/if][!]
							[/!][/else][/if][!]
					[/!][/else][/if][!]
		[/!][/showif][!]
	[/!][/then][else]<small>n/a</small>[/else][/if][!]
	[/!][/hideif][!]
	[/!][/founditems][!]
	[/!][/search][!]
[/!][/founditems][/search]
[/table]


[!]================
Gold
[search table=awarding&eqawarddata=gold]
[founditems][idno], [/founditems][/search]
Silver:
[search table=awarding&eqawarddata=silver]
[founditems][idno], [/founditems][/search]
<p>
===========[/!]


<style>
.grid2 { 
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(125px, 1fr));
  grid-gap: 20px;
  align-items: stretch;
  padding:10px;
  }
.idno {text-align:center;}
.idno img {height:80px;width:80px;border-radius:50%;}
.idno_cont {width:120px;padding:10px;border-radius:15px;position: relative;}
.award_label {width:100px;font-size:20px;padding:10px;}


.box {
  
  position: relative;
  border: 1px solid #BBB;
  background: #EEE;
}
.ribbon {
  position: absolute;
  right: -5px; top: -5px;
  z-index: 1;
  overflow: hidden;
  width: 75px; height: 75px;
  text-align: right;
}
.ribbon span {
  font-size: 8px;
  font-weight: bold;
  color: #FFF;
  text-transform: uppercase;
  text-align: center;
  line-height: 20px;
  transform: rotate(45deg);
  -webkit-transform: rotate(45deg);
  width: 100px;
  display: block;
  background: #79A70A;
  background: linear-gradient(#2989d8 0%, #1e5799 100%);
  box-shadow: 0 3px 10px -5px rgba(0, 0, 0, 1);
  position: absolute;
  top: 19px; right: -21px;
}
.ribbon span::before {
  content: "";
  position: absolute; left: 0px; top: 100%;
  z-index: -1;
  border-left: 3px solid #1e5799;
  border-right: 3px solid transparent;
  border-bottom: 3px solid transparent;
  border-top: 3px solid #1e5799;
}
.ribbon span::after {
  content: "";
  position: absolute; right: 0px; top: 100%;
  z-index: -1;
  border-left: 3px solid transparent;
  border-right: 3px solid #1e5799;
  border-bottom: 3px solid transparent;
  border-top: 3px solid #1e5799;
}


</style>

[table name=honor_roll&fields=seq,honor]
1	gold
2	silver
3	bronze
[/table]


<table border=0 cellpadding=0 cellspacing=0 width=100%>



[search table=honor_roll&neseqdata=[blank]&seqsort=1&seqtype=number]
[founditems]
	[search table=awarding&eqawarddata=[honor]&defgsort=1&fgtype=number]
	<tr><td class="award_label" valign=top>[capitalize][honor][/capitalize]&nbsp; [!]
	[/!]<sup><span style="padding:1px 4px;border-radius:5px;font-size:12px;" class="top right bottom left">[numfound]</span></sup>
	</td><td class="grid2">
		[founditems]
		<a href="student.tpl?[security]&idno=[idno]&school_action=form137" style="text-decoration:none;" class="printable">
		<div class="idno_cont top right bottom left">
		
		[hideif [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqidnodatarq=[idno]&eqaward_codedatarq=1][numfound][/search]=0]
		<div class="ribbon"><span style="style="font-size: 9px;"">Valedictorian</span></div>
		[/hideif]
		[hideif [search db=[fldr]/client/[theclient]/awards.db&eqclassdatarq=[class]&eqidnodatarq=[idno]&eqaward_codedatarq=2][numfound][/search]=0]
		<div class="ribbon"><span style="style="font-size: 9px;"">Salutaturian</span></div>
		[/hideif]
			<div class="idno">
			<img src=[fldr]/client/[theclient]/files/photo_stud/2022/[idno].jpg style="border-radius:50%;">
				<div style="padding-top:5px;">
				[search db=[fldr]/client/[theclient]/school_profile.db&eqidnodata=[idno]][founditems]
				[firstname] [lastname][/founditems][/search]<br>	
				[search db=[fldr]/client/[theclient]/school_levels.db&eqseqdata=[latest_gr]]
				[founditems][k12][/founditems][/search], <span style="padding:0px 4px;border-radius:15px;" class="top right bottom left">[fg] %</span>
				</div>
				[search db=[fldr]/client/[theclient]/awards.db&eqclassdata=[class]]
				[hideif [numfound]=0]<div class="fa">[founditems]&#xf005; [/founditems]</div>[/hideif][/search]
			</div>
		</div>
		[/founditems]</a>
	</td></tr>
	<tr><td colspan=2><hr></td></tr>
	[/search]


[/founditems]
[/search]






</table>
	
	<div style="padding-bottom:100px;">&nbsp;</div>

	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]










</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>