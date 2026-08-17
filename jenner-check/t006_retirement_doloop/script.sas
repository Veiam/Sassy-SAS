/* Copied unmodified from PT2/p206p01.sas (Lesson 6, Practice 1).
   Self-contained -- no external library, no substitution required. */

data retirement;
	do Year = 1 to 6;
       Invest+10000;
	   do Quarter = 1 to 4;
		Invest = sum(Invest+(Invest*.075/4));
		end;
	   output;
	end;
	drop Quarter;
run;

title1 'Retirement Account Balance per Year';
proc print data=retirement noobs;
    format Invest dollar12.2;
run;
title;
