
<table border=0 cellpadding=4 cellspacing=0 class="top left">
<tr><td colspan="7" align=center class="right">

<a href="[thispage]?[security]&tab=[tab]&this_seq=[this_seq][!]
[/!][if [the_month]=1][then][!]
[/!]&the_month=12[!]
[/!]&the_year=[math][the_year]-1[/math][!]
[/!][/then][else][!]
[/!]&the_month=[math][the_month]-1[/math]&the_year=[the_year][!]
[/!][/else][/if]" class="printable">
<i class="fa">&#xf104;</i></a> 

&nbsp; <b>[lookup db=[fldr]/inc/resta/cal/months.db&lookinfield=number&value=[format f][the_month][/format]&returnfield=name&notfound=Month] 
[the_year]</b> &nbsp;

<a href="[thispage]?[security]&tab=[tab]&this_seq=[this_seq][!]
[/!][if [the_month]=12][then][!]
[/!]&the_month=1&the_year=[math][the_year]+1[/math][!]
[/!][/then][else][!]
[/!]&the_month=[math][the_month]+1[/math]&the_year=[the_year][!]
[/!][/else][/if]" class="printable"><i class="fa">&#xf105;</i></a>

</td></tr>

<tr>[search db=[fldr]/inc/resta/cal/days.db&neSKIPdata=find_all&asSKIPsort=1]
[founditems]

[text]adlaw=[day][/text]

<td align="center" class="right top bottom">
<b>[if [number]=1][then]<span style="color: pink;">[day]</span>[/then][else][day][/else][/if]
</b></td>[/founditems]
[/search]
</tr>

<tr>
[loop start=1&end=[lookup db=[fldr]/inc/resta/cal/days.db&lookinfield=number&value=[math]({[the_month]/1/[the_year]})%7[/math]&returnfield=skip]]
<td class="right bottom">&nbsp;</td>[/loop]

[loop start=1&end=[math]{[math date]{[the_month]/1/[the_year]}+{1/0/0000}[/math]}-{[the_month]/1/[the_year]}[/math]]

[text]petsa=
[include file=[the_contents]&the_month=[the_month]&the_day=[math][index][/math]&the_year=[the_year]&the_dow=[lookup db=[fldr]/inc/resta/cal/days.db&lookinfield=number&value=[math]({[the_month]/[index]/[the_year]})%7[/math]&returnfield=number&notfound=-1]&the_person=[p_id]]
[/text]

<td valign="top" align=center class="right bottom"[showif [math date]{[date]}[/math]=[!]
[/!][math date]{[the_month]/[petsa]/[the_year]}[/math]] style="background-color: red;"[/showif][!]
[/!][showif [math date]{[the_month]/[petsa]/[the_year]}[/math]=[math date]{[what_sales_date]}[/math]][!]
[/!] style="background-color: #555;"[/showif]>




[if "[edit]"="y"][then]
	[if [search db=[fldr]/client/[theclient]/[theyear]/sales.db&eqsales_datedata=[math date]{[the_month]/[petsa]/[the_year]}[/math]][numfound][/search]=0]
	[then][petsa][/then][else][!]
	[/!]
	
		
		
		
		<a href="[thispage]?[security]&tab=[tab]&this_seq=[this_seq]&what_sales_date=[math date]{[the_month]/[petsa]/[the_year]}[/math][!]
		[/!]&the_month=[the_month]&the_year=[the_year]" class="printable">[petsa]</a>
		
		
	[/else][/if]
[/then][else][petsa][/else][/if]

	
</td>



[showif 6=[lookup db=[fldr]/inc/resta/cal/days.db&lookinfield=number&value=[math]({[the_month]/[index]/[the_year]})%7[/math]&returnfield=skip&notfound=Day]]</tr><tr>[/showif]
[/loop]



</tr>
</table>
