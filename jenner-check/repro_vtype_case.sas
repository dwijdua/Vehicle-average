/* Simulated rows: the VClass values found in vehicles.csv, with row counts
   scaled down to stay under 100 rows. Same Vtype chain as Final_DWIJDUA_DATAPREP.sas,
   first as written, then with FIND(...,'i'). */
data vclass_sample;
  length Vclass $40;
  infile datalines dlm='|';
  input Vclass $ n;
  do i = 1 to n; output; end;
  drop i n;
datalines;
Compact Cars|14
Subcompact Cars|12
Midsize Cars|12
Large Cars|5
Standard Pickup Trucks|5
Two Seaters|5
Sport Utility Vehicle - 4WD|5
Small Station Wagons|4
Minicompact Cars|3
Special Purpose Vehicles|3
Vans|3
Small Pickup Trucks|3
Small Sport Utility Vehicle 4WD|3
Minivan - 2WD|1
Midsize Station Wagons|1
;
run;

data original;
  set vclass_sample;
  if find(Vclass, "Mini") then Vtype=1;
  else if find(Vclass, "Vans") then Vtype=2;
  else if find(Vclass, "Mid") then Vtype=3;
  else if find(Vclass, "small") or find(Vclass, "Compact") or find(Vclass, "two") then Vtype=4;
  else if find(Vclass, "Standard") then Vtype=5;
  else if find(Vclass, "Sport") then Vtype=6;
  else if find(Vclass, "Special") then Vtype=7;
  else Vtype=8;
run;

data fixed;
  set vclass_sample;
  if find(Vclass, "Mini", "i") then Vtype=1;
  else if find(Vclass, "Vans", "i") then Vtype=2;
  else if find(Vclass, "Mid", "i") then Vtype=3;
  else if find(Vclass, "small", "i") or find(Vclass, "Compact", "i") or find(Vclass, "two", "i") then Vtype=4;
  else if find(Vclass, "Standard", "i") then Vtype=5;
  else if find(Vclass, "Sport", "i") then Vtype=6;
  else if find(Vclass, "Special", "i") then Vtype=7;
  else Vtype=8;
run;

title "As written";
proc freq data=original; tables Vclass*Vtype / nocol norow nopercent; run;
proc freq data=original; tables Vtype / nocum; run;
title "With FIND(..., 'i')";
proc freq data=fixed; tables Vclass*Vtype / nocol norow nopercent; run;
proc freq data=fixed; tables Vtype / nocum; run;
