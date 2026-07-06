<!HAS_WEBDNA_TAGS>
<!--
[text]t=d[/text]
[text]fldr=../[if [ipaddress]=127.000.000.001 ][then]webdna[/then][else]chron[/else][/if][/text]
[text]theclient=50002[/text]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[!]==detect if safari===[/!]
[text]safari_ver=[showif [findstring source=[browsername]&find=safari]>0][!]
[/!][showif [findstring source=[browsername]&find=Version/]>0][!]
[/!][getchars start=[findstring source=[math][browsername]&find=version/]+7[/math]&end=[math][browsername]&find=version/]+7[/math]][browsername][/getchars][!]
[/!][/showif][!]
[/!][/showif][/text]
-->
<!DOCTYPE html>
<html>


[include [fldr]/inc/003_darktheme.txt]
[include [fldr]/inc/004_header.txt]



<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="dark light">

<title>Bintana Coffee House</title>

<link rel="shortcut icon" type="image/x-icon" href="[fldr]/client/[theclient]/files/favicon.ico">
<link rel="stylesheet" href="[fldr]/css/font-awesome.min.css">
<style>body, html {
  height: 100%;
}
button {cursor: pointer;}
input[type="number"]::-webkit-inner-spin-button {
   display: none;
}

/* Fallback for other browsers */
input[type="number"] {
   appearance: textfield;
   -moz-appearance: textfield;
   -webkit-appearance: textfield;
}
</style>
<body topmargin=0 leftmargin=0 rightmargin=0 bottommargin=0 bgcolor=#212121>
[text]keywordLength=128[/text]
[text]chars=abcdefghijkmprstuvwxyz0123456789~@$^*ABCDEFGHJKLMNPQRSTUVWXYZ[/text]
[text]max=[countchars][chars][/countchars][/text]
[text]key=[/text]
[loop start=1&end=[keywordLength]]
  [text]X=[math]ceil([random format=float]*[max])[/math][/text]
  [text]key=[key][getchars start=[X]&end=[X]][Chars][/getchars][/text]
[/loop]

[text]security=[key][/text]



<style>
.restau_row {
  display: flex;
  flex-direction: column;

  @media screen and (min-width: 600px) {
    flex-direction: row;
  }
}

.restau_order {
  flex: 1;
  padding: 4px;
}

.restau_order:nth-child(2) {
  order: -1; /* Move the second item to the beginning on smaller screens */

  @media screen and (min-width: 600px) {
    order: 1; /* Move the second item to the end on larger screens */
  }
}
</style>





[!]===
<div class="restau_row">
  <div class="restau_order" style="background-color:#aaa;">
    <h2>restau_order 1</h2>
    <h1>Hi Pax</h1>
    <p>Some text..</p>
  </div>
  <div class="restau_order" style="background-color:#bbb;">
    <h2>restau_order 2</h2>
    <p>Some text..</p>
  </div>
</div>
===[/!]



[table name=myyearfolder&fields=yr_folder]
[listfiles path=[fldr]/client/[theclient]/]
[showif "[isfolder]"="t"][hideif "[filename]"="inc"][hideif "[filename]"="[theyear]/sales"][filename][/hideif][/hideif][/showif]
[/listfiles][/table]

[search table=myyearfolder&neyr_folderdata=[blank]]
[text]theyear=[if [numfound]=0][then][!]
	[/!][format days_to_date %Y][math]{[date]}[/math][/format][!]
	[/!][/then][else][max field=yr_folder][/else][/if][/text]
[/search]

<center>


<div style="max-width: 600px;text-align: left; padding: 0px 12px 0px 12px;">





[!]============conntent start==========[/!]
<div style="padding: 10px;"></div>


<div style="text-align:center;font-size:28px;">Bintana Coffee House</div>
<div style="padding: 9px;"></div>

[table name=order_type&fields=seq,order_via]
1	walk-in
2	dine-in
3	foodpanda
4	grab
5	online
6	cater
7	others
[/table]








[showif "[food_order]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:400px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:18px;" valign=center>
				Transaction # [math]{[date]}[/math][math]{[time]}[/math]</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security][!]
				[/!][showif "[internal]"="yes"]&internal=[internal][/showif]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				</table>
			 </div>
			 <div style="overflow-x:auto;">				
				<table border=0 width=100% cellpadding=0 cellspacing=0>
				<tr><td colspan=2 style="padding:10px;" class="top">
	
<form method="post" action="[thispage]?[security]&create_order=yes[!]
		[/!][showif "[internal]"="yes"]&internal=[internal][/showif]">
<input type="hidden" name="order_no" value="[math]{[date]}[/math][math]{[time]}[/math]">
<input type="hidden" name="order_date" value="[date]">
<input type="hidden" name="order_time" value="[time]">
<input type="hidden" name="this_sku" value="[this_sku]">

<input type="hidden" name="qr_locate" value="[hideif "[raw][qr_locate][/raw]"="[qr_locate]"][qr_locate][/hideif]">


<table cellpadding=4 cellspacing=0 border=0>
<tr><td>Date</td><td>:</td><td>[date], [time]</td></tr>
<tr><td>Customer</td><td>:</td><td>
<input type="text" name="ref_name" value="" placeholder="Name" required  style="max-width: 400px;">
</td></tr>
[if "[raw][order_mode][/raw]"="[order_mode]"][then]
<tr><td>Order Mode</td><td>:</td><td>
	<select name="order_mode" required>
	<option></option>
	<option value="pick-up">Pick-up</option>
	[search table=order_type&neseqdata=[blank]&seqsort=1&seqtype=number]
	[founditems]
	<option value="[order_via]">[capitalize][order_via][/capitalize]</option>
	[/founditems]
	[/search]
	</select>
</td></tr>
[/then][else]
	<input type="hidden" name="order_mode" value="[order_mode]">
[/else][/if]
<tr><td valign=top>Message</td><td valign=top>:</td><td valign=top>
<textarea name="remarks" placeholder="Optional"></textarea>
</td></tr>
<tr><td colspan=3><button>Register to Order</button></td></tr>
</table>
</form>

				</td></tr></table>
				<div style=padding: 15px;"></div>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]

[showif "[create_order]"="yes"]
[writefile [fldr]/client/[theclient]/[theyear]/sales/pre_order/[order_no].db][!]
[/!]seq	order_no	order_date	order_time	ref_name	pay_mode	pay_ref	order_mode	qr_locate	custom	prod_name	sku	qty	price	cust_amt	discount	tax	tip	surcharge	remarks
1	[order_no]	[order_date]	[order_time]	[ref_name]			[order_mode]	[qr_locate]											[remarks]
[/writefile]
[redirect url=[url][thispage]?[security]&customer_order=[order_no]&internal=[internal]&this_sku=[this_sku][!]
[/!][hideif [countchars][this_sku][/countchars]=0]&add_cart=yes&add_myorder=yes[/hideif][/url]]
[/showif]












[!]========hide when thank you==============[/!][hideif "[ty]"="yes"]



<center>
<table style="border-radius: 7px; padding:12px;width:100%;" class="top right bottom left">
<tr><td>

[if "[customer_order]"="[raw][customer_order][/raw]"][then]
	
	<table cellpadding=0 cellspacing=0 border=0 width=100%><tr>	
	
	[showif "[internal]"="yes"]
	<form method="post" action="[thispage]?[security]">
	<td>
	
	<input type="text" value="" name="customer_order" placeholder="Enter Existing Order Number" style="max-width: 170px;padding: 2px 4px;">
	<button>Get Order</button>
	</td>
	</form><td>&nbsp;</td>
	[/showif]
	
	
	
	<td align=right>
	<a href="[thispage]?[security]&food_order=yes[!]
		[/!][showif "[internal]"="yes"]&internal=[internal][/showif]&this_sku=" class="printable">Book to Order</a>
	</td></tr></table>
		
	
	
[/then][else]


[table name=order_verify&fields=customer_orders][listfiles path=[fldr]/client/[theclient]/[theyear]/sales/pre_order/]
[filename]
[/listfiles][/table]




	[if [search table=order_verify&eqcustomer_ordersdata=[customer_order].db][numfound][/search]=1][then]
		<table cellpadding=0 cellspacing=0 border=0 width=100%><tr><td>
		
		
		[if "[internal]"="yes"][then]Order[/then][else]Pre-order[/else][/if] No. 
		<a href="[thispage]?[security]&customer_order=[customer_order]" class="printable">[customer_order]</a>
		
		
		[!]==
		[search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&eqseqdata=1][!]
		[/!][founditems][math]{[order_time]}[/math][/founditems][/search]
		===[/!]
		</td><td align=right>
		<a href="[thispage]?[security][showif "[internal]"="yes"]&internal=[internal][/showif]" class="printable">Cancel</a></td></tr></table>
	[/then][else]
	<h3><a href="[thispage]?[security]&food_order=yes[!]
		[/!][showif "[internal]"="yes"]&internal=[internal][/showif]" class="printable">Let's book your Order</a></h3>
	[/else][/if]


[/else][/if]

<hr>



[if "[customer_order]"="[raw][customer_order][/raw]"][then]

	Menu Poster
	[search db=[fldr]/client/[theclient]/files/products.db&neskudatarq=[blank]&cat1sort=1&cat2sort=2&product_itemsort=3]
	[numfound] product items
	<table border=1 style="border-collapse: collapse;" width=100% cellpadding=7 cellspacing=0>
	[founditems]
	<tr class="[if "[t]"="d"][then]zebra_d[/then][else]zebra[/else][/if]"><td>
	
	<a href="[thispage]?[security]&this_sku=[sku]&food_order=yes[showif '[internal]'='yes']&internal=[internal][/showif]" class="printable">[!]
	[/!][product_item]</a>
	[hideif [countchars][description][/countchars]=0]
	<br>&nbsp;<i><small>[description]</small></i>
	[/hideif]
	</td><td align=right>[format .2f][price][/format]</td></tr>
	[/founditems]
	</table>
	[/search]

[/then][else]

[if [search table=order_verify&eqcustomer_ordersdata=[customer_order].db][numfound][/search]=0][then]
Transaction # [customer_order] cannot be found
[/then][else]
[search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&eqseqdata=1][!]
		[/!]Hi, [capitalize][founditems][ref_name][/founditems][/capitalize][/search]

[/else][/if]


<div class="restau_row">
  <div class="restau_order" style="">
		[search db=[fldr]/client/[theclient]/files/products.db&neskudatarq=[blank]&cat1sort=1&cat2sort=2&product_itemsort=3]
		<table border=1 style="width: 100%; border-collapse: collapse;" cellpadding=7 cellspacing=0>
		[founditems]
		<tr><td>
		
		[if [search table=order_verify&eqcustomer_ordersdata=[customer_order].db][numfound][/search]=0][then]
		[product_item]
		[/then][else]
		<a href="[thispage]?[security]&add_cart=yes&this_sku=[sku]&add_myorder=yes&customer_order=[customer_order][!]
		[/!][showif "[internal]"="yes"]&internal=[internal][/showif]" class="printable">[!]
		[/!][product_item][hideif [countchars][description][/countchars]=0]<br>&nbsp;<i><small>[description]</small></i>[/hideif]</a>
		[/else][/if]

		
		
		</td><td>
		[hideif [search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&eqskudata=[sku]][numfound][/search]=0]
		<i class="fa">&#xf00c;</i>[/hideif]
		</td><td align=right>[format .2f][price][/format]</td></tr>
		[/founditems]
		</table>
		[/search]
  </div>

	[hideif [search table=order_verify&eqcustomer_ordersdata=[customer_order].db][numfound][/search]=0]
  <div class="restau_order" style="">	

		<table border=1 style="width: 100%; border-collapse: collapse;" cellpadding=7 cellspacing=0>
		<tr><td colspan=5>

			<table width=100% border=0 cellpadding=0 cellspacing=0><tr><td>
			[search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&eqseqdata=1]
			[founditems][capitalize][ref_name][/capitalize][/founditems][/search]
			<td><td align=right><a href="[thispage]?[security]&customer_order=[customer_order][!]
			[/!][showif "[internal]"="yes"]&internal=[internal][/showif]" class="printable">Refresh</a>
			</td></tr></table>
		
		</td></tr>
		
		[search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&neskudata=[blank]&seqsort=1&seqtype=number]
		
		<tr><td align=center>Qty</td><td align=center>Product Items</td><td align=center>Unit Price</td><td align=center>Amount</td></tr>
		[founditems]
		<tr><td align=center>[qty]</td><td align=top>
		[search db=[fldr]/client/[theclient]/files/products.db&eqskudata=[sku]][founditems]
		[product_item][/founditems][/search]
		</td><td align=right>[format .2f][price][/format]</td><td align=right>
		[format thousands .2f][math][qty]*[price][/math][/format]
		</td></tr>
		[/founditems]
		<tr><td colspan=3 align=right>
		<table width=100% border=0 cellpadding=0 cellspacing=0><tr>
		<td class="fa" style="font-size: 24px;">
		&#xf24b; &#xf1f1; &#xf1f0;
		</td><td>&nbsp; TOTAL</td></tr></table>
		</td><td align=right>
		[format thousands .2f][math][founditems]+[math][qty]*[price][/math][/founditems][/math][/format]
		</td></tr>
			
		[/search]
		
		</table>
		
		<p>
		<center>
		
		[if [search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&neskudata=[blank]][numfound][/search]=0]
		[then]<button disabled style="cursor: not-allowed;">Finalize this Order</button>[/then][else]
		<a href="[thispage]?[security]&customer_order=[customer_order][showif "[internal]"="yes"]&internal=[internal][/showif]&prepare_order=yes">[!]
		[/!]<button>Finalize this Order</button></a>
		[/else][/if]
		
		[!]Please Prepare My Order=[/!]
		
		</center>
  </div>
	[/hideif]

</div>


			
		[showif "[prepare_order]"="yes"]
		
		[movefile from=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&to=[fldr]/client/[theclient]/[theyear]/sales/order/[customer_order].db]
		
		[redirect url=[url][thispage]?[security][showif "[internal]"="yes"]&internal=[internal][/showif]&ty=yes[/url]]
		
		
		
		
		[/showif]
		


	[showif "[add_to_cart]"="yes"]
	[append db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db][!]
	[/!]seq=[search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&neseqdata=[blank]][!]
	[/!][math][max field=seq]+1[/math][/search][!]
	[/!]&order_no=[customer_order]&prod_name=[this_prod_name]&sku=[this_sku]&qty=[this_qty]&price=[this_price][!]
	[/!]&order_date=[date]&order_time=[time][!]
	[/!][/append]
	
	
	[redirect url=[url][thispage]?[security]&customer_order=[customer_order][showif "[internal]"="yes"]&internal=[internal][/showif][/url]]
	[/showif]
[/else][/if]

</td></tr></table>
</center>

[!]========hide when thank you==============[/!][/hideif]


[showif "[add_myorder]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:400px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Order # [search db=[fldr]/client/[theclient]/[theyear]/sales/pre_order/[customer_order].db&eqseqdata=1][!]
		[/!][founditems][math]{[order_time]}[/math][/founditems][/search]
				
				</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]&customer_order=[customer_order]&internal=[internal]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
			
					<table border=0 cellpadding=4 cellspacing=0 width=100%>
					<form method="post" action="[thispage]?[security]&add_to_cart=yes&customer_order=[customer_order][!]
					[/!][showif "[internal]"="yes"]&internal=[internal][/showif]">
	
					[search db=[fldr]/client/[theclient]/files/products.db&eqskudata=[this_sku]]
					[founditems]
					<tr><td colspan=3><h1>[product_item] = PHP [format thousands .2f][price][/format]</h1></td></tr>
					<tr><td>
					<input type="hidden" name="this_sku" value="[this_sku]">
					<input type="hidden" name="this_price" value="[price]">
					<input type="hidden" name="this_prod_name" value="[product_item]">
					
					Quantity</td><td>
							<table><tr><td><span id="decrement" class="fa" style="font-size: 24px; cursor: pointer;">&#xf146;</span></td><td>
							<input type="number" id="input" name="this_qty" value="1" min="1" style="width: 50px; text-align: center;"></td>
							<td><span id="increment" class="fa" style="font-size: 24px; cursor: pointer;">&#xf0fe;</span></td></tr>
							</table>
					</td><td align=right><button>Add to Cart</button></td></tr>
					[/founditems]
					[/search]
					
					</form>
					</table>
					<div style="padding: 12px;"></div>

				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]
[!]============conntent ends==========[/!]

</div></center>


<div style="height: 80px;"></div>



<script>
let counter_qty = 1;

function increment() {
  counter_qty++;
}

function decrement() {
  counter_qty--;
}

function get() {
  return counter_qty;
}

const inc = document.getElementById("increment");
const input = document.getElementById("input");
const dec = document.getElementById("decrement");

inc.addEventListener("click", () => {
  increment();
  input.value = get();
});

dec.addEventListener("click", () => {
  if (input.value > 0) {
    decrement();
  }
  input.value = get();
});
</script>


</div>
<div style="position: fixed; left: 0;
   bottom: 0;
   width: 100%;
   background-color: #000;
   padding: 6px 0px;
     color: white;
   text-align: center; box-shadow: 0px -10px 20px -5px #000;">
<center>
<div style="max-width: 1100px;">
	<table border=0 width=100% cellpadding=4 cellspacing=0><tr>
	
	<td align=center>
	<a href="[thispage]?[security]&button_select=btn1" class="printable"><div style="font-size:18px;">[!]
	[/!]<span class="fa" style="[showif '[button_select]'='btn1']border-radius: 20px; background:#007bff;[/showif]padding: 4px 20px;">&#xf015;</span></div>
	<div style="font-size:12px;">Home</div></a>
	</td>[!]--default order---[/!]
	
	<td align=center>
	<div style="font-size:18px;">[!]
	[/!]<span class="fa" style="padding: 4px 30px;">&#xf040;</span></div>
	<div style="font-size:12px;">Edit</div>
	</td>
	
	<td align=center>
	<div style="font-size:18px;">[!]
	[/!]<span class="fa" style="padding: 4px 30px;">&#xf217;</span></div>
	<div style="font-size:12px;">Manage</div>
	</td>[!]--manage---[/!]
	
	
	<td align=center>
	<a href="[thispage]?[security]&button_select=btn4&food_order=yes[!]
	[/!][showif "[internal]"="yes"]&internal=[internal][/showif]&this_sku=" class="printable"><div style="font-size:18px;">[!]
	[/!]<span class="fa" style="[showif '[button_select]'='btn4']border-radius: 20px; background:#007bff;[/showif]padding: 4px 30px;">&#xf234;</span></div>
	<div style="font-size:12px;">Register</div></a>
	</td>[!]--sales---[/!]
	
	
	
	
	
	[!]
	<a href="[thispage]?[security]&food_order=yes" class="printable"><i class="fa">&#xf234;</i></a>--add custyomer---
	<i class="fa">&#xf0d1;</i>--delivery--
	[/!]



	</tr></table>
</div>
</center>
</div>

</body>
</html>