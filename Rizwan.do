*Declare data to be panel data
encode country, gen(id)
xtset id year, yearly


**Discriptive Statistics and correlation are done by eviews

*correlation matrix or covariance matrix
correlate logTREEC logGFFDI MAFDI logPDEBT logGDPPC POPG PS
*Collinearity Diagnostics
collin fdi gdppc ge pa ps rq cc
*serial Correlation
xtserial fdi gdppc ge pa ps rq cc

*Cointegration Tests
*Kao test for cointegration
xtcointtest kao fdi gdppc ge cc ps rq pa covid19
*Pedroni test for cointegration
xtcointtest pedroni fdi gdppc ge cc ps rq pa covid19

*Main Estimation

* Pooled OLS
reg fdi gdppc ge pa ps rq cc covid19
est store pols

* Fixed Effects
xtreg fdi gdppc ge pa ps rq cc covid19, fe 
est store fe

* Random Effects
xtreg fdi gdppc ge pa ps rq cc covid19, re 
est store re

hausman fe re
* Compare results
esttab pols fe re, se star(* 0.1 ** 0.05 *** 0.01) compress


*GMM estimation result
xtabond2 fdi l.fdi gdppc ge pa ps rq cc covid19, gmm(gdp, collapse lag(2 5)) iv(gdppc ge pa ps rq cc covid19)  small 




