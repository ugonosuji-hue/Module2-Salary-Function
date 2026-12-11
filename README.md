# Module 2 Assignment: Salary Function

**Name:** Ugochukwu Osuji  
**Course:** BAN6010, Module 2 Assignment  
**Date:** December 2026

This project has a Python notebook that looks up an employee in the San Francisco salary data and exports their details to a zipped **Employee Profile** folder. It also has an R script that unzips that folder and displays the data.

## Dataset
San Francisco employee salaries, 2011–2018 (Kaggle dataset "2011-2018 Salaries for San Francisco", file `Total.csv`). It has 312,882 rows and these 9 columns:
`EmployeeName, JobTitle, BasePay, OvertimePay, OtherPay, Benefits, TotalPay, TotalPayBenefits, Year`.

Download `Total.csv` from https://www.kaggle.com/datasets/mojtaba142/20112018-salaries-for-san-francisco (a free Kaggle sign-in is required) and put it in this folder next to the notebook. If you save it under another name, change `DATA_FILE` in the first code cell.

## Files
| File | Purpose |
|---|---|
| `Salary_Function.ipynb` | Python notebook for tasks 1–5 |
| `display_employee.R` | R script for task 6 |
| `README.md` | These instructions |

## Requirements
- Python 3 with Jupyter and pandas: `pip install notebook pandas`
- R (base R only)

## How to use

### Python
1. Open the notebook: `jupyter notebook Salary_Function.ipynb`
2. Run all cells (**Kernel → Restart & Run All**).
3. To look up or export another employee:
   ```python
   get_employee_details("Gary Jimenez")   # ignores capitals and extra spaces
   export_employee("Gary Jimenez")        # creates "Employee Profile.zip"
   ```

### R
From the project folder run `Rscript display_employee.R`. In RStudio, run `setwd()` to point at the project folder, then `source("display_employee.R")`.
The script unzips `Employee Profile.zip` into `unzipped/` and prints the employee's data.

## How each task is covered
1. **Import data**: the notebook reads the CSV with pandas and converts pay values stored as text (for example "Not Provided") to numbers.
2. **Employee function**: `get_employee_details(name)` returns all of that employee's yearly records.
3. **Dictionary**: `employee_dict` maps each employee name to a list of that employee's records.
4. **Error handling**: the code handles a missing file, missing columns, empty or invalid names, unknown employees and file-write errors. The R script uses `tryCatch()`.
5. **Export**: `export_employee(name)` writes the CSV into the `Employee Profile` folder and zips it.
6. **R**: `display_employee.R` uses `unzip()` and `read.csv()`.

## Avoiding duplicates
- Duplicate rows are removed when the data loads.
- Each employee appears once in the dictionary. Name matching ignores capitals and extra spaces.
- Exporting again overwrites the existing zip instead of creating a new copy.
