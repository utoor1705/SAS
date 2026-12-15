data Data_set;
	infile datalines;
	input @1 DateOfQuake yymmdd8.                        /* Format utilized */
       @10 Time time8.                                   /* Format utilized */
       @20 v3 $6.                                        /* To make things easier, variables are utilized this way */
       @27 v4 $7.
       @36 v5 $4.
       @41 v6 $5.
       @47 v7 $1.
       @50 Locations & $28.;


	   Prev_date=lag(DateOfQuake);                         /*Lag rule utilized */
	   Years=intck('year', Prev_date, DateOfQuake, 'continuous' );       /*I calculated for years, months and days since I had no instruction which to get */
	   Months=intck('month', Prev_date, DateOfQuake , 'continuous');
	   Day=intck('day', Prev_date, DateOfQuake, 'continuous');

	   format DateOfQuake Prev_date yymmdd8. Time time8.;                 /*Formatting*/
datalines;
99/01/05 12:34:56  ABC123 1234567  1.1  2.2   X  Southern California
99/03/17 03:10:00  DEF456 7654321  3.4  5.5   Y  Northern Chile
00/07/21 23:59:59  GHI789 1112223  2.2  7.7   Z  Central Italy
01/02/28 06:00:30  JKL012 4445556  9.9  8.8   W  Hokkaido Japan
;
run;

proc print data=Data_set (Obs=10);
run;
