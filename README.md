# Employee leave management · MySQL

A two-person project exploring how managers review leave requests and how employees can track decisions. My work included the relational schema, joins and reporting views.

- [Original SQL exercise](sql_team_project_1.sql) covers employees, managers, departments, leave types and requests.
- [Audit extension](leave-audit.sql) adds two tables and two triggers. One records new requests. The other saves old and new status values when a decision changes.

Use a disposable MySQL database with case-insensitive table names. Run the original schema and sample data first. Run the extension once from a client that supports DELIMITER, such as MySQL Workbench. The extension calls Get_Approved_Leave_Days for employee 101. To test both triggers, insert a new request with an unused ID, then change its status and inspect Leave_Request_Log and Leave_Status_History. Existing rows are not backfilled.
