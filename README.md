Movie Ticket Booking Database Management System
CSE312 | Daffodil International University | MySQL Server 8.0.16+ and MySQL Workbench
Run the project
Connect Workbench to a local MySQL server with permission to create a database, tables, a view, a trigger and a procedure. Open each numbered SQL file, in order, and run the whole file using the lightning button. Use an instance where movie_ticket_lab does not exist. Files 01–04 are a one-time setup. File 05 can be repeated. If a setup file fails, inspect the error and the objects already created before retrying.
Five contributions
Member	Branch	File and responsibility
1	part-1	01_schema.sql
2	part-2	02_movies_customers.sql
3	part-3	03_shows_tickets.sql
4	part-4	04_booking.sql
5	part-5	05_reports_demo.sql
Create the GitHub repository with this README on main first. Invite the four other contributors as collaborators. Each person branches from main, uploads only their assigned SQL file at the repository root, commits it, and opens a pull request into main. The group lead reviews and merges the five requests. Download main and test files 01–05 together. For local testing before merging, use the full ZIP.
Booking rules and checks
One room has seats 1–10. One row is one ticket. Each screening has a fixed price. Staff arrange non-overlapping slots. All names and sales are sample data. Show 20 has ten free seats. Q10 should return 1.00 and 2.70 tickets per show; Q11 should return 37 tickets and BDT 8750. File 05 temporarily cancels ticket 1 and reverses the change.
To try the procedure after January 2027, first insert an unused future screening, then use its ID in the commented CALL. In a transaction call twice with the same seat; the second call should report a duplicate. Run ROLLBACK separately afterward. An out-of-range seat or unknown customer should also be rejected for a future show.
Workbench submission items
After setup select Database > Reverse Engineer, choose the local connection and movie_ticket_lab, import all four tables, and finish. Open the EER diagram (or select Model > Create Diagram from Catalog Objects), then File > Save Model As > movie_ticket.mwb. To collect actual output screenshots run Q8, Q10, Q11 and the rollback example separately; capture each query with its Result Grid. Keep the .mwb and screenshots in the submission folder outside this source repository.
