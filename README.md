# Workforce and payroll

In 2026-10, net flow reached 163.00 thousand events, compared with 55.00 a year earlier. This US benchmark is separate from the synthetic operating case in INR.

![Excel dashboard](Excel.png)

## Management question

Hires less separations measures worker flows. Quits and layoffs are components of separations. The survey cannot identify employee tenure or company headcount. Compare openings and voluntary departures before changing hiring targets. A national flow is a context signal only.

## Operating case

Sales in 2024-01 recorded the highest exit count at 4.00. Ties show the first occurrence. Reconcile beginning headcount plus hires less exits against closing headcount. Exits occur at month end. Paid leave is separate from absence. New hires start five workdays later. Payroll excludes unpaid absences.


## Downloads

[Project ZIP](HR_MIS.zip) · [Benchmark workbook](Review.xlsx) · [Management PDF](Management.pdf) · [File list and SHA-256 checksums](SHA256SUMS.txt)

Extract the ZIP before opening the files. The file list uses paths inside the archive. It includes the original public extracts, cleaned tables, SQL scripts and exported results. The Synthetic folder holds a separate simulated case. Public and simulated records are never joined.

[Simulated operations workbook](Operations.xlsx)

![Simulated operations dashboard](Operations.png)

Power BI sources are provided as PBIP projects inside the ZIP. Power BI Desktop testing and PBIX export remain outstanding. The images above show spreadsheet dashboards.

# Workforce flows

US Bureau of Labor Statistics via FRED, Federal Reserve Bank of St. Louis. Retrieved 23 December 2026. Public domain, citation requested. The CSV files in Raw_Data retain the downloaded bytes. Seasonally adjusted nonfarm flows. Data can be revised.

* a = [Hires](https://fred.stlouisfed.org/series/JTSHIL), thousand events. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=JTSHIL)
* b = [Separations](https://fred.stlouisfed.org/series/JTSTSL), thousand events. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=JTSTSL)
* c = [Quits](https://fred.stlouisfed.org/series/JTSQUL), thousand events. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=JTSQUL)
* d = [Layoffs](https://fred.stlouisfed.org/series/JTSLDL), thousand events. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=JTSLDL)

One observation per period start and series. The series table defines units and labels. The performance table pivots observations by exact period. The indicator is a-b. Raw files are independent of the synthetic operating example.
