## Copies
There are 5,116 rows that are copies (duplicates) in the sales table, which are identified by matching invoice_id values.
## Missing values
380 customer records currently have no email address (NULL). In case for any upcoming marketing campaigns, this means email outreach cannot reach these 380 customers.
## Spelling and dates
City names contain inconsistent formatting such as "tallinn", "Tallinn" and " Tallinn", which causes SQL to count 3 spellings for 1 real city, while 50 sale dates are wrong because they are set in the future past CURRENT_DATE.
## Recommendation: 
Removing duplicate sales records should be fixed first because duplicate rows severely inflate revenue totals and distort financial figures.
