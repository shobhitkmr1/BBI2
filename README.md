# Blood Bank India (BBI2)

![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.5-512BD4)
![ASP.NET Web Forms](https://img.shields.io/badge/ASP.NET-Web%20Forms-0078D4)
![SQL Server LocalDB](https://img.shields.io/badge/SQL%20Server-LocalDB-CC2927)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)

A responsive ASP.NET Web Forms website for connecting blood donors and recipients, built as part of the BloodBankIndia.Net project.

## Features

- **Donor Search (`SearchBlood1.aspx`)**: Filter registered donors by blood group, city, or both—or browse all available donors.
- **Donor Registration (`Register.aspx`)**: Multi-section registration form with client-appropriate HTML5 inputs, server-side validation, duplicate email protection, and password confirmation.
- **Blood Request Submission (`Request.aspx`)**: Submit patient, hospital, and contact details for urgent blood requirements.
- **Donor Account Portal (`Login.aspx` & `User Details.aspx`)**: Session-authenticated login, account password updates, and blood request listings.
- **Responsive UI (`BBI.master` & `Styles/site.css`)**: Mobile-friendly Flexbox navigation bar with hamburger toggle, CSS Grid forms, and horizontally scrollable data tables.
- **Parameterized SQL Data Access (`App_Code/DbHelper.cs`)**: Centralized database connection, validation, and parameterized query binding.

## Project Structure

```text
BBI2/
├── App_Code/
│   └── DbHelper.cs          # Shared DB connection, dropdowns, alerts, and query binding
├── db/
│   └── schema.sql           # SQL Server table definitions (register, request)
├── Image/                   # Site logo and background assets
├── Nav/                     # Legacy navigation image assets
├── Styles/
│   └── site.css             # Responsive stylesheet (desktop, tablet, mobile)
├── BBI.master(.cs)          # Master layout, sticky responsive header, and footer
├── SearchBlood1.aspx(.cs)   # Default home page and donor search
├── Register.aspx(.cs)       # Donor registration workflow
├── Request.aspx(.cs)        # Blood request submission
├── Login.aspx(.cs)          # Donor login and blood donation tips
├── User Details.aspx(.cs)   # Authenticated account & blood requests view
├── AboutUs.aspx(.cs)        # Project background
├── ContactUs.aspx(.cs)      # Contact page
├── ContactUs1.aspx(.cs)     # Public registered donor summary (non-sensitive fields)
└── Web.config               # Connection string & default document config
```

## Prerequisites

- **Windows** with **.NET Framework 4.5** or later
- **IIS Express** (or Visual Studio / full IIS with ASP.NET 4.5+)
- **SQL Server LocalDB** (`(LocalDB)\MSSQLLocalDB`) or SQL Server Express

## Getting Started

1. **Clone the repository**

   ```powershell
   git clone https://github.com/shobhitkmr1/BBI2.git
   cd BBI2
   ```

2. **Create the local database**

   Local `.mdf`/`.ldf` files under `App_Data/` are excluded from source control. Create `App_Data\Database.mdf` on `(LocalDB)\MSSQLLocalDB` (or point `DatabaseConnectionString` in `Web.config` at your SQL Server instance) and execute [`db/schema.sql`](db/schema.sql) to create the `dbo.register` and `dbo.request` tables.

3. **Run locally with IIS Express**

   ```powershell
   & "C:\Program Files\IIS Express\iisexpress.exe" /path:"$PWD" /port:55123 /clr:v4.0
   ```

4. **Open in browser**

   Navigate to `http://localhost:55123/` (configured via `<defaultDocument>` in `Web.config` to serve `SearchBlood1.aspx`).

## License

This project is licensed under the [MIT License](LICENSE).
