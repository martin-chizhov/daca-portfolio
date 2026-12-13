## Project Overview

The main goal was to improve data accuracy and consistency while keeping a clear record of the cleaning process.

## What I Found

During the data quality investigation, I identified the following issues:

- **Missing customer emails:** 380 customer records had a NULL value in the `email` column.
- **Inconsistent city names:** Some city values contained inconsistent formatting.

These issues could affect sales reporting and customer analysis

## What AI Did

I used NotebookLM as a learning tool. It helped me:

- Understand SQL data-cleaning concepts.
- Explain queries using `GROUP BY`, `HAVING` and `ROW_NUMBER()`.
- Understand how to identify NULL values.

## What I Did

I worked with the database and performed the following tasks:

- Investigated data quality issues in the UrbanStyle database.
- Created test copies before making changes to the original data.
- Identified duplicate sales records and worked on removing duplicates while keeping one record per invoice.
- Investigated missing customer emails and kept unknown values as NULL instead of inventing information.
- Standardised city names using SQL string functions.
- Verified the results after cleaning.

## Key Learnings

- Why data quality is important before performing analysis.
- How to identify duplicate records using SQL.
- How to work with NULL values.
- How to validate dates and standardise text values.
- Why it is important to test changes before modifying production data.

## Conclusion

I followed the principle:

**Test → Verify → Log → Commit**

The result is a more consistent and reliable dataset for further analysis.
