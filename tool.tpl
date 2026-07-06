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



<div>
<div style="padding:0px;"></div>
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


[table name=the_tools&fields=seq,title,the_tool,url_add]
1	Money Counter	money_counter	
2	Water Bill Calculator	water_bill	
3	Nominate	nominate	
4	Clock	clock	
5	Receipt OCR Scanner	ocr	
6	Check Writer		check_write.tpl?[security]&theyear=[theyear]
7	Calculator		calc.tpl?[security]&theyear=[theyear]
8	My Document		mydoc.tpl?[security]&theyear=[theyear]
9	Share Folder		sharefolder.tpl?[security]&theyear=[theyear]&theclient=[theclient]
10	Upload		uploaddb.tpl?[security]
11	Uploader		uploader.tpl?[security]&theyear=[theyear]
12	Whiteboard		whiteboard.tpl?[security]
13	Presentation		presentation.tpl?[security]&theyear=[theyear]
14	YouTube		youtube.tpl?[security]
15	HRIS		hris.tpl?[security]
16	Open Map		openmap.tpl?[security]
17	Web Cam		webcam.tpl?[security]&theyear=[theyear]
18	Purchase Order		po.tpl?[security]
19	Statement of Account		sa.tpl?[security]
20	Payment Voucher		pc.tpl?[security]
21	Calendar		calendar.tpl?[security]
22	Payroll		payroll.tpl?[security]
23	Point of Sale		pos.tpl?[security]
24	MSSD Follow-up		mssd_follow_up.tpl?[security]&theyear=[theyear]
[/table]

	[showif "[raw][the_tool][/raw]"="[the_tool]"]
	
	[search table=the_tools&nethe_tooldata=[blank]&seqsort=1&seqtype=number]
	[founditems]<a href="tool.tpl?[security]&the_tool=[the_tool]&theyear=[theyear]" class="printable">[!]
	[/!]<span class='remarks'><span class='remarks_t'>[title]</span></span></a>[/founditems]
	[/search]
	<hr>
	
	[search table=the_tools&eqthe_tooldata=[blank]&seqsort=1&seqtype=number]
	[founditems]
	<a href="[url_add]" class="printable">[!]
	[/!]<span class='remarks'><span class='remarks_t'>[title]</span></span></a> 
	[/founditems]
	[/search]
	
	[/showif]

	[hideif "[raw][the_tool][/raw]"="[the_tool]"]
	<h1><i class="fa">&#xf013;</i> <a href="tool.tpl?[security]" class="printable">Tools</a> / 
	[search table=the_tools&eqthe_tooldata=[the_tool]]
	[founditems][title][/founditems][/search]
	</h1>
	[/hideif]
	
	[showif "[the_tool]"="ocr"][include [fldr]/inc/tool_ocr.txt][/showif]
	
	[showif "[the_tool]"="money_counter"][include [fldr]/inc/tool_counter.txt][/showif]
	
	[showif "[the_tool]"="water_bill"][include [fldr]/inc/tool_waterbill.txt][/showif]
	
	[showif "[the_tool]"="nominate"][include [fldr]/inc/tool_nominate.txt][/showif]
	
	[showif "[the_tool]"="clock"][include [fldr]/inc/tool_clock.txt][/showif]



	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]














</div></center>
</div>




<div style="padding:25px;"></div>





<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>