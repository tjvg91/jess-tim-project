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
	
[!]===========modal====[/!]


<button onclick="document.getElementById('meter_rep').style.display='block'" style="cursor:pointer;">Meter Replacement</button> 

<div id="meter_rep" style="z-index:3;display:none;padding-top:100px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);">
<div style="margin:auto;position:relative;padding:0;outline:0;width:1000px;" class="modal_bg">


<div style="padding:0.01em 16px;">
<span onclick="document.getElementById('meter_rep').style.display='none'" style="float:right;font-size:32PX;cursor:pointer;">&times;</span>



<H3>JO# [jo_no] - Concode - [concode]  <button onclick="document.getElementById('meter_test').style.display='block'" style="cursor:pointer;">Meter Test</button></h3>


xxxxx

</div></div></div>



[!]===========modal====[/!]

	
	[!]============content starts=================[/!]





	<h1>Template</h1>
<a href="[thispage]?[security]&showit=yes">Show</a> | <a href="[thispage]?[security]">Hide</a> theme=[t] 	
<br>Editor = [showif "[coa]"="edit"]Edit COA [/showif]
<hr>
<pre>/* epelipsis for edit delete */</pre>

epelipsis for edit delete 
	<div style="cursor:pointer;" class="optiondown fa">&nbsp; &#xf142; &nbsp;
		<div class="optiondown-content" style="font-family:arial;background-color: #f9f9f9; border:1px solid gray; text-align:left;left: 0;min-width: 135px;">
			<a href=""><i class='fa'>&#xf040;</i> &nbsp; Edit</a>
			<a href="" style="text-decoration:none;color:#000;"><i class='fa'>&#xf1f8;</i> &nbsp; Delete</strike></a>
		</div> 
	</div>
	
<hr>
	epelipsis for edit delete 
	<div style="cursor:pointer;" class="optiondown"> Drop
		<div class="optiondown-content top right bottom left" style="text-align:left;right: 0;min-width: 135px;">
			<a href="">&nbsp; Edit</a>
			<a href="">&nbsp; Delete</a>
		</div> 
	</div>
	
	
	<div style="height:400px;" class="top right bottom left">Space</div>
	
	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]





	<h1>bottom-fix footer</h1>

<h1>Split DB</h1>
from JOBS.DB to REPLACE.DB & TESTED.DB<p>

[text]theclient=50009[/text]
[writefile [fldr]/client/[theclient]/db/replace.db]sku	ref_id	concode	ins_date	jo_no	jo_date	team	job	acknow	init_rdg	brand	size	sn	mtr_cond	last_rdg	remarks
[search db=[fldr]/client/[theclient]/db/jobs.db&neskudata&[blank]&skusort=1&skutype=number][founditems][!]
[/!][sku]	[ref_id]	[concode]	[ins_date]	[jo_no]	[jo_date]	[team]	[job]	[acknow]	[init_rdg]	[brand]	[size]	[sn]	[mtr_cond]	[last_rdg]	[remarks]
[/founditems][/search][/writefile]


[writefile [fldr]/client/[theclient]/db/tested.db]sku	ref_id	test_rdg	qmax	qn	qt	qmin	tester	test_stat	test_date	test_calib	m_tester	qmax_init	qmax_last	qn_init	qn_last	qt_init	qt_last	qmin_init	qmin_last	qmax_vol	qn_vol	qt_vol	qmin_vol
[search db=[fldr]/client/[theclient]/db/jobs.db&neskudata&[blank]&skusort=1&skutype=number][founditems][!]
[/!][sku]	[ref_id]	[test_rdg]	[qmax]	[qn]	[qt]	[qmin]	[tester]	[test_stat]	[test_date]	[test_calib]	[m_tester]	[qmax_init]	[qmax_last]	[qn_init]	[qn_last]	[qt_init]	[qt_last]	[qmin_init]	[qmin_last]	[qmax_vol]	[qn_vol]	[qt_vol]	[qmin_vol]
[/founditems][/search][/writefile]


[showif "[showit]"="yes"]
<ol type=1>
<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
</ol>
[/showif]



<a href="[thispage]?[security]&modal=yes">moda</a>
[showif "[modal]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Edit Sunday Hymns</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				<h1>occupies 80% of width responsive / max width of 600px</h1>
				
				<div style="width:500px;background:blue;">overflow 500px</div>
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]
end




</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>