<A name="ul"></a>
[!]********************************************[/!]  
[!]***************** View Files  **************[/!]  
[!]********************************************[/!] 
[!][text]f=upload[/text]  <--- *** defines upload dir. *** [/!]
[text]headercolor=#95A47A[/text][text]rowcolor=#C9CFC0[/text] [!] **med/lt 1st color [/!]
[text]labelcolor=#7E8D8D[/text][text]rowcoloralt=#B4BDBD[/text] [!] **med/lt 2nd color [/!]
[text]hilitecolor=#ffffff[/text]
 
 <table align=center border="0" cellpadding="3" cellspacing="2">
<tr bgcolor=[headercolor]>
 <td colspan=3>
<p align=center><b>[f] Directory Listing</b></p></tr>
<tr bgcolor=[rowcolor]><td colspan=3>
Click headings to sort; click again to reverse the sort. 
</td></tr>

[!]********** File list [f] folder  **********[/!]  
[!]********** File list [f] folder  **********[/!]  
[table name=filesort&fields=filename,size,moddate][listfiles path=[f]]
[filename]	[size]	[moddate]
[/listfiles][/table]
[text secure=f]srt=asfilename[/text]
[search table=filesort&nefilenamedata=[blank]&[srt]sort=1&sizetype=num&moddatetype=date]
<tr bgcolor=[headercolor]>
<td colspan=3>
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
</tr>
[founditems]
<tr bgcolor="[hideif [index]\2][rowcolor][/hideif][showif [index]\2][rowcoloralt][/showif]">
<td>
<a href="[f]/[filename]" target=pix>[filename]</a>

</td><td>[moddate]</td><td>[format thousands .0f][math][Size]/1000[/math][/format]K</td>
</form>
</tr>[/founditems]
[/search]
</table>