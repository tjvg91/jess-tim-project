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

<style>
@media (max-width: 758px) {
.pos_display {display: none;}
}
</style>

</head>
<body[showif "[print_invoice]"="yes"] onload="window.print()"[/showif]>



[showif "[print_invoice]"="yes"] onload="window.print()"[/showif]

<div id="container">[!]====container footer bottm-fix div===[/!]
[include [fldr]/inc/005_timeout.txt]

<div class="noprint">
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
	<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
	<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>

	<div style="padding-bottom:43px;"></div>
	<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>
</div>


<div id="fullscreen_area" style="overflow:auto;">

<div class="noprint">
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
<table border=0 cellpadding=0 cellspacing=0 width=100%>
[founditems]
<tr><td width=40% style="height: 70px;"><span style="white-space: nowrap; font-size:26px;">[title]</span>



</td><td width=40%>
<div class="pos_display">
	<div style="overflow:hidden;border-radius:5px; width: 260px; padding: 2px 10px; text-align:center;" class="top right bottom left">
	<center>
	<table border=0 cellpadding=0 cellspacing=0>
	<tr><td>
	<span id="thisclock" style="font-size:20px;"></span>
	<script>
	function displayTime() {
	const now = new Date();
	const options = { hour12: true, hour: 'numeric', minute: 'numeric', second: 'numeric' };
	const formattedTime = now.toLocaleString('en-US', options);
	document.getElementById('thisclock').textContent = formattedTime;
	}
	// Update the clock every second
	setInterval(displayTime, 1000);
	// Initial display
	displayTime();
	</script>
	</td><td style="width:15px;" class="right">&nbsp;</td><td style="padding-left:15px;">
	[format days_to_date %a %b %d %Y][math]{[date]}[/math][/format] 
	</td></tr>
	</table>
	</center>
	</div>
</div>

</td><td align=right style="padding-right:15px;" width=10%>


<span class="fa" style="font-size:18px; cursor:pointer;" onclick="toggleFullscreen();">&#xf0b2;</span>


</td></tr>
[/founditems]
</table>
[/search]
<hr>
</div></center>
</div>



[!]==== Full width===
<div style="background-color:red;padding:14px;color:#fff;">
CNN bottom
</div>
=======[/!]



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




	
	<div style="overflow:auto;" class="noprint" id="fullscreen_area">
	[!]============content starts=================[/!]








<script>
var elem = document.getElementById("fullscreen_area");
function toggleFullscreen() {
  if (document.fullscreenElement || document.webkitFullscreenElement || document.mozFullscreenElement || document.msFullscreenElement) {
    // Close fullscreen
    if (document.exitFullscreen) {
      document.exitFullscreen();
    } else if (document.webkitExitFullscreen) { /* Safari */
      document.webkitExitFullscreen();
    } else if (document.mozCancelFullScreen) { /* Firefox */
      document.mozCancelFullScreen();
    } else if (document.msExitFullscreen) { /* IE11 */
      document.msExitFullscreen();
    }
  } else {
    // Open fullscreen
    if (elem.requestFullscreen) {
      elem.requestFullscreen();
    } else if (elem.webkitRequestFullscreen) { /* Safari */
      elem.webkitRequestFullscreen();
    } else if (elem.mozRequestFullScreen) { /* Firefox */
      elem.mozRequestFullScreen();
    } else if (elem.msRequestFullscreen) { /* IE11 */
      elem.msRequestFullscreen();
    }
  }
}
</script>



[table name=restaurant_tab&fields=seq,tab]
1	Orders
2	Sales
3	Products
4	Supplies
5	QR Labeling
6	Tech
[/table]

[showif "[raw][tab][/raw]"="[tab]"]
[text]tab=tab_1[/text]
[text]this_seq=1[/text]
[/showif]

[table name=orders&fields=customer_orders,order_no,ref_name,order_date,order_time,order_mode,qr_locate,remarks][!]
[/!][listfiles path=[fldr]/client/[theclient]/[theyear]/sales/order/]
[filename]	[search db=[fldr]/client/[theclient]/[theyear]/sales/order/[filename]&eqseqdata=1][founditems][!]
[/!][order_no]	[ref_name]	[order_date]	[order_time]	[order_mode]	[qr_locate]	[remarks][/founditems][/search]
[/listfiles][/table]

[table name=pre_orders&fields=customer_orders,order_no,ref_name,order_date,order_time,order_mode,qr_locate,remarks][!]
[/!][listfiles path=[fldr]/client/[theclient]/[theyear]/sales/pre_order/]
[filename]	[search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[filename]&eqseqdata=1][founditems][!]
[/!][order_no]	[ref_name]	[order_date]	[order_time]	[order_mode]	[qr_locate]	[remarks][/founditems][/search]
[/listfiles][/table]

[text]pending_order=[math][search table=orders&necustomer_ordersdata=[blank]][numfound][/search]+[!]
[/!][search table=pre_orders&necustomer_ordersdata=[blank]][numfound][/search][/math][/text]

		<center>
		<div style="overflow: auto; white-space: nowrap;max-width: 800px;">
		
		<table border=0 cellpadding="10" cellspacing=0 width=100%>
		<tr>
		[search table=restaurant_tab&neseqdata=0&seqsort=1&seqtype=number]
		[founditems]
		<td style="text-align:center;" class="[showif [seq]=[this_seq]]left top right bottom[/showif]">
			
			[if [seq]=[this_seq]][then][tab][/then][else][!]
			[/!]<a href="[thispage]?[security]&tab=tab_[seq]&this_seq=[seq]" class="printable">[tab]</a>[!]
			[/!][/else][/if]
			
			[showif "[tab]"="Orders"]
			[hideif [pending_order]=0]&nbsp; [!]
			[/!]<span style="padding: 2px 7px; border-radius: 5px; background-color: #1673b0; color: #fff; text-align:center;">[!]
			[/!][pending_order]</span>[/hideif][/showif]
			
		</td>
		[/founditems]
		[/search]	
		</tr>
		</table>
		</div>
		</center>
		
				
		<div style="height:10px;"></div>
		
		<!--[!]==overflow: auto; white-space: nowrap;==[/!]-->
		
		[showif "[tab]"="tab_1"]
		[text]invoice_folder=[if "[invoice]"="yes"][then]sale[/then][else]order[/else][/if][/text]
		<div style="max-width: 1200px;">
		[include [fldr]/inc/resta/order.txt]
		</div>
		[/showif]
		
		[showif "[tab]"="tab_2"]
		[text]invoice_folder=sale[/text]
		<div style="max-width: 1200px;overflow: auto; white-space: nowrap;">
		<center>[include [fldr]/inc/resta/sales.txt]</center>
		</div>
		[/showif]
		[showif "[tab]"="tab_3"]
		<div style="max-width: 1200px;">
		[include [fldr]/inc/resta/products.txt]
		</div>
		[/showif]
		
		[showif "[tab]"="tab_4"]Inventory[/showif]
		
		[showif "[tab]"="tab_5"][include [fldr]/inc/resta/qr_label.txt][/showif]
		
		[showif "[tab]"="tab_6"][include [fldr]/inc/resta/tech.txt][/showif]
		
		
		
		

	





	<div style="padding: 20px;"></div>

	
	[!]============content ends===================[/!]
	</div>
	[/else][/if]
	[/hideif]












</div></center>
</div>





<div class="printthis">

[showif "[invoice]"="yes"][include [fldr]/inc/resta/invoice.txt][/showif]

[showif "[print_report]"="yes"][include [fldr]/inc/resta/report.txt][/showif]


[showif "[show_bill]"="yes"]
[!][include [fldr]/inc/resta/invoice.txt][/!]

[showif "[inv_type]"="[raw][inv_type][/raw]"][include [fldr]/inc/resta/invoice_simple.txt][/showif]
[showif "[inv_type]"="inv_simple"][include [fldr]/inc/resta/invoice_simple.txt][/showif]
[showif "[inv_type]"="inv_orig"][include [fldr]/inc/resta/invoice_orig.txt][/showif]


[/showif]



</div>






<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>