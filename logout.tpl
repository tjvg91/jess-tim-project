<!HAS_WEBDNA_TAGS>


<title>Thank you...</title>
<link rel="shortcut icon" href="[fldr]/img/favicon.ico">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="dark light">

<!---
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]

[deletefile file=[fldr]/tala/[session].dna]
---->




Please wait... 

[if "[url_fold]"="[raw][url_fold][/raw]"][then]
<a href="index.html">Default Logout</a>
[/then][else]
	[if [countchars][url_fold][/countchars]=0][then]
	<a href="index.html">Default Logout</a>
	[/then][else]
	<a href="[url_fold]/index.htm">Custom Logout</a>
	[/else][/if]
[/else][/if]

[if "[url_fold]"="[raw][url_fold][/raw]"][then]
[redirect url=index.html]
[/then][else]
	[if [countchars][url_fold][/countchars]=0][then]
	[redirect url=index.html]
	[/then][else]
	[redirect url=[url_fold]/index.htm]
	[/else][/if]
[/else][/if]



[!]===
[if [countchars][url_fold][/countchars]=0][then]
[redirect url=index.html]
[/then][else]
[redirect url=[url_fold]/index.htm]
[/else][/if]
===[/!]




<p><a href="index.html">Log again</a>



