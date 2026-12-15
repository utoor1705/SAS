data Data_set;
 infile datalines dlm='09'x;      /*Tab-delimited file*/
 input Stock_Symbol $ Price NumOfShares;
 Value = round(Price*NumOfShares);                   /*I rounded the numbers*/
datalines;
IBM	95.5	100
MSFT	160.25	250
AAPL	210.1	75
KO	52.4	300
;
run;

proc print data = Data_set NOOBS;
title 'Table for Question1';                     /*Title put here*/

proc means data = Data_set MEAN;                /*Since only average number was required*/
title 'Mean Table' ;
var Price NumOfShares ;
run;
