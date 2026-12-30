/* Simulated rows with the same variable names as the Ames data.
   MSSubClass is a building-class code (20, 30, 60, ...), not a quantity. */
data ames;
  call streaminit(2024);
  do i = 1 to 90;
    k = mod(i, 6) + 1;
    if k = 1 then MSSubClass = 20;
    else if k = 2 then MSSubClass = 30;
    else if k = 3 then MSSubClass = 60;
    else if k = 4 then MSSubClass = 120;
    else if k = 5 then MSSubClass = 160;
    else MSSubClass = 190;
    OverallQual = 3 + floor(rand('uniform') * 6);
    effect = 0;
    if MSSubClass = 20 then effect = 0.10;
    if MSSubClass = 30 then effect = -0.25;
    if MSSubClass = 60 then effect = 0.30;
    if MSSubClass = 120 then effect = 0.20;
    if MSSubClass = 160 then effect = -0.20;
    if MSSubClass = 190 then effect = -0.30;
    lSalePrice = 10.5 + 0.12 * OverallQual + effect + rand('normal') * 0.05;
    output;
  end;
  keep MSSubClass OverallQual lSalePrice;
run;

title 'As written: MSSubClass fitted as a number';
proc glmselect data=ames seed=1;
  model lSalePrice = MSSubClass OverallQual / selection=forward(choose=CV stop=CV) cvmethod=split(10);
run;

title 'MSSubClass in CLASS: one level per building class';
proc glmselect data=ames seed=1;
  class MSSubClass;
  model lSalePrice = MSSubClass OverallQual / selection=forward(choose=CV stop=CV) cvmethod=split(10);
run;
