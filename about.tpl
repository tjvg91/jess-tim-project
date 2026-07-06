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
<div class="selector navshadow" style="position:fixed;width:100%;z-index:1000;">
<div class="nav_mobile">[include [fldr]/inc/navmobile.txt]</div>
<div class="nav_tab">[include [fldr]/inc/navdesk.txt]</div>
</div>
<div style="padding-bottom:43px;"></div>
<div class="nav_mobile"><div style="padding-bottom:13px;"></div></div>



<div>
<center><div style="max-width:1240px;text-align:left;padding-left:12px;padding-right:12px;">


<h1 style="font-variant:small-caps">[capitalize][sitebrand][/capitalize]</h1>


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


[include [fldr]/inc/006_setup.txt]
[showif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
<img src=[fldr]/img/bahbah.jpg style="width: 100%;height: auto;" width=1240>
[/showif]
[hideif [search table=client_datafolder&eqfoldersdata=[theclient]][numfound][/search]=0]
[if [search table=myyearfolder&neyr_folderdata=[blank]][numfound][/search]=0][then]
<img src=[fldr]/img/pixabay.jpg style="width: 100%;height: auto;" width=1240>
<!---https://pixabay.com/photos/bookkeeper-accountant-office-coffee-1016299/--->
[/then][else]
<div style="overflow-x:auto;">



[!]============content starts=================[/!]

<table width=100% border=0><tr><td valign=top width=20% align=right style="font-size:32px;">
About us


</td><td valign=top style="font-size:14px;padding-left:30px;">
[!]
Enterprise Resource Management (ERP)
Customer relationship management (CRM)
Multi-Tenancy Archetecture
Budget Management System (BMS)
Document Management System (DMS)
[/!]

<div style="max-width:800px;padding-right:25px;line-height:1.8;">
<b>[capitalize][sitebrand][/capitalize]</b> is a prototype of an online 
(<a href="https://en.wikipedia.org/wiki/Software_as_a_service" target=_blank class="printable" title="Software as a service">SaaS</a>) 
accounting package first built for christian churches in mind. 
It was started during the CoVid19 pandemic for online access of financial records.

[!]===
<p>
xxxx serves a prototype for an Accounting System. Comparatively, its the Chart of Account that 'seems' to be ahead of others.
===[/!]

<p>
Currently, this is a slow ongoing one-man-development project, that adapts a build-as-you-use concept. 
The accounting process is done using <a href="https://www.webdna.us" target=_blank class="printable">WebDNA</a> database, and is virtually hosted in  
<a href="https://www.digitalocean.com" target=_blank class="printable">DigitalOcean</a>.

<p>
What makes this different from other accounting software so far, is its simplification of the code numbering of accounts. 
Users no longer correspondingly deal with numbering of account titles for classification & ordering in the chart of accounts, 
as this will be handled by the system in the background. 
(One leading software have this cumbersome setup in its CoA 
<a href="https://www.novutech.com/netsuite/finance-accounting/" target=_blank class="printable"><i class="fa">&#xf08e;</i></a>)
 
[!]This will rid accounting users ever using or even remembering code numbers that corresponds to an account title.[/!]



<p>
As common with other softwares is a realtime financial statement (balance sheet, income statement & cash flow statement) report 
(up to the latest journal entry on record), double entry method, and the flexibility of fund accounting.

<p>
For comparison, the list of top accounting softwares in the market as of this writing are:
<ol type=1>
<li> <a href="" target="_blank" class="printable">Intuit</a>: 
<a href="" target="_blank" class="printable">Quickbooks</a>, Quicken, <a href="" target="_blank" class="printable">Mint</a>, 
<a href="https://tsheets.intuit.com" target="_blank" class="printable">TSheets</a>
<li> Oracle <a href="https://www.netsuite.com" target="_blank" class="printable">NetSuite</a>
<li> <a href="https://www.dynamics.microsoft.com/" target="_blank" class="printable">Microsoft Dynamics GP</a>, Great Plains
<li> <a href="https://www.freshbooks.com" target="_blank" class="printable">Freshbooks</a>
<li> <a href="https://www.bookstime.com" target="_blank" class="printable">BooksTime</a> - bookkeeping services
<li> <a href="https://www.odoo.com" target="_blank" class="printable">Odoo</a>
<li> <a href="https://www.gusto.com" target="_blank" class="printable">Gusto</a>, US payroll 

<a href="https://technologyadvice.com/blog/accounting/gusto-vs-quickbooks/" target="_blank" class="printable">user-friendly</a>
<li> <a href="https://www.deskera.com" target="_blank" class="printable">Deskera (India) - payroll etc</a>
<li> <a href="https://bench.co" target="_blank" class="printable">Bench</a>
<li> <a href="https://scalefactor.com" target="_blank" class="printable">ScaleFactor</a> (bookkeeping, payroll)
<li> <a href="https://tallysolutions.com" target="_blank" class="printable">Tally</a> (India)

<li> <a href="https://www.jitasagroup.com/" target="_blank" class="printable">Jitsa Group</a>
<li> <a href="https://araize.com/" target="_blank" class="printable">Araize FastFund</a>



<li> <a href="https://cloudcfo.ph/" target="_blank" class="printable">Tally</a> (India)


<li> <a href="https://vic.ai" target="_blank" class="printable">VIC.AI</a> (AI Backoffice)

<li> <a href="https://jloasc.business.site" target="_blank" class="printable">JLO Acctg Svs. & Consultancy</a>

<li> <a href="https://www.accountable.ph/" target="_blank" class="printable">Accountable PH</a>
<li> <a href="https://www.capterra.com/" target="_blank" class="printable">Capterra</a>
<li> <a href="https://www.cloudian.ph" target="_blank" class="printable">Cloudian PH</a>, 
<a href="https://www.acumatica.com/" target="_blank" class="printable">Acumatica</a> ERP
<li> <a href="https://www.qne.com.ph" target="_blank" class="printable">QNE</a> (Phillipines/China?)
<li> <a href="https://human-incubator.com/easy-fis/" target="_blank" class="printable">EasyFIS</a> (Phils)
<li> <a href="https://susan.one/" target="_blank" class="printable">Susan One</a> (Phils)
<li> <a href="https://www.aplos.com" target="_blank" class="printable">Aplos</a> (for churches)
<li> <a href="https://www.acstechnologies.com" target="_blank" class="printable">ACS</a> (for churches)
<li> <a href="https://www.flockbase.com" target="_blank" class="printable">FlockBase</a> (for churches)
<li> <a href="https://www.myob.com/au" target="_blank" class="printable">MYOB</a> (Australia)

<li> <a href="https://outbooks.com.au" target="_blank" class="printable">OutBooks</a> (Australia)

<li> <a href="" target="_blank" class="printable">Sage</a>, PeachTree, Simply Accounting
<li> <a href="https://www.sap.com" target="_blank" class="printable">SAP</a> (Germany)
<li> <a href="https://www.xero.com" target="_blank" class="printable">Xero</a>, <a href="https://spenmo.com" target="_blank" class="printable">Spenmo</a>

<li> <a href="" target="_blank" class="printable">Koinly.io</a> (Crypto)
<li> <a href="https://www.waveapps.com" target="_blank" class="printable">Wave</a> (Personal/SME's)
<li> <a href="https://gnucash.org" target="_blank" class="printable">GNU Cash</a> (Opensource)

<li> <a href="https://www.mseedsystems.com/" target="_blank" class="printable">Mustard Seed</a>, 
<a href="https://www.accountingpro.com.ph/" target="_blank" class="printable">Accounting Pro</a>

<li> <a href="https://peddlr.io" target="_blank" class="printable">Peddlr App (free)</a>


<li> among others ...
</ol>
<p> Under development is a version for personal finance, using a single entry or the cash basis method.  
This is a free to use software and for the support of opensource / public development.  Branding of which will be seperate.

[!]
patamar.com

[/!]
<p>
More features & Modular Support are to be & are being added. Although upscaling this software can be of a challenge, and may not be practically 
possible on the present setup.
<p>
For more information, <strike>kindly use the contact form below</strike> please send a message to JessVillamor@gmail.com.

<div style="padding-top:50px;"></div>
<hr>
Capital Sources:<p>

<a href="https://patamar.com" target="_blank" class="printable">Patamar.com</a>

<a href="https://www.rocket-internet.com" target="_blank" class="printable">Rocket-Internet</a>

[showif "[role]"="author"]
<hr>
Paid something but no invoice? 
Use Disbursement Voucher everytime you pay for something.

<p>
<a href="https://quickbooks.intuit.com/payments/get-paid-on-invoices/generator/" target=_blank class="printable">Intuit Invoice Generator</a>
[/showif]
</div>

</td></tr></table>
<div style="padding-top:50px;"></div>

[!]============content ends===================[/!]

</div>
[/else][/if]
[/hideif]










[showif "[thesite]"="demo"]
<h2>This is a Second Build. A Multi Client Version.</h2>
<ul>
<li> A Voucher system built for churches.</li>
<li> Progressive Web Application</li>
</ul>
[/showif]

[!]
[include [fldr]/inc/_library.txt]
[/!]




</div></center>
</div>





<div class="printthis">

<span class="fa">&#xf071;</span>&nbsp; Printed by: 
[search db=[fldr]/data/uid.db&equiddata=[uid]][founditems]
[capitalize][first_name] [middle_name] [last_name][/capitalize]
[/founditems][/search] 
on [date] @ [time format=%I:%M:%S %p] | 
[search db=[fldr]/tala/[session].dna&neuiddata=[blank]]
[founditems]using [the_os] ([screen]) with IP address: [the_ip]
[/founditems]
[/search]

</div>






<div class="noprint">
[include [fldr]/inc/footer.txt]
</div>
</body>
</html>