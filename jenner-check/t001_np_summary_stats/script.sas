/* Adapted from PT1/p103p01.sas (Lesson 2, Practice 1).
   Original reads PG1.NP_SUMMARY via a LIBNAME pointed at the course's
   local library; here the same table is built inline with representative
   values so the PROC steps below run unmodified. */

data np_summary;
	length Reg $2 Type $20 ParkName $20;
	input Reg $ Type $ ParkName $ DayVisits TentCampers RVCampers;
	datalines;
AK Park Denali 18452 210 340
AK Monument CapeKrusenstern 940 12 0
IM Park Zion 45210 620 980
IM Park Arches 22110 340 410
MW Park Badlands 9870 180 260
MW Monument DevilsTower 5310 90 140
NE Park Acadia 31200 540 700
NE Seashore CapeCod 27800 410 630
NC Park RockCreek 15200 60 40
PW Park Yosemite 52100 890 1120
PW Park Olympic 19870 300 260
SE Park Everglades 21200 150 320
SE Preserve BigCypress 8900 40 60
IM park BryceCanyon 30100 410 500
MW River Niobrara 4200 70 90
;
run;

/* List 20 obesrvations for NP_Sumamry */
proc print data= NP_SUMMARY (obs=20);
	var REG TYPE PARKNAME DAYVISITS TENTCAMPERS RVCAMPERS;
run;

/* Get means for DayVisits TentCampers RvCampers */
PROC MEANS DATA = NP_SUMMARY;
	VAR DAYVISITS TENTCAMPERS RVCAMPERS;
run;

/* Find extreme(variations) for DayVisits TentCampers RVCampers */
proc univariate data = np_summary;
	var dayvisits tentcampers rvcampers;
run;

/* Get frequency of Reg and Type */
proc freq data = np_summary;
	tables Reg Type;
run;
