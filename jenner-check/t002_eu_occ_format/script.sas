/* Adapted from PT1/p104p01.sas (Lesson 4, Practice 1).
   Original reads PG1.EU_OCC via a LIBNAME pointed at the course's local
   library; here the same table is built inline with representative
   values so the DATA step below runs unmodified. */

data eu_occ;
	length YearMon $7 Geo $20;
	input YearMon $ Geo $ Hotel ShortStay Camp;
	datalines;
2015M06 France 812340 92110 41200
2015M12 Germany 640210 71230 12100
2016M01 France 540120 61230 8900
2016M02 Germany 512300 58120 7600
2016M06 Spain 980210 145200 61200
2016M07 Italy 870210 132100 72300
2016M08 France 910230 140120 68900
2016M09 Germany 710230 98120 32100
2016M12 Spain 420120 45230 9800
2017M01 France 530210 60120 8700
2017M06 Italy 890230 138200 70100
;
run;

data  EU_OCC2016;
	set  EU_OCC;
	where YearMon like '2016%';
	format hotel shortstay camp comma17.;
	drop Geo;
run;

proc print data =eu_occ2016;
run;
