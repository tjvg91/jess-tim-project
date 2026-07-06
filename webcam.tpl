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

    <!-- CSS -->
    <style>
    #my_camera{
        width: 600px;
        height: 450px;
        border: 1px solid black;
    }
	</style>
	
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

<h1><i class="fa">&#xf030;</i> Webcam</h1>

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











	[!]============content starts=================[/!]








<table border=1>

<tr><td>Webcam</td><td>Photo</td></tr>
<tr><td>
	<div id="my_camera"></div>
	<input type=button value="Take Snapshot" onClick="take_snapshot()">
</td><td>
    <div id="results" ></div>
	
	<!-- Webcam.min.js -->
    <script type="text/javascript" src="[fldr]/lib/webcam/webcamjs/webcam.min.js"></script>
hello
	<!-- Configure a few settings and attach camera -->
	<script language="JavaScript">
	 // Configure a few settings and attach camera
    Webcam.set({
      width: 600,
      height: 450,
      image_format: 'jpeg',
      jpeg_quality: 90
    });
    Webcam.attach( '#my_camera' );
    
    // preload shutter audio clip
    var shutter = new Audio();
    shutter.autoplay = true;
    shutter.src = navigator.userAgent.match(/Firefox/) ? '[fldr]/lib/webcam/shutter.ogg' : '[fldr]/lib/webcam/shutter.mp3';
    
    function take_snapshot() {
        // play sound effect
        shutter.play();
    
        // take snapshot and get image data
        Webcam.snap( function(data_uri) {
            // display results in page
            document.getElementById('results').innerHTML = 
            '<img src="'+data_uri+'"/>';
        } );
    }
	</script>
</td></tr></table>	

<div style="height: 100px;"></div>
	[!]============content ends===================[/!]





</div></center>
</div>











<div class="noprint" id="footer">
[include [fldr]/inc/footer.txt]
</div>






</body>
</html>