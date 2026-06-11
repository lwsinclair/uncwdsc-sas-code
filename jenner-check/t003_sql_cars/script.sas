/* sas-sql/11.06-SQL Demo I.sas
 * PROC SQL on sashelp.cars: WHERE, ORDER BY, GROUP BY, HAVING,
 * summary functions, computed columns, CASE-WHEN, CREATE TABLE/VIEW.
 * Source: michael-suggs/uncwdsc-sas-code
 */

proc sql;
  title 'Query of All Cars';
  select make, model, origin, mpg_city, mpg_highway
    from sashelp.cars
    ;
  title 'Query of those with MPG City 25 or More';
  select make, model, origin, mpg_city, mpg_highway
    from sashelp.cars
    where mpg_city ge 25
    ;
quit;

title;
proc sql;
  select make, model, origin, mpg_city, mpg_highway
    from sashelp.cars
    where mpg_city ge 25
    order by origin, make desc
    ;
quit;

proc sql;
  select mean(mpg_city) as MeanMPG, count(make) as NMake,
         count(cylinders) as NCylinders
  from sashelp.cars
  ;
quit;

proc sql;
  select origin, count(mpg_city) as Count, mean(mpg_city) as AvgMPG
  from sashelp.cars
  where type not in ('Hybrid','Truck')
  group by origin
  having AvgMPG ge 19
  order by origin desc
  ;
quit;

proc sql;
  select origin, mpg_city, mpg_highway, 0.6*mpg_city+0.4*mpg_highway as MPGCombo
  from sashelp.cars
  where origin eq 'Asia' and type eq 'Sedan' and
        0.6*mpg_city+0.4*mpg_highway ge 25
  ;
quit;

proc sql;
  select origin,
         make,
         model,
         case index(model,'4dr')
            when 0 then 'Not'
            else '4dr'
         end
          as ModelType,
         case
            when mpg_city le 15 then 1
            when mpg_city le 20 then 2
            when mpg_city le 25 then 3
            else 4
         end
          as mpgCityLevel,
          mpg_city
  from sashelp.cars
  where calculated mpgCityLevel ge 3
  ;
quit;

proc sql;
  create table work.carsMod as
  select origin,
         make,
         model,
         0.6*mpg_city+0.4*mpg_highway as mpgCombo label='EPA Combined MPG',
         mpg_highway/mpg_city as mpgRatio format=percent9.1
           label='MPG Ratio Highway:City'
  from sashelp.cars
  ;
quit;

proc print data=work.carsMod(obs=10);
run;
