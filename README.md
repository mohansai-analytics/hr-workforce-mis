# Workforce and payroll

## 2025 operating review

[Interactive Excel dashboard](Executive.xlsx) · [Power BI source and DAX tests](Management_PBIP.zip) · [Validation](Dashboard_QA.md) · [Results](Reconciled.csv) · [Defect register](Dashboard_Defects.csv)

Choose a scope in B2 to compare 2025 with 2024. Breakdown compares all groups. The operating data are synthetic. External US benchmarks appear separately in Review.xlsx and on the benchmark report page.

![Executive workbook rendered with LibreOffice](Executive.png)

The revised Power BI source compares Hires vs Exits by month and shows Exits by team. Extract the full archive and open Management/Sales.pbip. The existing PowerBI folder preserves the earlier version. Native desktop testing and PBIX export are pending.


In 2026-10, net flow reached 163.00 thousand events, compared with 55.00 a year earlier. This US benchmark is separate from the synthetic operating case in INR.

![Excel dashboard](Excel.png)

## Management question

Hires less separations measures worker flows. Quits and layoffs are components of separations. The survey cannot identify employee tenure or company headcount. Compare openings and voluntary departures before changing hiring targets. A national flow is a context signal only.

## Operating case

Sales in 2024-01 recorded the highest exit count at 4.00. Ties show the first occurrence. Reconcile beginning headcount plus hires less exits against closing headcount. Exits occur at month end. Paid leave is separate from absence. New hires start five workdays later. Payroll excludes unpaid absences.

[Operating dashboard](Operations.xlsx) · [Benchmark workbook](Review.xlsx) · [Management report](Management.pdf) · [Operating PDF](Business_Analysis/Operations.pdf)

![Simulated operating dashboard](Operations.png)

## Explore the files

| Work area | Direct links |
|---|---|
| Public benchmark | [Original data](Raw_Data) · [Cleaned tables](Cleaned_Data) · [Sources and licensing](Documentation/Sources.md) |
| Simulated operations | [Events](Synthetic/Events.csv) · [Monthly summary](Synthetic/Monthly.csv) · [Power Query](Synthetic/Import.pq) |
| PostgreSQL | [Schema and imports](Database) · [Analysis and checks](SQL_Queries) · [Executed results](Query_Results) |
| Evidence | [Quality checks](Data_Quality_Report/Checks.md) · [Management findings](Business_Analysis/Review.md) · [Architecture, KPIs, dictionary and reproduction](Documentation/Guide.md) |
| Power BI | [Source project](PowerBI) · [Measures](PowerBI/Measures.md) · [Model](PowerBI/Sales.SemanticModel/model.bim) |

Select the reporting group in B3 and year in D3 of Operations. The US data and simulated Indian operations use separate calculations. The screenshots show Excel. Power BI Desktop testing, DAX execution and PBIX export remain outstanding.

Use Code → Download ZIP to obtain the current repository, including the complete PBIP folder. The [original backup](HR_MIS.zip) and [archive hashes](SHA256SUMS.txt) preserve the previous snapshot. [Current checksums](Current_SHA256.txt) cover the live deliverables excluding the checksum file and publication automation.
