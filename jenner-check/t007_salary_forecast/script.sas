/* Adapted from Extras/2Practice2-3.sas. The SASHELP.HEART split is copied
   unmodified -- SASHELP ships with Jenner. The salary forecast portion
   reads CR.EMPLOYEE_CURRENT via a LIBNAME pointed at the course's local
   library; that table is built inline here with representative values so
   the PROC SORT / PROC MEANS / retain logic below runs unmodified. */

data dead alive(drop=DeathCause AgeAtDeath);
set sashelp.heart;
if Status = "Dead" then output dead;
else if Status = "Alive" then output alive;
drop Status;
run;

data employee_current;
	length Department $20;
	input Department $ Salary;
	datalines;
Sales 52000
Sales 61000
Sales 47000
Logistics 58000
Logistics 62000
Engineering 88000
Engineering 95000
Engineering 101000
Marketing 64000
Marketing 59000
;
run;

proc sort data = employee_current out=employeeCur;
by Department;
run;

proc means data=employee_current noprint;
	var Salary;
	class Department;
	output out=salary sum=TotalSalary;
	ways 1;
	run;

data salary;
set employeeCur(keep=Department Salary);
by Department;
retain TotalSalary;
TotalSalary + Salary;
if last.Department then do;
output;
TotalSalary =0;
end;
drop Salary;
run;

data salaryforecast;
set salary;
Year = 1;
TotalSalary + (TotalSalary*0.03);
output;
Year = 2;
TotalSalary + (TotalSalary*0.03);
output;
Year = 3;
TotalSalary + (TotalSalary*0.03);
output;
format TotalSalary dollar15.;
run;

proc print data=salaryforecast;
run;
