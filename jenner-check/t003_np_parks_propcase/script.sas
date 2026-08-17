/* Adapted from PT2/p201p01.sas (Lesson 1, Practice 1).
   Original reads PG2.NP_FINAL via a LIBNAME pointed at the course's local
   library; here the same table is built inline with representative
   values so the DATA step below runs unmodified. */

data np_final;
	length Region $20 Type $20 ParkName $30;
	input Region $ Type $ ParkName $ DayVisits Campers OtherLodging Acres;
	datalines;
Alaska PARK Denali 18452 2100 640 4740912
Intermountain PARK Zion 45210 3200 1980 148733
Intermountain PARK Arches 22110 1800 910 76679
Midwest MONUMENT DevilsTower 5310 400 140 1347
Northeast PARK Acadia 31200 2600 1200 49075
PacificWest PARK Yosemite 52100 4300 2120 761747
Southeast PARK Everglades 21200 1100 620 1508538
Intermountain PARK BryceCanyon 30100 2100 900 35835
;
run;

data np_parks;
	set np_final;
	where Type="PARK";
	Type=propcase(Type);
	AvgMonthlyVisitors=sum(DayVisits,Campers,OtherLodging)/12;
	format AvgMonthlyVisitors Acres comma10.;
	keep Region ParkName AvgMonthlyVisitors Acres;
run;

proc print data=np_parks noobs;
run;
