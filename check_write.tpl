<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>Bank Check</title>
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



[hideif "[thispage]"="check_write.tpl"]
[include [fldr]/inc/007_banner.txt]
[/hideif]


[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]


<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">

<div class="noprint">[include [fldr]/inc/006_setup.txt]</div>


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

<div class="noprint">
<div style="padding-bottom:18px;"></div>
<h1>Check Writer</h1>



<table border=0 cellpadding=10 cellspacing=0><tr><td valign=top>

	<table cellpadding=4 cellspacing=0 border=0>
	<form method="POST" action="[thispage]?[security]">
	<tr><td>Date</td><td><input type="text" name="check_date" value="[date]" id="datepicker" required></td></tr>
	<tr><td>Cross Check?</td><td>
	<input type="radio" name="check_action" value="cross"[showif "[check_action]"="cross"] checked[/showif]> Yes	
	<input type="radio" name="check_action" value=""[hideif "[check_action]"="cross"] checked[/hideif]> No
	<input type="hidden" name="validate" value="yes">
	</td></tr>
	<tr><td colspan=2>Payee</td></tr>
	<tr><td colspan=2>
	<input type="text" size="40" name="payee" value="[hideif "[payee]"="[raw][payee][/raw]"][uppercase][payee][/uppercase][/hideif]" [!]
	[/!]list="payees" placeholder="PAYEE" required>
		<datalist id="payees">
		[search db=[fldr]/client/[theclient]/[theyear]/voucher.db&nedoc_nodata=[blank]&payeesumm=t]
		[founditems]
		<option>[payee]</option>
		[/founditems]
		[/search]
		</datalist>
	</td></tr>
	<tr><td>Amount</td><td>
	<input required type="text" name="cheque" [!]
	[/!]value="[hideif "[check_amt]"="[raw][check_amt][/raw]"][hideif [check_amt]=0][format thousands .2f][check_amt][/format][/hideif][/hideif]" [!]
	[/!]placeholder="0.00" style="text-align:right;width:150px;"></td></tr>
	<tr><td>&nbsp;</td><td><button style="cursor:pointer;">Fill</button></form>
	<a href="[thispage]?[security]"><button style="cursor:pointer;">Reset</button></a>
	</td></tr>
	</table>

<br>

	<table cellpadding=4 cellspacing=0 border=1 style="collapse:collapse;" width=250>
	<tr><td colspan=3>Tested in the following:</td></tr>
	<tr><th>Printer</th><th>Size</th><th>Bank Check</th></tr>
	<tr><td valign=top>
	Canon PIXMA iP2770
	</td><td align=center valign=top>A4
	</td><td valign=top>Metrobank AccountOne Commercial Check</td></tr>
	
	<tr><td valign=top>HP LaserJet P1102
	</td><td align=center valign=top>A4
	</td><td valign=top>Metrobank AccountOne Commercial Check</td></tr>

	<tr><td valign=top>PDF
	</td><td align=center valign=top>Letter
	</td><td valign=top>Metrobank AccountOne Commercial Check</td></tr>

	
	</table>


</td><td valign=top>






[showif "[validate]"="yes"]

<a href="[thispage]?[security]&payee=[url][payee][/url]&check_amt=[grep search= &replace=][grep search=,&replace=][cheque][/grep][/grep]">validating...</a>

[redirect url=[url][thispage]?[security]&check_action=[check_action]&payee=[url][payee][/url]&check_amt=[!]
[/!][format 0.2f][math][grep search= &replace=][grep search=,&replace=][cheque][/grep][/grep][/math][/format][!]
[/!]&check_date=[check_date]&printthis=check[/url]]


[/showif]





	[text]whole_no=[getchars start=1&end=[math][countchars][check_amt][/countchars]-3[/math]][check_amt][/getchars][/text]
	[text]dec_no=[getchars start=[math][countchars][check_amt][/countchars]-1[/math]&end=[countchars][check_amt][/countchars]][check_amt][/getchars][/text]
	[text]spell=[whole_no][/text]
	[include [fldr]/inc/voucher/english.txt]	

[hideif "[check_amt]"="[raw][check_amt][/raw]"]
[hideif "[whole_no].[dec_no]"="[check_amt]"]<span class="blink">Error Detected: Just click the <button>Fill</button> button again.</span>[/hideif]
[/hideif]


	<table border=0 cellpadding=5 cellspacing=0 border=0 class="bypass">
	<tr><td>
	<div style="position: relative;">
	
	[!]
	<img src=[fldr]/img/mbtc_comm.jpg style="width:738px;border:1px solid #000;" class="effect1">
	<img src=[fldr]/img/mcwd_new.png style="width:738px;border:1px solid #000;" class="effect1">
	[/!]
	
	<img src=[fldr]/img/check2.png style="width:738px;border:1px solid #000;" class="effect1" oncontextmenu="return false;">
	
	[showif "[check_action]"="cross"]
	<div id="acct_payee_bg"><div id="acct_payee_text" style="top: 35px; left: -7px;color:#000;">&nbsp; &nbsp;A/C PAYEE ONLY &nbsp; &nbsp; </div></div>
	[/showif]

	[hideif "[check_date]"="[raw][check_date][/raw]"]
	
	[!]===
	old
	<div style="position: absolute;top: 43px; left: 570px; font-size:12px;color:#000;">
	[uppercase][format days_to_date %B %d, %Y][math]{[check_date]}[/math][/format][/uppercase]
	
	[format days_to_date %m %d, %Y][math]{[check_date]}[/math][/format]
	</div>
	NEW
	<div style="position: absolute;top: 41px; left: 552px; font-size:12px;color:#000;">[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %m][math]{[check_date]}[/math][/format]</span>&nbsp;&nbsp;[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %d][math]{[check_date]}[/math][/format]</span>&nbsp;&nbsp;[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %Y][math]{[check_date]}[/math][/format]</span>[!]
	[/!]</div>	
	
	<div style="position: absolute;top: 42px; left: 545px; font-size:12px;color:#000;">
	<div style="position: absolute;top: 38px; left: 545px; font-size:12px;color:#000;">
	===[/!]
	
	<div style="position: absolute;top: 42px; left: 545px; font-size:12px;color:#000;">[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %m][math]{[check_date]}[/math][/format]</span>&nbsp;&nbsp;[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %d][math]{[check_date]}[/math][/format]</span>&nbsp;&nbsp;[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %Y][math]{[check_date]}[/math][/format]</span>[!]
	[/!]</div>

	
	[/hideif]



	[hideif [countchars][payee][/countchars]=0]
	[hideif "[payee]"="[raw][payee][/raw]"]
	<div style="position: absolute;top:75px;left:120px;font-size:12px;color:#000;">***[uppercase][payee][/uppercase]***</div>
	[/hideif]
	[/hideif]
	
	[hideif [check_amt]=0]
	[hideif "[check_amt]"="[raw][check_amt][/raw]"]
	<div style="position: absolute;top: 75px; left: 540px; font-size:12px;color:#000;">[format thousands 0.2f][check_amt][/format]</div>
	
	<div style="position: absolute;top: 102px; left: 75px; width:650px;font-size:12px;color:#000;">
	[if "[whole_no].[dec_no]"="[check_amt]"][then]
	***[uppercase][english][/uppercase][if [dec_no]=0][then] PESO[showif [check_amt]>1]S[/showif] ONLY.[/then][else] PESO[showif [whole_no]>1]S[/showif] & [dec_no]/100 ONLY.[/else][/if]***
	[/then][else]&nbsp;Error[/else][/if]
	</div>
	
	[/hideif]
	[/hideif]

	
	
	</div>
	<div style="padding-top:7px;">Used & tested: in Canon PIXMA iP2770 using (above) 8"x3", MBTC commercial check.</div>
	
		<table cellpadding=14 cellspacing=0 border=1 style="border-collapse:collapse;"><tr><td align=center style="font-size:14px;">
		Canon<br>PIXMA<br>iP2770 
		</td><td align=center><span style="font-size:48px;">A4</span><br>Paper Size
		</td><td align=center>
		<div class="fa" style="font-size:38px;">&#xf0f6;</div>
		
		<div style="padding-top:10px;">Portrait</div>
		
		</td></tr></table>
	
	</td><td valign=top class="fa"><a href="[thispage]?[security]" style="text-decoration:none;font-size:24px;" class="printable">&#xf021; </a></td></tr>
	</table>
	

</td></tr></table>

<p>

<a href="https://www.metrobank.com.ph/articles/new-check-format-advisory" target=_blank class="printable">New date format, starting May 2023</a>
<p>

[if "[printthis]"="check"][then]
<button onclick="window.print()" style="cursor:pointer;background:#00A1E4;border:none;padding:14px;">Prepare Check / Print at your own risk</button>
[/then][else]
<button Class="disallow" style="border:none;padding:14px;">Prepare Check / Print at your own risk</button>
[/else][/if]

&nbsp; <span class="fa">&#xf071;</span>&nbsp; Warning: Preview first before printing. Simulate or test print if needed to make sure not to damage bank check.

 
<hr>
<h3>Comments (public):</h3>
</div>





<center>
<div style="width:765px;height:250px;position: relative;" class="printthis">

	[showif "[check_action]"="cross"]
	<div id="acct_payee_bg"><div id="acct_payee_text" style="top: 35px; left: 0px;">&nbsp; &nbsp;A/C PAYEE ONLY &nbsp; &nbsp; </div></div>
	[/showif]
	[!]===

Top-margin as used in disbursements chks = 47px
Top-margin for offering acct, move down = 54px
	
	====[/!]
	<div style="position: absolute;top: 47px; left: 566px; font-size:12px;color:#000;">[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %m][math]{[check_date]}[/math][/format]</span>&nbsp;&nbsp;&nbsp;[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %d][math]{[check_date]}[/math][/format]</span>&nbsp;&nbsp;&nbsp;[!]
	[/!]<span style="letter-spacing:1em;">[format days_to_date %Y][math]{[check_date]}[/math][/format]</span>[!]
	[/!]</div>
	
	<div style="position: absolute;top: 78px; left: 120px; font-size:12px;">***[uppercase][payee][/uppercase]***</div>
	
	<div style="position: absolute;top: 78px; left: 543px; font-size:12px;">[format thousands 0.2f][check_amt][/format]</div>
	
	<div style="position: absolute;top: 110px; left: 100px; font-size:12px;">
	[if "[whole_no].[dec_no]"="[check_amt]"][then]
	***[uppercase][english][/uppercase][if [dec_no]=0][then] PESO[showif [check_amt]>1]S[/showif] ONLY.[/then][else] PESO[showif [whole_no]>1]S[/showif] & [dec_no]/100 ONLY.[/else][/if]***
	[/then][else]&nbsp;Error[/else][/if]
	</div>

	
</div>
		[!]
		<div style="border:1px solid #000; width:764px;">Width 8" (764px)</div>
		<div style="border:1px solid #000; width:763px;">Width 8" (763px)</div>
		<div style="border:1px solid #000; width:762px;">Width 8" (762px)</div>
		<div style="border:1px solid #000; width:761px;">Width 8" (761px)</div>
	
		<div style="border:1px solid #000; width:760px;">Width 8" (760px)</div>
		<div style="border:1px solid #000; width:750px;">Width 8" (750px)</div>
		<div style="border:1px solid #000; width:700px;">Width 8" (700px)</div>
		<div style="border:1px solid #000; width:680px;">Width 8" (680px)</div>
		<div style="border:1px solid #000; width:600px;">Width 8" (600px)</div>
		USe A4<br>
		|
		<br>
		<table cellpadding=0 cellspacing=0 border=1>
		<tr><td>&nbsp;</td><td>December 25, 2022</td></tr>
		<tr><td>METRO CEBU WATER DISTRICT INC.</td><td>100,000,000.00</td></tr>
		<tr><td colspan=2>***ONE HUNDRED TWENTY-THREE THOUSAND SIX HUNDRED SEVETY-EIGHT & 99/100 PESOS ONLY</td></tr>
		</table>
		[/!]
</center>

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