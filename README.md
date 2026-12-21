# PC_FINDER

An app that helps students find a laptop that fits their daily use.

The user picks what they use the laptop for (coding, design, gaming, office work), builds the specs visually, approves the build, and the app finds the closest real laptops in its database.

## Status

Early stage. The database scripts are done. The app itself is not built yet.

## Planned stack

- Frontend: Blazor WebAssembly (C#)
- API: ASP.NET Core
- Database: MySQL

## Database

Tables: `cpu`, `laptop`, `vendor`, `offer`, plus the view `laptop_best_offer` (cheapest current price per laptop).

Setup:

1. Install MySQL Server 8.0.16 or newer, and MySQL Workbench.
2. Run `database/laptop_finder_v2.sql` to create the database and tables.
3. Optional: run `database/laptop_finder_data.sql` to add a few checked CPU and laptop rows. Each row has its source link.

No prices are included. Vendors and offers are entered by hand.
