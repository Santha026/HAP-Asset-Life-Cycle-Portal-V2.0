# MASTER DEVELOPMENT INSTRUCTION
## HAP HD Fresh Asset Portal – Production Application

### 1. Developer responsibility

Act as a senior full-stack software developer, Supabase PostgreSQL database architect, UI/UX designer, Excel data processing specialist and software quality assurance engineer.

Review the existing production application completely before making any changes.

Do not create a demonstration application. Do not replace the existing production login, Supabase connection, database, role permissions or working business functions.

Modify the existing application and provide a complete deployment-ready package.

### 2. Application objective

Develop a secure, centralized, realtime HD Asset and Freezer Balance Management Portal for Admin and Sales Team users.

The system must combine HD master, asset details, HD-wise CFA and sales hierarchy mapping, and CFA in-hand stock using relational database and Power Query-style aggregation principles.

### 3. Technology

Use the existing HTML, CSS and JavaScript frontend with Supabase Auth, PostgreSQL, Row Level Security, Realtime subscriptions and backend bulk-import procedures.

Maintain GitHub Pages deployment compatibility and support Microsoft Edge and Google Chrome.

### 4. Branding and design

Application name: HAP HD Fresh Asset Portal.

Display Arokya, Hatsun and HAP Daily branding.

Use Design A – Modern Enterprise Dashboard with an expanded, collapsible left sidebar.

Use the following colors:

- Sidebar: #0B132B
- Primary: #1C4ED8
- Accent: #5BC0EB
- Background: #F4F7FC
- Surface: #FFFFFF
- Text: #1E293B
- Border: #E2E8F0
- Success: #16A34A
- Warning: #D97706
- Danger: #DC2626

Include dark/light themes, logged-in user identity, role identification, responsive tables, active menu highlights and copyright footer.

### 5. User roles

Admin can upload masters, view all HD details, view capacity summaries, view asset tags, approve or reject requests, allocate FIFO assets, download allocation history and view negative HD balances.

Sales Team can search every HD Code, view HD balances, complete details, capacity summaries, asset tags, assigned CFA stock, submit cooler requests, view My Requests, view approved quantities and negative HD balances.

Sales Team must not upload or edit masters, approve requests, allocate assets or download consolidated allocation history.

Admin must not submit Sales Team cooler requests.

All permissions must be enforced at database level.

### 6. Navigation

Implement exclusive hamburger menu navigation.

Only the selected section must be visible.

Maintain the same UI for Admin and Sales Team, displaying only their authorized menus.

Admin menus:

- Admin Excel Master Uploads
- HD Search & Balances
- HD Complete Details
- Capacity-wise Cooler Summary
- Asset Tag Details
- Admin Approvals
- Allocation History & Email Drafts
- Negative HD Balance Alerts

Sales Team menus:

- HD Search & Balances
- HD Complete Details
- Capacity-wise Cooler Summary
- Cooler Request Calculator & CFA Available Stock
- Asset Tag Details
- My Requests
- Approved Quantity by HD
- Negative HD Balance Alerts

Keep master uploads collapsed by default and accessible only through an Admin upload control.

### 7. Excel master files

Support four Excel master templates:

HD Details Master:

HD Code, HD Name, Location, CFA Code, Total Deposit, Security Deposit, SDM Name, RSM Name, ZSM Name, DD Date, DD Number, DD Value, Block.

HD-wise CFA & Sales Team Master:

HD Code, CFA Code, CFA Name, CFA Location, Requester Email, CFA Email, SDM Name, SDM Email, RSM Name, RSM Email, ZSM Name, ZSM Email.

Asset Details Master:

HD Code, Asset Tag Number, Cooler Capacity, Asset Value.

CFA In-Hand Stock Master:

Asset Tag Number, Cooler Capacity, Asset Value, Stock Receipt Date, CFA Code, CFA Name, CFA Location, Stock Status, Allocation Status.

Remove Vendor Code from the stock template.

Provide downloadable templates with matching headers and clear validation instructions.

### 8. Master import and update

Support a target of 200,000 rows per file using a scalable backend bulk-import process.

Do not store large Excel datasets in localStorage.

Use staging tables, batch processing, validation reports and transactional updates.

Support full snapshot replacement and incremental updates.

Detect new assets, removed assets, changed asset values, changed HD mappings and changed capacities.

Validate the entire new snapshot before replacing active data.

Never delete request history, approval history or allocation history when updating masters.

Preserve existing active data if the import fails.

### 9. HD calculation logic

Calculate:

Asset Count = Number of mapped assets.

Existing Asset Value = Sum of mapped asset values.

Freezer Deposit = Total Deposit − Security Deposit − Existing Asset Value.

Original HD Balance = Total Deposit − Security Deposit − Existing Asset Value.

Available Balance = Original HD Balance − Pending Request Value − Approved Request Value not yet reflected in the asset master.

Read security deposit directly from the master. Confirm the intended validation range of ₹75 to ₹1,00,000.

Do not hardcode deposit values or silently replace invalid amounts with zero.

Display all six KPI cards with readable currency values and no unnecessary wrapping.

### 10. HD search

Provide a single HD Code search input.

Automatically retrieve all relevant details for the selected HD.

Do not require users to enter the same HD Code repeatedly.

Keep selected HD, filters, pagination and active menus isolated for each user or browser tab.

Do not synchronize another user's selected HD through the shared database.

### 11. Capacity summary

Group existing assets by cooler capacity.

Display capacity-wise quantity and total asset value.

Calculate the maximum price of each capacity from the complete uploaded Asset Details Master.

Use this maximum price for cooler request calculations.

Remove the separate Unique Capacity Maximum Price section.

### 12. Cooler request calculator

Enable only for Sales Team.

Support the following approved capacities:

VC-350LTR, VC-200LTR Milk, HT-100LTR, HT-200LTR, HT-500LTR, VC-600LTR, GT-625LTR, HT-60LTR, VC-200LTR SLIM, VF-400LTR-WAIVER and VF-550LTR-WAIVER.

Allow multiple capacity and quantity selections in a single request.

Request amount = Quantity × Maximum capacity price.

Show request total, available balance and balance after request.

Immediately reserve the request amount after successful submission.

Reject invalid quantities and missing prices.

Prevent requests exceeding the available balance unless an explicitly authorized business exception exists.

### 13. CFA available stock

Merge CFA Available Stock and Cooler Request Calculator into a single Sales Team hamburger menu.

Automatically identify the CFA assigned to the selected HD.

Display only that CFA's available stock, grouped by capacity.

Exclude previously allocated and unavailable stock.

Use two compact side-by-side tables and ensure all 11 approved capacities are accommodated.

### 14. Asset details and negative balance tables

Display Asset Tag Details in two equally sized side-by-side tables.

Latest requirement: 15 records per table, 30 records per page.

Provide Previous, Next and page count indicators.

Apply the same 15 + 15 layout to Negative HD Balance Alerts.

Negative balance columns must be HD Code, HD Name and Negative Balance.

Display negative values in red.

Maintain consistent widths and prevent unnecessary horizontal scrolling.

### 15. HD complete details

Display HD information, sales hierarchy and deposit information using three equally sized panels in the requested 3×3-style arrangement.

Automatically populate information based on the selected HD.

### 16. Request approval

Store all submitted requests in Supabase with a unique request ID, request timestamp, user identity, HD Code, CFA Code, capacity, quantity, amount and status.

Admin must see requests from all regions.

Provide Approve and Reject actions.

On rejection, release the reserved balance and record the reason.

On approval, maintain the financial reservation and execute FIFO allocation.

Use transactional database procedures to prevent duplicate approval, overspending or duplicate allocation.

### 17. FIFO allocation

Allocate only stock belonging to the CFA assigned to the requested HD.

Match the requested cooler capacity.

Exclude unavailable and previously allocated assets.

Sort eligible stock by Stock Receipt Date in ascending order.

Allocate the oldest eligible stock first.

Store the HD Code, request ID, allocated asset tag, capacity, value, CFA Code, allocation date and approving user.

Do not allow the same asset tag to be allocated twice.

### 18. Allocation history

Maintain permanent allocation history in Supabase.

Allow Admin to download historical allocation details in Excel.

Preserve history when masters are replaced.

Reconcile approved allocations against later asset master uploads to avoid double deduction of asset value.

### 19. Email draft

Generate an allocation advice email draft after successful approval.

Retrieve the respective CFA and SDM email addresses from the HD-wise CFA & Sales Team Master.

Generate an Excel attachment containing approved asset tag-wise allocation details.

Do not claim automatic email delivery unless an authorized email integration has been implemented.

### 20. Realtime synchronization

Implement Supabase Realtime for requests, approvals, rejections, allocation results and stock changes.

Admin must receive Sales Team requests immediately without manually refreshing.

Sales Team must receive approval or rejection status immediately.

Update available HD balances after successful database changes.

Handle connection interruptions, reconnection and duplicate events.

### 21. Security

Use real Supabase authentication.

Apply Row Level Security to all relevant tables.

Prevent unauthorized uploads, approvals, role changes and allocation operations.

Never expose service-role credentials in frontend code.

Do not use a simulated role selector as production authentication.

### 22. Deployment deliverables

Provide:

- index.html
- styles.css
- app.js
- config.js
- supabase.sql
- Bulk import SQL migration
- Asset snapshot update SQL migration
- Four Excel master templates
- README.md
- Deployment instructions
- Functional test report
- Complete deployment ZIP package

Preserve existing production configuration and database data.

### 23. Final verification

Test Admin and Sales Team login, role restrictions, master uploads, large files, HD calculations, independent HD selections, request balance reservation, realtime updates, FIFO allocation, rejection, allocation history, email draft generation, pagination, hamburger navigation and Microsoft Edge compatibility.

Do not provide a demo version or incomplete code.

Report any unresolved issues, assumptions, database migrations and deployment dependencies before releasing the final package.

The final deliverable must be a secure, tested, production-ready application based on the existing HAP HD Fresh Asset Portal.