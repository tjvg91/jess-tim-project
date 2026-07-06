<!HAS_WEBDNA_TAGS>
[include folder.txt]

<html>
<title>Error</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="dark light">
<link rel="shortcut icon" href="[fldr]/img/favicon.ico">
<link rel="stylesheet" href="[fldr]/css/font-awesome.min.css">


<body>
<h1>Permanent Error!</h1>

Error Code =[e]
<p>
[search db=[fldr]/data/error.db&eqerrordata=[e]]
[founditems]
[error] - [err_msg]
[/founditems]
[/search]


<p>

please wait... or <a href="index.html">Login again</a>

<p>


<script>
var timeleft = 10;
var downloadTimer = setInterval(function(){
  if(timeleft <= 0){
    clearInterval(downloadTimer);
    document.getElementById("countdown").innerHTML = "Goodbye";
  } else {
    document.getElementById("countdown").innerHTML = timeleft + " seconds remaining";
  }
  timeleft -= 1;
}, 1000);
</script>
<span id="countdown"></span>

<meta http-equiv="refresh"  content="11; url=index.html">

[!]======================

<script type = "text/javascript">
var timeInSecs;
var ticker;
function startTimer(secs) {
timeInSecs = parseInt(secs);
ticker = setInterval("tick()", 1000); 
}
function tick( ) {
var secs = timeInSecs;
if (secs > 0) {
timeInSecs--; 
}
else {
clearInterval(ticker);
startTimer(30);  // start again
}
var hours= Math.floor(secs/3600);
secs %= 3600;
var mins = Math.floor(secs/60);
secs %= 60;
var pretty = ( (secs < 10) ? "" : "" ) + secs;
document.getElementById("countdown").innerHTML = pretty;
}
startTimer(10);  // 48 hours in seconds
</script>
<p>
Resetting after <span id="countdown" style="font-weight: bold;"></span> seconds.
======================[/!]



</body>
</html>