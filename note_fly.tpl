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
[include [fldr]/inc/005_timeout.txt]


[include [fldr]/inc/006_setup.txt]
	
[!]============content starts=================[/!]


[include [fldr]/client/[theclient]/[theyear]/notes/library.txt]

<center>
<div style="padding:25px;max-width:800px;text-align:left;">

	<h1>NOTES & DISCLOSURES TO THE [theyear] FINANCIAL STATEMENTS (In-house)</h1>
	<hr>
	[search db=[fldr]/client/[theclient]/[theyear]/notes_no.db&eqfile_iddata=[file_id]]
	[founditems]
	<h2>Note #[note_seq] - [custom_title]</h2>
	[/founditems]
	[/search]
	
	<table border=0 cellpadding=0 cellspacing=0><tr><td>
	[include [fldr]/client/[theclient]/[theyear]/notes/[file_id].txt]
	</td></tr></table>
</div>
</center>

[!]============content ends===================[/!]


</body>
</html>