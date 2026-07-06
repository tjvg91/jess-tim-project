<!--[!]
store IP's, analyse locations
detect suspicious behavior, multiple logins in same ip, block if 
intervals are rapid & short & frequent - log to block IP
par w/ oracle assign token to every execution
[/!]--->

<!HAS_WEBDNA_TAGS>

<!----
[!]hide all html[/!]
[include folder.txt]
[text]keywordLength=[search db=[fldr]/data/adm_set.db&eqrefData=1004][founditems][set_value][/founditems][/search][/text]
[text]chars=abcdefghijkmprstuvwxyz0123456789~@$^*ABCDEFGHJKLMNPQRSTUVWXYZ[/text]
[text]max=[countchars][Chars][/countchars][/text]
[text]keyid=[/text]
[loop start=1&end=[keywordLength]]
  [text]x=[math]ceil([random format=float]*[max])[/math][/text]
  [text]keyid=[keyid][getchars start=[x]&end=[x]][chars][/getchars][/text]
[/loop]
---->


<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="dark light">

[if [math][showif [countchars][u][/countchars]>1]1[/showif]+[showif [countchars][p][/countchars]>1]1[/showif][/math]=2][then]
	[search db=[remote]checkme.db&eqthe_userdata=[u]]
	[if [numfound]=1][then]
		[!]checking user & password...[/!]
		[founditems]
			[if "[the_pass]"="[p]"][then]
[!]ok<br>begin process...<br>[/!]
<center>
[include [fldr]/inc/001_process.txt]
</center>
			[/then][else]
			[!]error code 18 = user is OK, but pass wrong<br><a href="index.html?e=18">Login again</a>[/!]
			[!]<meta http-equiv="refresh"  content=".1; url=index.html?e=140">
			<meta http-equiv="refresh"  content=".1; url=index.html?e=18&w=[u]">[/!]
			[redirect url=[url]index.html?e=18&w=[u][/url]]

			[/else][/if]
		[/founditems]
	[/then][else]
		[!]
		140=user does not exist <a href="index.html?e=140">Login again</a>
		<meta http-equiv="refresh"  content=".1; url=index.html?e=140">
		[/!]
		[redirect url=index.html?e=140]
	[/else][/if]
	[/search]
[/then][else]
	[!]173=no user or password detected<br><a href="index.html?e=173">Login again</a>[/!]
	[!]<meta http-equiv="refresh"  content=".1; url=index.html?e=173">[/!]
	[redirect url=index.html?e=173]
[/else][/if]

Please wait...
