
function popUp(URL) {
day = new Date();
id = day.getTime();
eval("page" + id + " = window.open(URL, '" + id + "', 'toolbar=0,scrollbars=1,location=0,statusbar=0,menubar=0,resizable=no,width=350,height=350');");
}


function detectBrowser() {

setMenuStyles();

var browser=navigator.appName;
var b_version=navigator.appVersion;
var version=parseFloat(b_version);

if ((browser=="Microsoft Internet Explorer") && (version>=4))
  {
  //alert("The WebDNA Admin Pages are best viewed in Fire Fox - Sea Monkey or Safari for now");
  document.getElementById('maincontent').style.height = '385px';
  document.getElementById('maincontent').style.overflow = 'auto';
  }
}

function GetHelp(page) {
	window.open('/WebCatalog/StoreBuilder/MASTER_STORE/admin/help.tpl?page='+page, '_help', 'menubar=0,location=0,width=350,height=500,resizable=1,scrollbars=1');
}

function getObjById(sID, oBaseContainer) {
	var theObj = null;

	if (document.getElementById)
		theObj = (oBaseContainer!=null && typeof(oBaseContainer)!="undefined" ? oBaseContainer.getElementById(sID) : document.getElementById(sID));
	else if (document.all)
		theObj = (document.all[sID]);

	return theObj;
}

function sandbox_div() {
	var theSBDiv = getObjById('div1');
	var theHostDiv = getObjById('div2');
	
	if (theSBDiv) { 
		if (document.forms.build_form.__sandbox.checked) {
			theSBDiv.style.display = 'block';
			if (theHostDiv && document.forms.build_form.__ISPHost.checked) {
				theHostDiv.style.display = 'block';
				}
			else
				{
				theHostDiv.style.display = 'none';
				}
		}
		else
		{
			theSBDiv.style.display = 'none';
			if (theHostDiv)
			{
				theHostDiv.style.display = 'none';
			}
		}
	}
}

function setMenuStyles () {
  var objID='Configuration';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }

  var objID='Tools';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }

  var objID='Training';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }

  var objID='Miscellaneous';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }

  var objID='ISP SandBox';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }

  var objID='ISP Host Store';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }

  var objID='Examples';
  var objVar=objID;
  var objVar=getCookie(objID);
  if (objVar!=null && objVar!="")
  {
    var ob = document.getElementById(objID).style;
    ob.display = (objVar == 'block')?'block': 'none';
    htmlRewrite(objID,ob.display);
  }
}


function getCookie(c_name)
{
if (document.cookie.length>0)
  {
  c_start=document.cookie.indexOf(c_name + "=");
  if (c_start!=-1)
    {
    c_start=c_start + c_name.length+1;
    c_end=document.cookie.indexOf(";",c_start);
    if (c_end==-1) c_end=document.cookie.length;
    return unescape(document.cookie.substring(c_start,c_end));
    }
  }
return "";
}


function setCookie(c_name,value) {
var path = '/';
document.cookie=c_name+ "=" +escape(value) +
( ( path ) ? ";path=" + path : "" );
}


function toggleMenu(objID) {
if (!document.getElementById ){
  return;
}
var ob = document.getElementById(objID).style;
ob.display = (ob.display == 'block')?'none': 'block';

setCookie(objID,ob.display);

htmlRewrite (objID,ob.display);
}

function htmlRewrite (theID,theDisplay) {
var headID = theID + 'H';
var divValue = (theDisplay == 'block')?'-' + ' ' + theID:'+' + ' ' + theID;
document.getElementById(headID).innerHTML = divValue;

}
