<!HAS_WEBDNA_TAGS>
[include folder.txt]
[listwords delimiters=/&words=[thisurl]]
[text]thispage=[word][/text]
[/listwords]
[include [fldr]/inc/002_profile.txt]
<!DOCTYPE html>
<html>
<head>
<title>[thislogo]  Uploader</title>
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


<div claSS="noprint">
<div style="padding:6px;"></div>
<center>
<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[include [fldr]/inc/mssd/search.txt]
<hr>
</div>
</center>
</div>	



	
	<div style="overflow-x:auto;">
	




	
	[!]============content starts=================[/!]




<div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
<h1><i class="fa">&#xf0ee;</i> File Uploader</h1>

<a name="ul"></a>
[text]f=[fldr]/client/[theclient]/upload[/text]  
<hr>

[text]uploadmessage=[/text]
[!]===
[text]headercolor=#95A47A[/text][text]rowcolor=#C9CFC0[/text] [!] **med/lt 1st color [/!]
[text]labelcolor=#7E8D8D[/text][text]rowcoloralt=#B4BDBD[/text] [!] **med/lt 2nd color [/!]
===[/!]
[text]hilitecolor=#ffffff[/text]





[!] *** Rename the file [/!]
[showif [renamethisfile]=t]
[hideif [url][tofile][/url]=][hideif [url][fromfile][/url]=[url][tofile][/url]]
[text]uploadmessage=File renamed to [convertchars db=noillegals.db][tofile][/convertchars].[/text]
[movefile from=[f]/[fromfile]&to=[f]/[convertchars db=noillegals.db][tofile][/convertchars]]
[/hideif][/hideif]
[/showif]


[!]********************************************[/!]  
[!]***************** TABLE  *******************[/!]  
[!]********************************************[/!] 
<P>
<table border=1 align=center border="0" cellpadding="3" cellspacing="2">
<tr>
 <td colspan=5>

<a href="[thispage]?[security]&upload_file=yes">



<button style="width:100%;padding: 12px; border-radius:4px; cursor: pointer; background-color: #4caf50; color:white; border: none;">
UPLOAD FILE</button></a>
</td></tr>
<tr><td colspan=5>
Click headings to sort; click again to reverse the sort. Spaces and other illegal characters will be stripped out of your file names. 
<span style="font-size:90%">(<b>NOTE:</b> Renaming will not work if the filename is only changed by capitalization. 
If you need to do this, rename it by adding a character, then rename it back with your corrected capitalizaiton.)</span>
</td></tr>

[!] *** Delete file *** [/!]
[showif [kill]=t]
<tr>
 <td colspan=5>
You are about to delete <b>[filename]</b> forever. Sure about that?<br>
<b><a href="[thispage]?[security]&confirmkill=t&filename=[filename]#ul">YES</a> | <a href="[thispage]?[security]#ul">Never mind.</a></b>
 </td></tr>
[/showif]
 [showif [confirmkill]=t]
[deletefile [f]/[filename]]
[text]uploadmessage=[filename] was deleted.[/text]
[/showif]
[!] *** // END Delete file *** [/!]

[hideif [uploadmessage]=]<tr bgcolor=[rowcolor]>
 <td colspan=5 style="color:#cc0000">
<b>[uploadmessage]</b>
 </td></tr>
[/hideif]

[!]********** File list [f] folder  **********[/!]  
[!]********** File list [f] folder  **********[/!]  
[table name=filesort&fields=filename,size,moddate][listfiles path=[f]]
[filename]	[size]	[moddate]
[/listfiles][/table]
[text secure=f]srt=asfilename[/text]
[search table=filesort&nefilenamedata=[blank]&[srt]sort=1&sizetype=num&moddatetype=date]

<tr>
<td>
<b><a href="[thispage]?[security]&srt=[hideif [srt]=asfilename]asfilename[/hideif][!]
[/!][showif [srt]=asfilename]defilename[/showif]#ul"[showif [srt]^filename] style="color:[hilitecolor]"[/showif] class="printable">Filename</a></b>


</td>
<td>
<b><a href="[thispage]?[security]&srt=[hideif [srt]=demoddate]demoddate[/hideif][!]
[/!][showif [srt]=demoddate]asmoddate[/showif]#ul"[showif [srt]^moddate] style="color:[hilitecolor]"[/showif] class="printable">Date</a></b>
</td>
<td>
<b><a href="[thispage]?[security]&srt=[hideif [srt]=assize]assize[/hideif][!]
[/!][showif [srt]=assize]desize[/showif]#ul"[showif [srt]^size] style="color:[hilitecolor]"[/showif] class="printable">Size</a></b>
</td>

<td>
<b>Action</b>
</td>
</tr>


[founditems]
<tr>



[if "[interpret][rename_[index]][/interpret]"="t"][then]
<form name="filemanipulation" action="[thispage]?[security]#ul" method="post">
<td nowrap> 
<input type="hidden" name="fromfile" value="[input][filename][/input]">
<input type="hidden" name="renamethisfile" value="t">
<input type="text" name="tofile" value="[filename]" size=25>
<input type="submit" name="Submit" value="Chg"></td>
</form>
[/then][else]
<td><a href="[f]/[filename]" target=pix class="printable">[filename]</a></td>
[/else][/if]

<td>[moddate]</td><td>[format thousands .0f][math][Size]/1000[/math][/format]K</td>



<td>
<a href="[thispage]?[security]&kill=t&filename=[filename]#ul" class="printable">delete</a>
<a href="[thispage]?[security]&rename_[index]=t#ul" class="printable">Rename</a>
</td>

</tr>[/founditems]
[/search]
</table>



[!]================
	[table name=temp_file&fields=filename,size,moddate][listfiles path=temp]
	[filename]	[size]	[moddate]
	[/listfiles][/table]
	count=[search table=temp_file&nefilenamedata=[blank]][numfound][/search]
	[if [search table=temp_file&nefilenamedata=[blank]][numfound][/search]=0][then]
	<a href="[fldr]/uploader/uploads.dna?thispage=[thispage]&security=[security]&fldr=[fldr]&theclient=[theclient]" target="upload_frame">Upload</a><br>
	<iframe src="[fldr]/uploader/uploads.dna?thispage=[thispage]&security=[security]&fldr=[fldr]&theclient=[theclient]" name="upload_frame" width=400 height=150 border=0 style="border: 1px solid #000;"></iframe>
	[/then][else]
	move [f]
	<a href="[thisurl]">done</a>
	[/else][/if]
	[include [fldr]/uploader/list.inc]
================[/!]








</div>

	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]








[showif "[upload_file]"="yes"]
			<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
			[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
			<center>
			<div style="max-width:90%;">
			 <div style="max-width:600px;padding-left:20px;padding-right:20px;" class="modal_bg">
			 <div style="overflow-x:auto;">
				<table width=100% cellpadding=0 cellspacing=0><tr><td style="font-size:24px;" valign=center>
				Upload</td><td align=right>
				<span style="font-size:48px;cursor:pointer;"><a href="[thispage]?[security]" [!]
				[/!]style="text-decoration:none;" class="printable">&times;</a></span>
				</td></tr>
				<tr><td colspan=2 style="padding:10px;" class="top">
				
				
				<div style="width:500px;">
				
<a href="[fldr]/uploader/uploads.dna?thispage=[thispage]&security=[security]&fldr=[fldr]&theclient=[theclient]" target="upload_frame" class="printable">Upload</a><br>
<iframe src="[fldr]/uploader/uploads.dna?thispage=[thispage]&security=[security]&fldr=[fldr]&theclient=[theclient]" name="upload_frame" width=400 height=150 border=0 style="border: 1px solid #000;"></iframe>
				
				</div>
				</td></tr></table>
			</div>
			</div>
			</div>
			</center>
			</div>
[/showif]





</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>