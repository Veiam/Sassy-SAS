/* Adapted from PT2/p203p01.sas (Lesson 3, Practice 1).
   Original reads PG2.NP_LODGING via a LIBNAME pointed at the course's
   local library; here the same table is built inline with representative
   values so the PROC PRINT and DATA step below run unmodified. */

data np_lodging;
	length Park $30;
	input Park $ CL2010 CL2011 CL2012 CL2013 CL2014 CL2015 CL2016 CL2017;
	datalines;
Denali 1200 1400 1600 1800 2000 2100 2300 2500
Zion 800 900 1100 1200 1300 1500 1700 1900
Arches 300 350 380 420 460 500 540 600
DevilsTower 0 0 0 0 0 0 0 0
Acadia 900 1000 1050 1100 1150 1250 1300 1400
Yosemite 600 700 750 820 900 980 1050 1100
Everglades 200 220 250 270 300 320 350 380
BryceCanyon 500 520 560 600 650 700 760 820
;
run;

proc print data=np_lodging(obs=10);
	where CL2010>0;
run;

data stays;
	set np_lodging;
	*Add assignment statements;
	Stay1 = largest(1, of CL2010-CL2017);
	Stay2 = largest(2, of CL2010-CL2017);
	Stay3 = largest(3, of CL2010-CL2017);
	StayAvg = round(mean(of CL:));
	if StayAvg > 0 then output;
	format Stay: comma11.;
	keep Park Stay:;
run;

proc print data=stays noobs;
run;
