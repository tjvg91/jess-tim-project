function buildCal(m, y, cM, cH, cDW, cD, brdr){
    var mn=['January','February','March','April','May','June','July','August','September','October','November','December'];
    var dim=[31,0,31,30,31,30,31,31,30,31,30,31];

    var oD = new Date(y, m-1, 1); //DD replaced line to fix date bug when current day is 31st
    oD.od=oD.getDay()+1; //DD replaced line to fix date bug when current day is 31st

    var todaydate=new Date() //DD added
    var scanfortoday=(y==todaydate.getFullYear() && m==todaydate.getMonth()+1)? todaydate.getDate() : 0 //DD added

    dim[1]=(((oD.getFullYear()%100!=0)&&(oD.getFullYear()%4==0))||(oD.getFullYear()%400==0))?29:28;
    var t='<div class="'+cM+'"><table class="'+cM+'" cols="7" cellpadding="0" border="'+brdr+'" cellspacing="0"><tr align="center">';

    // Modified line: Insert navigation buttons directly into the header row
    t+='<td colspan="7" align="center" class="'+cH+'"><table width=100% cellpadding=0 cellspacing=0 border=0><tr><td align=left>';
    t+='<button type="button" id="prevMonth" style="background: none; border: none; font-size: 1.2em; cursor: pointer; color: inherit; padding: 0 5px;">&lt;</button>'; // Previous button
    t+='</td><td align=center>';
    t+= mn[m-1] + ' - ' + y; // Month and year title
    t+='</td><td align=right>';
    t+='<button type="button" id="nextMonth" style="background: none; border: none; font-size: 1.2em; cursor: pointer; color: inherit; padding: 0 5px;">&gt;</button>'; // Next button
    t+='</td></tr></table></td></tr><tr align="center">';

    for(s=0;s<7;s++)t+='<td class="'+cDW+'">'+"SMTWTFS".substr(s,1)+'</td>';
    t+='</tr><tr align="center">';
    for(i=1;i<=42;i++){
        var x=((i-oD.od>=0)&&(i-oD.od<dim[m-1]))? i-oD.od+1 : '&nbsp;';
        if (x==scanfortoday) //DD added
        x='<span id="today">'+x+'</span>' //DD added
        t+='<td class="'+cD+'">'+x+'</td>';
        if(((i)%7==0)&&(i<36))t+='</tr><tr align="center">';
    }
    return t+='</tr></table></div>';
}