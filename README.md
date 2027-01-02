# Inventra — Inventory Management System

**Inventra** is a full-featured, enterprise-grade inventory management ERP built with **ASP.NET Web Forms (.NET Framework 4.8)**, **ADO.NET**, and **Microsoft SQL Server (MSSQL)**. Designed with a strict **3-tier architecture** (`Presentation → BLL → DAL`) and a modern dashboard aesthetic, Inventra helps teams manage products, categories, transactional stock movements, sales invoicing, user access, and inventory valuation from one centralized platform.

---

## Key Features

### Live Analytics Dashboard

- Real-time KPI cards: **Total Products**, **Total Categories**, **Total Stock Units**, **Total Inventory Value**, and **Low Stock Alerts**.
- Interactive **Stock Movement Overview** chart powered by **Chart.js**.
- **Recent Stock Movements** feed and actionable **Low Stock Alerts** table with quick restock links.

### Products & Categories Management

- Dedicated list pages and clean, centered **Add / Edit** form pages using query-string routing (`?id=`).
- Search by **SKU** or product name, category filtering, and styled pagination.
- Automatic stock status badges (**In Stock**, **Low Stock**, **Out of Stock**).
- Soft deletes (`IsActive = 0`) for products to preserve historical audit records.
- Dependency protection preventing deletion of categories that contain active products.

### Transactional Stock Management & Audit Ledger

- Dedicated **Stock Entry** interface with distinct visual modes for **Stock In (+)** and **Stock Out (-)**.
- Powered by atomic **MSSQL stored procedures** (`sp_StockIn`, `sp_StockOut`) using SQL transactions and `UPDLOCK, ROWLOCK` to prevent race conditions and negative stock balances.
- Filterable, paginated **Stock History** audit ledger tracking SKU, product, movement type, quantity, notes, user, and timestamp.

### Sales & Invoicing

- Record customer sales with automatic unique invoice generation (`INV-YYYYMMDD-HHmmss-XX`).
- Atomic `sp_RecordSale` transaction deducts product stock, creates the sales record, and writes an `OUT` audit entry in `StockMovements` simultaneously.
- Searchable, date-range filterable, and paginated sales history table.

### Reports & Analytics

- Sales summary KPIs (**Total Orders**, **Total Units Sold**, **Total Revenue**).
- **Inventory Value by Category** breakdown table with pagination and an interactive **Chart.js Doughnut Chart**.
- **Export CSV** download (`inventra_category_valuation.csv`) and print-ready layout (`@media print`).

### Authentication & Role-Based Access Control (RBAC)

- Modern split-screen enterprise **Login** page with show/hide password toggle and one-click demo credential auto-fill.
- **SHA-256** password hashing and server-side session authentication.
- Role-based routing and UI visibility:
  - **Admin:** Full access including **Categories** and **User Management** (`Users.aspx` / `UserForm.aspx` for creating users, toggling active status, and resetting passwords).
  - **Staff:** Access to Dashboard, Products, Stock Entry, Stock History, Sales, and Reports.

---

## Technologies Used

| Layer                   | Technologies                                                                     |
| :---------------------- | :------------------------------------------------------------------------------- |
| **Backend & Framework** | C#, ASP.NET Web Forms (.NET Framework 4.8)                                       |
| **Architecture**        | Strict 3-Tier (`inventra` UI → `inventra.BLL` → `inventra.DAL`)                  |
| **Data Access**         | ADO.NET (`SqlConnection`, `SqlCommand`, `SqlParameter`, `DataTable`)             |
| **Database**            | Microsoft SQL Server (MSSQL), Stored Procedures, SQL Transactions                |
| **Frontend & UI**       | HTML5, CSS3 (`Content/inventra.css`), Bootstrap 5.3, Bootstrap Icons, Inter Font |
| **Data Visualization**  | Chart.js 4.4                                                                     |
| **Security**            | Parameterized SQL queries, SHA-256 password hashing, Session-based RBAC          |
| **Hosting & Tooling**   | Visual Studio 2022, IIS Express, Git/GitHub, FreeASPHosting.NET                  |

---

## Project Structure

```text
inventra/
├── inventra/                   # Presentation Layer (Web UI)
│   ├── Content/
│   │   └── inventra.css        # Global Obsidian (#111827) & Indigo (#4F46E5) design system
│   ├── Site.Master             # Shared fixed sidebar, topbar, role guard & logout
│   ├── Login.aspx              # Split-screen enterprise sign-in page
│   ├── Default.aspx            # Live KPI Dashboard & Chart.js overview
│   ├── Products.aspx           # Product catalog with search, filter & pagination
│   ├── ProductForm.aspx        # Dedicated Add / Edit product form
│   ├── Categories.aspx         # Category listing (Admin only)
│   ├── CategoryForm.aspx       # Dedicated Add / Edit category form (Admin only)
│   ├── StockEntry.aspx         # Transactional Stock In / Stock Out interface
│   ├── StockHistory.aspx       # Filterable & paginated stock audit ledger
│   ├── Sales.aspx              # Sales invoice history with date-range filters
│   ├── SaleForm.aspx           # New sale entry form
│   ├── Reports.aspx            # Category valuation, Chart.js doughnut, CSV export & print
│   ├── Users.aspx              # User management list (Admin only)
│   ├── UserForm.aspx           # Add / Edit user & password reset form (Admin only)
│   ├── Web.config              # Main app configuration (links connectionStrings.config)
│   └── connectionStrings.config # Local/production DB credentials (excluded via .gitignore)
├── inventra.BLL/               # Business Logic Layer (validation, hashing, rules)
│   ├── UserBLL.cs
│   ├── CategoryBLL.cs
│   ├── ProductBLL.cs
│   ├── StockBLL.cs
│   └── SaleBLL.cs
├── inventra.DAL/               # Data Access Layer (ADO.NET & stored procedure calls)
│   ├── DbHelper.cs
│   ├── UserDAL.cs
│   ├── CategoryDAL.cs
│   ├── ProductDAL.cs
│   ├── StockDAL.cs
│   └── SaleDAL.cs
└── database/                   # SQL schema, stored procedures & seed scripts
```
