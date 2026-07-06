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
<div id="container">[!]====container footer bottm-fix div===[/!]
[include [fldr]/inc/005_timeout.txt]
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>



<div>
<div style="padding:0px;"></div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">
[search db=[fldr]/data/client.db&eqpublic_iddata=[c]]
[founditems]
<h1>[title] 
<span class="printthis">
<span style="border:1px solid #000;padding:4px;border-radius:15px;float:right;">&nbsp;CONFIDENTIAL&nbsp;</span></h1>
</span>
[/founditems][/search]
<hr>
</div></center>
</div>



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
	
	<div style="overflow-x:auto;height:500px;">
	

	
	[!]============content starts=================[/!]
	
	<h1>Manage my Account</h1>
<table cellpadding=10 cellspacing=0 border=0><tr><td valign=top align=center>

<img src="[fldr]/id_photo/[!]
[/!][if [search table=id_photo&neSEQdata=[blank]][numfound][/search]=0][then][!]
	[/!][search db=[fldr]/data/uid.db&equiddata=[uid]][founditems][!]
	[/!][if [countchars][sex][/countchars]=0][then]noavatar.jpg[/then][else][!]
	[/!][if "[sex]"="f"][then]female.png[/then][else]male.png[/else][/if][/else][/if][!]
	[/!][/founditems][/search][!]
[/!][/then][else][!]
[/!][search table=id_photo&neseqdata=[blank]&max=1][founditems][photo][/founditems][/search][!]
[/!][/else][/if]" width=128 height=128 border=0 style="border:1px solid #999;vertical-align: middle;border-radius:50%;">
<br>



</td><td valign=top>
[!]========credentials=======[/!]

	[search db=[remote]checkme.db&equiddata=[uid]]
	[founditems]
	<table border=1 cellpadding="14" cellspacing=0 style="font-size:14px;">
	
	<tr><td width=150>Username</td><td width=400>[the_user]</td></tr>

[hideif "[action]"="chgpwd"]
	<tr><td width=150>Password</td><td width=400>
	[loop start=1&end=[countchars][the_pass][/countchars]]<i class="fa">&#xf069;</i>[/loop] &nbsp; 
	<a href="[thispage]?[security]&action=chgpwd" class="printable" style="float:right;">change</a></td></tr>
[/hideif]
[showif "[action]"="chgpwd"]	
		[hideif "[subaction]"="newpwd"]
		<tr><td>Password</td><form method="post" action="[thispage]?[security]&action=chgpwd&subaction=newpwd"><td>
		<input placeholder="enter old password" type="password" name="oldpass" value="" style="padding:4px;">
		<button style="padding:3px;cursor:pointer;">Go</button> 
		</form><a href="[thispage]?[security]"><button style="padding:3px;cursor:pointer;">Cancel</button></a>
		</td></tr>
		[/hideif]
	
		[showif "[subaction]"="newpwd"]
		<tr><td>Password</td><td>
			[if "[oldpass]"="[the_pass]"][then]
			<form method="post" action="[thispage]?[security]&action=savepwd">
			<input name="the_newpass" value="" placeholder="enter new password" required style="border:2px solid red;padding:4px;">
			[/then][else]<a href="[thispage]?[security]&action=chgpwd" style="color:red;">re-enter old password</a> &nbsp;
			[/else][/if] <a href="[thispage]?[security]"><button style="padding:3px;cursor:pointer;">Cancel</button></a>
		</td></tr>
		[/showif]
[/showif]	
	<tr><td colspan=2>
	<div style="height:0px;">xx</div>
	</td></tr>
	</table>
	
	[!][the_newpass]=[the_pass][/!]
	
	[/founditems]
	[/search]

	[showif "[action]"="savepwd"]
	

	
	
	
	*replace db=[remote]checkme.db&equiddata=[uid]]the_pass=[the_newpass][/replace*

		<div style="z-index:3;display:block;padding-top:80px;position:fixed;left:0;top:0;width:100%;height:100%;overflow:auto;[!]
		[/!]background-color:rgb(0,0,0);background-color:rgba(0,0,0,0.2);text-align:center;">
		<center>
		 <div style="width:800px;padding:120px;" class="modal_bg">
		<h1>Password succesfully changed. <p>
		Enter your new password to login.<p>
		<a href="logout.tpl?[security]"><button  style="padding:2px;font-size:18px;cursor:pointer;">Ok</button></a>
		</h1>
		</div>
		</center>
		</div>


[/showif]

	



[!]========credentials=======[/!]
</td></tr>
</table>  



	[!]============content ends===================[/!]
	
	</div>
	[/else][/if]
	[/hideif]

	<h1>bottom-fix footer</h1>



[showif "[showit]"="yes"]
<ol type=1>
<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx<li> xxxx
</ol>
[/showif]


end




</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>




<button onclick="topFunction()" id="myBtn" title="Go to top">Top</button>


[!]====container footer bottm-fix div===[/!]</div>

<div id="togglefooter"></div>
<script>

//gototop
var mybutton = document.getElementById("myBtn");

// When the user clicks on the button, scroll to the top of the document
function topFunction() {
  document.body.scrollTop = 0;
  document.documentElement.scrollTop = 0;
}

//footer
var endfooter = document.getElementById("togglefooter");

// When the user scrolls down 20px from the top of the document, show the button
window.onscroll = function() {scrollFunction()};

function scrollFunction() {
  if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
    endfooter.style.display = "block";
  } else {
    endfooter.style.display = "none";
  }
    if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
    mybutton.style.display = "block";
  } else {
    mybutton.style.display = "none";
  }
}

</script>

</body>
</html>