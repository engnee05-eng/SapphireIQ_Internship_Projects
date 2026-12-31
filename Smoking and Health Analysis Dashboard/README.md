# Smoking and health in the patient sample

The CSV contains 10,000 unique patient IDs. Of these, 3,015 are current smokers, 2,722 are former smokers and 4,263 have never smoked. I used **Current Smoker** for both smoking cards so their averages describe the same group.

| Card with all slicers cleared | Calculation | Expected value |
|---|---|---:|
| Patients | Distinct patient IDs | 10,000 |
| Current smokers | Distinct IDs with current status | 3,015 |
| Cigarettes per day | Mean among current smokers | 17.11 |
| Years smoking | Mean among current smokers | 17.67 |

Averaging cigarettes across all patients gave 5.16 because former and never smokers have zero daily cigarettes in this file. The average among current smokers is more than three times as high. Former smokers have past exposure, so the years card describes current smokers only. The general health cards describe the patients selected by the page filters.

## Does the region with most current smokers also have the highest share?

| Region | Current smokers | All patients | Current share |
|---|---:|---:|---:|
| Central | 518 | 1,609 | 32.19% |
| East | 531 | 1,746 | 30.41% |
| North | 721 | 2,400 | 30.04% |
| South | 573 | 1,971 | 29.07% |
| West | 672 | 2,274 | 29.55% |

North has the most current smokers, while Central has the highest share. North could need more appointments if everyone in this sample were invited. Central has the highest proportion to contact within its own group. These patient records cannot establish regional population rates or the cause of any condition.

The comparison charts show the share of each smoking status within a group. Clear the smoking status slicer to keep all statuses in the denominator. Selecting only one status makes its visible share 100%. The time chart and detail tables retain counts to show sample size. The exposure chart averages the existing exposure field among current smokers.

Run `python check_rates.py` in this folder to reproduce the card and regional figures directly from the CSV. The report uses visual filters and percentage charts, leaving the original embedded model intact. Check the two pages in Power BI Desktop before publishing.
