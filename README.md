# SapphireIQ internship projects

## What I found

| Project | Question | Result |
|---|---|---|
| [BlinkIT grocery sales](BlinkIT%20Grocery/BlinkIT_Grocery_Sales_Analysis.ipynb) | Which locations performed best? | Tier 3 led in total sales, but it had four outlets. Tier 2 led per outlet at 131,050.22 across three stores. |
| [E-commerce purchase prediction](E-Commerce%20Customer%20Purchase/Ecommerce.ipynb) | Can I find more customers who may leave without buying? | Class weighting caught 479 of 704 non-buyers instead of 277. Accuracy fell from 70.25% to 67.00%, still above the 64.80% baseline. I would test low-cost reminders because more buyers were flagged too. |
| [World population in SQL](Global%20Population%20Geographic%20Insights%20SQL/README.md) | Where did most people live in this sample? | Asia accounted for 60.95% of the historical population. Counting countries alone would make Africa look largest. |
| [Smoking and health in Power BI](Smoking%20and%20Health%20Analysis%20Dashboard/README.md) | How does the comparison change when I use rates? | North had the most current smokers, but Central had the highest share at 32.19% of its patients. |
| [Amazon India orders in Excel](Amazon%20Sales%20Data%20India/README.md) | How much order value was delivered? | Of 10,000 orders, 8,147 were delivered. Counting every order as delivered would overstate that value by ₹29.90 million. |

## Repeating the analysis

Open each notebook in Jupyter from its own folder with the data file beside it. Run the cells from top to bottom with pandas, NumPy, seaborn, openpyxl, Matplotlib, SciPy and scikit-learn installed. The saved outputs include the charts and model comparisons.

The other three folders include the SQL results, expected dashboard values and steps for checking the Excel filters. The SQL project links to the sample database used for the tables.
