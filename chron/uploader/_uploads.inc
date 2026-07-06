<A name="ul"></a>
[!] ** Include this file on any WebDNA page, preferably a protected admin page. 
    ** needs an upload directory. Rename if you wish, but set variable f (below) to match. 
    ** needs noillegals.db (included in .zip) in same directory as the page this appears on. 
       Edit to add more characters, if needed. Or for the rare occasion that something isn't in 
       the db (ie. upper ascii characters), it's probably easier to just rename the file after 
       uploading.
    ** Change the color scheme with the 4 color variables below. 
    ** If you want to provide a page for displaying the contents of the directory, 
       use the provided list.inc.
    ** For greater varsatility, comment out [text]f=upload[/text] below, and put it ABOVE the 
       [include uploads.inc] instead. That way you can manage different upload folders using only 
       one uploads.inc file. But don't use two includes on the same page.
    ** Anchor tags are used because I typically put these listings at the bottom of pages and it's
       annoying to have to scroll down each time the page loads. 
    ** Copyright 2009 Terry Wilson. 
    ** Revised March 27, 2016 by Terry Wilson. 
[/!]
[f]
 [!] [text]f=upload[/text]<--- *** defines upload dir. *** [/!]
[text]uploadmessage=[/text]
[text]headercolor=#95A47A[/text][text]rowcolor=#C9CFC0[/text] [!] **med/lt 1st color [/!]
[text]labelcolor=#7E8D8D[/text][text]rowcoloralt=#B4BDBD[/text] [!] **med/lt 2nd color [/!]
[text]hilitecolor=#ffffff[/text]

[!] *** Rename the file [/!]
[showif [renamethisfile]=t]
[hideif [url][tofile][/url]=][hideif [url][fromfile][/url]=[url][tofile][/url]]
[text]uploadmessage=File renamed to [convertchars db=noillegals.db][tofile][/convertchars].[/text]
[movefile from=[f]/[fromfile]&to=[f]/[convertchars db=noillegals.db][tofile][/convertchars]]
[/hideif][/hideif]
[/showif]

[!]********** IMAGE UPLOAD PROCESSING       ******************************
   ********** because the image upload uses ******************************
   ********** enctype="multipart/form-data" in the <form> tag, ***********
   ********** we have to deal with the formvariables differently  ********[/!]
              
[formvariables]
[!]*********  correct ordinary incoming variables; pull out name/values  ***************
   *********  There will be any number in this loop  ***************[/!]
[showif [url][name][/url]^[url]name="[/url]]
[hideif [url][name][/url]^[url]filename="[/url]]
	[text][Middle StartAfter=name="&endbefore="][name][/Middle]=[value][/Text]
[/hideif]
[/showif]
[/formvariables]

[formvariables]
[!]*********  pull out values of file upload - both the filename ([name]), *********
   *********  There will be only one in this loop  ***************
   ********** and the binary data itself ([value])                  
   ********** Some OSes send the complete pathname to the file; some send just the filename. 
   ********** So we have to peel away the leading directories to end up with just the filename. 
   ********** The last word in the listwords will be the filename.[/!]
              
[showif [url][name][/url]^[url]filename="[/url]]
  [Text]fullfilename=[Middle StartAfter=filename="&endbefore="][name][/Middle][/Text]
	[listwords words=[fullfilename]&delimiters=:/\]
	[text]origfilename=[convertchars db=noillegals.db][word][/convertchars][/text]
	[/listwords]

   [!]***** write the file to upload dir *****************[/!]
    [showif [fullfilename]=]
	[text]uploadmessage=No file was chosen to upload.[/text]
    [/showif] 
    [hideif [fullfilename]=]
	[writefile file=[f]/[origfilename]&secure=F][value][/writefile]
	[text]uploadmessage=[origfilename] was added to the [f] directory.[/text]	
    [/hideif]
[/showif]
[/formvariables]

[!]********************************************[/!]  
[!]***************** TABLE  *******************[/!]  
[!]********************************************[/!] 
<P>
<table align=center border="0" cellpadding="3" cellspacing="2">
<tr bgcolor=[headercolor]>
 <td colspan=5>
<p align=center><b>[f] Directory Management</b></p></tr>
<tr bgcolor=[rowcolor]><td colspan=5>
Click headings to sort; click again to reverse the sort. Spaces and other illegal characters will be stripped out of your file names. <span style="font-size:90%">(<b>NOTE:</b> Renaming will not work if the filename is only changed by capitalization. If you need to do this, rename it by adding a character, then rename it back with your corrected capitalizaiton.)</span>
</td></tr>

[!] *** Delete file *** [/!]
[showif [kill]=t]
<tr bgcolor=[rowcolor]>
 <td colspan=5 style="color:#cc0000">
You are about to delete <b>[filename]</b> forever. Sure about that?<br>
<b><a href="[thisurl]?confirmkill=t&filename=[filename]#ul">YES</a> | <a href="[thisurl]#ul">Never mind.</a></b>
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
<tr bgcolor=[headercolor]>
<td colspan=5>
<b>Files in the [f] directory</b>
</td>
</tr>
<tr bgcolor=[labelcolor]>
<td>
<b><a href="[thisurl]?srt=[hideif [srt]=asfilename]asfilename[/hideif][showif [srt]=asfilename]defilename[/showif]#ul"[showif [srt]^filename] style="color:[hilitecolor]"[/showif]>Filename</a></b>
</td>
<td>
<b><a href="[thisurl]?srt=[hideif [srt]=demoddate]demoddate[/hideif][showif [srt]=demoddate]asmoddate[/showif]#ul"[showif [srt]^moddate] style="color:[hilitecolor]"[/showif]>Date</a></b>
</td>
<td>
<b><a href="[thisurl]?srt=[hideif [srt]=assize]assize[/hideif][showif [srt]=assize]desize[/showif]#ul"[showif [srt]^size] style="color:[hilitecolor]"[/showif]>Size</a></b>
</td>
<td>
<b>Change Name</b>
</td>
<td>
<b>Delete</b>
</td>
</tr>
[founditems]
<tr bgcolor="[hideif [index]\2][rowcolor][/hideif][showif [index]\2][rowcoloralt][/showif]">
<td>
<a href="[f]/[filename]" target=pix>[filename]</a>

</td><td>[moddate]</td><td>[format thousands .0f][math][Size]/1000[/math][/format]K</td>

<form name="filemanipulation" action="[thispage]?[security]#ul" method="post">
<td nowrap> 
<input type="hidden" name="fromfile" value="[input][filename][/input]">
<input type="hidden" name="renamethisfile" value="t">
<input type="text" name="tofile" value="[filename]" size=25>
<input type="submit" name="Submit" value="Chg"></td><td>
<a href="[thisurl]?kill=t&filename=[filename]#ul">delete</a>
</td>
</form>
</tr>[/founditems]
[/search]
[!]************* upload form  *************[/!]  
[!]************* upload form  *************[/!]  
<tr bgcolor=[headercolor]>
<td colspan=5>
<b>Upload Files</b>
</td>
</tr>
<tr bgcolor=[rowcolor]>
<td colspan=5>
       <form name="upload" action="[thisurl]#ul" method="post" enctype="multipart/form-data">
<b>1.</b> <input type="file" name="newfile" size="25" value=""> <P> 
<b>2.</b>  <input type="submit" name="submit" value="Add File"></form></td></tr>
</table>