# Campus Waste Audit Data System

**Ryan · Joey · Katayoon · Justin**

A data system for Cal Poly Humboldt to record waste audits, track how much waste goes to landfill, recycling and compost, and test whether interventions (new bins, signage, worm composting) change those amounts.

| Role | Member | Accountable for |
|---|---|---|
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
│   └── waste_audit_report.html   Rendered client report
├── data/
│   ├── landfill_recyc_comp_audit.xlsx
├── spreadsheet/
│   └── spreadsheet_prototype.xlsx
├── analysis/
│   └── sample_size_calculation.ipynb   Power simulation for audit size
├── metrics/
│   ├── environmental_metric.md   Compost diversion rate
│   └── financial_metric.md
├── special_focus/
│   └── special_focus_deliverable.pdf
└── images/                       Audit photos used in the report
```

## How to use / reproduce

**Spreadsheet prototype** — open `spreadsheet/spreadsheet_prototype.xlsx` in Excel or Google Sheets. Enter new audits on the data-entry sheet; the summary and metric sheets update automatically.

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

## Metrics

- **Environmental — compost diversion rate:** compost weight ÷ (compost weight + landfill weight), in lb. Higher is better.
- **Financial:** see [`metrics/financial_metric.md`](metrics/financial_metric.md).
