<tr>
<td><b>Enabled</b></td>
<td><select name="__Enable">
<option value="T" [showif [Enable]=T]selected[/showif]>True
<option value="F" [showif [Enable]=F]selected[/showif]>False
</select></td>
</tr>

<tr>
<td><b>Trigger</b></td>
<td><select name="__Trigger">
<option value="TIME" [showif [Trigger]=TIME]selected[/showif]>TIME
</select> (TIME is the only option right now)</td>
</tr>

<tr>
<td><b>Execute Params</b></td>
<td>
[listwords words=[url][Param][/url]&delimiters= ]
[lookup db=TriggerParams.db&lookinfield=Number&value=[index]&returnfield=Name]:<input name="Param[index]" value="[word]" size="2"> 
[/listwords]
</td>
</tr>
<tr>
<td></td>
<td><i>24 hour clock is assumed. Use "*" to ignore.<br />
Each value can be read as "Will execute whenever [heading] equals [value]".<br />
For example "* * * 9 15 0" is "Will execute whenever hour is 9,<br />
minute is 15, and 0 seconds".</i></td>
</tr>

<tr>
<td><b>NextExecute</b></td>
<td><input name="__NextExecute" value="[NextExecute]" size="20"> (YYYY/MM/DD HH:MM:SS)</td>
</tr>
<tr>
<td></td>
<td><i>The trigger will execute if it is enabled, and the NextExecute time<br />
is earlier than the current time. Even if your parameters tell<br />
the trigger to execute every minute, if the NextExecute time is<br />
tomorrow, the first execution will not take place until tomorrow.<br />
This value is reset by WebDNA each time the trigger is executed<br />
using the parameters described above.</i></td>
</tr>

<tr>
<td><b>Execute URL</b></td>
<td><input name="__ExecuteURL" value="[ExecuteURL]" size="45"></td>
</tr>
<tr>
<td></td>
<td><i>Must be a complete URL (including http). WebDNA will "hit"<br />
this URL when the trigger is executed.</i></td>
</tr>

<tr>
<td><b>Username</b></td>
<td><input name="__User" value="[User]" size="10"> (leave blank if URL is not password protected)</td>
</tr>

<tr>
<td><b>Password</b></td>
<td><input name="__Pass" value="[Pass]" size="10"> (leave blank if URL is not password protected)</td>
</tr>

<tr>
<td><b>Validation Text</b></td>
<td><input name="__WasGood" value="[wasgood]" size="20"></td>
</tr>
<tr>
<td></td>
<td><i>WebDNA must find this text in the page that is returned<br />
from the Execute URL specified above in order to consider the trigger<br />
successful. If this isn't found in the page source then WebDNA<br />
tries the trigger again at the Retry Interval specified.</i></td>
</tr>

<tr>
<td><b>Timeout</b></td>
<td><input name="__TimeoutSeconds" value="[TimeoutSeconds]" size="2"> seconds</td>
</tr>

<tr>
<td><b>Retry</b></td>
<td><input name="__RetrySeconds" value="[RetrySeconds]" size="2"> seconds</td>
</tr>
