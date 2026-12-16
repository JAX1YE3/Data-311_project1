# Campus Waste Audit Data System

**Ryan · Joey · Katayoon · Justin**

A data system for Cal Poly Humboldt to record waste audits, track how much waste goes to landfill, recycling and compost, and test whether interventions (new bins, signage, worm composting) change those amounts.

| Role | Member |
|---|---|
| Project Manager | Ryan |
| Technical Lead | Joey |
| Quality Assurance | Katayoon |
| Domain Expert | Justin | 


## Repository map

```
.
├── README.md
├── report/
│   ├── waste_audit_report.qmd    Quarto source of the final report
│   └── waste_audit_report.docx   Rendered client report (Word)
├── data/
│   ├── landfill_recyc_comp_audit.xlsx   2 real audits + 100 synthetic records (sheet: Audit_Records)
├── database/
│   ├── Waste_Audits.sql          Creates the tables (schema)
│   ├── Waste_Insertion.sql       Inserts real and sample synthetic records
│   └── Waste_Query.sql           Example summary and data-check queries
├── spreadsheet/
│   └── spreadsheet_prototype.xlsx
├── analysis/
│   ├── sample_size_calculation.ipynb   Power simulation for audit size
│   └── synthetic_data_py.py      Generates the 100 synthetic records
├── metrics/
│   ├── environmental_metric.md   Compost diversion rate
│   └── financial_metric.md
├── special_focus/
│   └── special_focus_deliverable.pdf
└── images/                       Audit photos used in the report
    ├── waste_audit_1.jpeg        Field sheet, Library landfill audit A
    └── waste_audit_2.jpeg        Field sheet, Library landfill audit B
```

> **Real vs. synthetic data:** only the 2 records marked `Real Data` come from actual campus audits (Library, field sheets in `images/`). All records marked `Synthetic Data` / `Synthetic` were generated to test the systems and are not real observations.

## How to use / reproduce

**Spreadsheet prototype** — open `spreadsheet/spreadsheet_prototype.xlsx` in Excel or Google Sheets. Enter new audits on the data-entry sheet; the summary and metric sheets update automatically.

**Relational database (SQLite):** run the three files in order from the main folder:
```bash
sqlite3 waste_audit.db < database/Waste_Audits.sql
sqlite3 waste_audit.db < database/Waste_Insertion.sql
sqlite3 waste_audit.db < database/Waste_Query.sql
```
No installation of a database server is needed; [DB Browser for SQLite](https://sqlitebrowser.org/) also works (open `waste_audit.db`, then run each file under *Execute SQL*). The queries show each audit's weights and diversion rate, a real-vs-synthetic comparison, a building summary for real audits, and a check that flags audits whose volume percentages don't add up to 100%.

**Synthetic data:**
```bash
pip install numpy pandas
python analysis/synthetic_data_py.py
```
Uses a fixed random seed (42), so it produces the same 100 records every time and saves them to `synthetic_audit_data.csv`. These records are already included in `data/landfill_recyc_comp_audit.xlsx`.

**Sample-size simulation:**
```bash
pip install -r analysis/requirements.txt    # numpy, scipy, jupyter
jupyter notebook analysis/sample_size_calculation.ipynb
```
Run all cells. The notebook simulates how many audits are needed to detect a 20-percentage-point change (e.g., 50% → 30%) with α = 0.05 and 80% power.

**Report:**
```bash
quarto render report/waste_audit_report.qmd   # produces HTML and DOCX
```
Requires [Quarto](https://quarto.org/docs/get-started/) and Python with `numpy pandas scipy matplotlib openpyxl jupyter`. The report reads `data/landfill_recyc_comp_audit.xlsx`, so render it from inside the repository.

## Metrics

- **Environmental — compost diversion rate:** compost weight ÷ (compost weight + landfill weight), in lb. Higher is better.
- **Financial:** see [`metrics/financial_metric.md`](metrics/financial_metric.md).
