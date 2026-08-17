/* Adapted from PT2/p204p01.sas (Lesson 4, Practice 1).
   Original reads PG2.NP_SUMMARY via a LIBNAME pointed at the course's
   local library; here the same table is built inline with representative
   values so the PROC FORMAT and PROC FREQ below run unmodified. */

data np_summary;
	length Reg $2;
	input Reg $;
	datalines;
IM
IM
PW
PW
PW
SE
SE
AK
MW
NC
IM
NE
;
run;

proc format;
	value $HIGHREG 'IM' = 'Intermountain'
					'PW' = 'Pacific West'
					'SE' = 'Southeast'
					other = 'All Other Regions';
run;

title 'High Frequency Regions';
proc freq data=np_summary order=freq;
    tables Reg;
    label Reg='Region';
	format Reg $HIGHREG.;
run;
title;
