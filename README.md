# BBI2 — Blood Bank India (.NET Web Forms)

An ASP.NET Web Forms (.NET Framework 4.5) website for connecting blood donors and recipients.

## Pages

- `SearchBlood1.aspx` — Search registered blood donors by blood group and city
- `Register.aspx` — Donor registration form
- `Request.aspx` — Blood request submission form
- `Login.aspx` — Donor login
- `User Details.aspx` — Change password and view blood requests
- `AboutUs.aspx` — Project overview
- `ContactUs.aspx` / `ContactUs1.aspx` — Contact information and donor listing
- `BBI.master` — Shared master page layout

## Database Setup

Local `.mdf`/`.ldf` files under `App_Data/` are excluded via `.gitignore`. To run the site locally with SQL Server:

1. Create or attach `App_Data/Database.mdf` in SQL Server LocalDB (`(LocalDB)\MSSQLLocalDB`), or update `DatabaseConnectionString` in `Web.config` (all code-behind pages read it from `Web.config`).
2. Create the two tables used by the application:
   - `register` (`fname`, `pass`, `email`, `dob`, `bgroup`, `how`, `m_num`, `adress`, `city`)
   - `request` (`pname`, `bgroup`, `city`, `dname`, `haddress`, `cname`, `c_id`, `c_no`, `req`)
