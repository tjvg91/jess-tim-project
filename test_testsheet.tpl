<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>

<html>
<head>


<title>MSSD - Testing Sheet



[showif "[show_letter]"="yes"]
[search db=[fldr]/client/[theclient]/db/profile.db&eqref_iddata=[ref_id]]
[founditems] Letter - [concode][/founditems][/search]
[/showif]

</title>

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
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div>
</div>




[!]===REMOVE? FOR ontainer footer bottm-fix div==== </div>====[/!]
</div>


<div claSS="noprint">
<div style="padding:6px;"></div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

[include [fldr]/inc/mssd/search.txt]

<hr>
</div>
</center>
</div>



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


	<div class="scrollbarXXXX">
	
	[!]============content starts=======inner_width=736==========[/!]
<div class=noprint">
	<a href="[thispage]?[security]" class="printable">Reload</a> 
	<a href="mssd_test.tpl?[security]" class="printable">Test Sheet</a>
	[!]===<br>
	[search db=[fldr]/client/[theclient]/testing/2023052601.db&nelinedata=blank&linesort=1&linetype=number]
	[founditems]
	[line]. [sn]<br>
	[/founditems]
	[/search]
	====[/!]
</div>


[table name=flows&fields=seq,flow,label]
1	qmax	max
2	qt	int
3	qmin	min
[/table]	
<style>
.sub {width:90px;text-align:right;padding:4px 10px 4px 0px;border:none;font-size:16px;}
.linebutton {font-size:16px;}
</style>


[!]=================mobile version begins===========[/!]
	<div class="scrollbar">
	<center>
	<table border=1 width=100% cellpadding=2 cellpspacing=0 style="border-collapse:collapse;">
	<tr><td width=25 align=center>Line</td><td align=enter>READING	</td></tr>
	<tr><td align=center valign=top>
	
		[search db=[fldr]/client/[theclient]/testing/2023052601.db&nelinedata=blank&linesort=1&linetype=number]
		<table cellpadding=5 cellspacing=0 border=0>
		[founditems]
		<tr><td><button onclick="openmeter('meter_[line]')" class="linebutton">[format .2d][line][/format]</button></td></tr>
		[/founditems]
		</table>
		[/search]
	</td><td valign=top>
	
	[search db=[fldr]/client/[theclient]/testing/2023052601.db&nelinedata=blank&linesort=1&linetype=number]
	[founditems]

	<div id="meter_[index]" class="meter" style="width:100%;[hideif [index]=1]display:none;[/hideif]">

		<table border=1 width=100%  cellpadding=4 cellspacing=0 style="border-collapse:collapse;">
		<tr><td colspan=3>
		[line]	[brand]-[sn] Concode [concode]
		</td></tr>
		[search table=flows&neseqdata=[blank]&seqsort=1&seqtype=number]
		[founditems]
		<tr><td rowspan=3 align=center>[uppercase][flow][/uppercase]</td><td style="padding:4px;">Final Reading</td><td align=right style="padding-right:20px;">
		<input type="text" value="[interpret][[flow]2][/interpret]" placeholder="Final Reading" name='[flow]2_[line]' class=sub></td></tr>

		<tr><td style="padding:4px;">Initial Reading</td><td align=right style="padding-right:20px;">
		<input type="text" value="[interpret][[flow]1][/interpret]" placeholder="Initial Reading" name='[flow]1_[line]' class=sub></td></tr>
		<tr><td style="padding:4px;">Difference</td><td align=right style="padding-right:20px;">
		

		<div style="height:18px; padding:4px 10px 4px 0px;font-size:16px;width:80px; overflow: clip;word-wrap: break-word;">
		[format .4f][math][interpret][[flow]2][/interpret]-[interpret][[flow]1][/interpret][/math][/format]
		</div>


		</td></tr>
		[/founditems]
		[/search]
		<tr><td>&nbsp;</td><td colspan=2 align=right>
		<input type="text" value="[remarks]" placeholder="Remarks" style="padding:4px;width:95%;border:none;">
		</td></tr>
		<tr><td colspan=3 align=center>

			[if [index]=12][then]
			<button onclick="openmeter('meter_1')" style="cursor:pointer;width:100%;padding:10px;">Next Meter</button>
			[/then][else]
			<button onclick="openmeter('meter_[math][line]+1[/math]')" style="cursor:pointer;width:100%;padding:12px;">[!]
			[/!]Next Meter</button>
[!]====Line No. [format .2d][math][line]+1[/math][/format] <i class='fa'>&#xf04b;</i>===[/!]
			[/else][/if]
		</td></tr>
		<tr><td colspan=3><div style="padding:7px;"></div></td></tr>
		<tr><td colspan=3 align=center>
		<button style="width:100%;padding:8px;">Batch Save</button>	
		</td></tr>
		</table>
		
		
	</div>

	
	[/founditems]
	[/search]


	</td></tr>

	</table>
	</center></div>
[!]=================mobile version ends===========[/!]


<script>
function openmeter(meterName) {
  var i;
  var x = document.getElementsByClassName("meter");
  for (i = 0; i < x.length; i++) {
    x[i].style.display = "none";  
  }
  document.getElementById(meterName).style.display = "block";  
}
</script>

<script>
$(".sub").focusout(function() {
[loop start=1&end=12]
    $("#answer_qmax[index]").html('');
    var qmax2_[index] = $("#qmax2_[index]").val();
    var qmax1_[index] = $("#qmax1_[index]").val();
    var answer_qmax[index] = qmax2_[index] - qmax1_[index];
    $("#answer_qmax[index]").html(answer_qmax[index]);
[/loop]
[loop start=1&end=12]
    $("#answer_qt[index]").html('');
    var qt2_[index] = $("#qt2_[index]").val();
    var qt1_[index] = $("#qt1_[index]").val();
    var answer_qt[index] = qt2_[index] - qt1_[index];
    $("#answer_qt[index]").html(answer_qt[index]);
[/loop]
[loop start=1&end=12]
    $("#answer_qmin[index]").html('');
    var qmin2_[index] = $("#qmin2_[index]").val();
    var qmin1_[index] = $("#qmin1_[index]").val();
    var answer_qmin[index] = qmin2_[index] - qmin1_[index];
    $("#answer_qmin[index]").html(answer_qmin[index]);
[/loop]
});
</script>

	[!]============content ends===================[/!]
	







</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>



<span class="noprint"><button onclick="topFunction()" id="myBtn" title="Go to top">Top</button></span>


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