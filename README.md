# 🎬 Blockbusters Movie Rental Database  
*A scenario‑based SQL Server project for managing a small, independent movie rental store.*

This project simulates the operations of a nostalgic, small‑town Blockbusters‑style rental shop.  
It includes a fully‑designed relational database, realistic mock data, scenario‑driven inserts, and a suite of SQL queries that allow the store owner to manage:

- movie stock  
- customer memberships  
- rentals and returns  
- reward redemptions  
- store supplies  
- age ratings  

The project demonstrates SQL Server skills across schema design, data modelling, joins, aggregates, stored procedures, and creative scenario‑based logic.

---

## ✨ Features

- Complete relational schema with 6 interconnected tables  
- Realistic mock data for movies, members, rentals, rewards, and supplies  
- Scenario‑based inserts (rainy Friday night movie marathon)  
- Retrieval queries for stock, overdue rentals, member preferences, and more  
- Aggregate queries (SUM, AVG)  
- Joins across members → rentals → movies  
- Inbuilt SQL functions (CONCAT, UPPER, TIMESTAMPDIFF)  
- Stored procedure for top 5 most‑rented movies  
- Random movie selector (genre + age rating filter)  
- Clean, modular SQL files for easy navigation  

---

## 🗂 Project Structure

```
movie-rental-database/
│── blockbusters.sql                 # Schema + mock data
│── blockbusters_creative_scenario.sql
│── blockbusters_retrieval_queries.sql
│── requirements.txt                 # SQL Server version / setup notes
```

---

## 🧱 Database Schema

### **Tables**
- **age_rating** — classification labels (U, PG, 12, 15, 18)  
- **movies** — titles, genres, release years, stock, pricing  
- **members** — customer details, membership tier, preferences  
- **rentals** — rental transactions, fees, return status  
- **store_supplies** — inventory for in‑store items  
- **rewards** — redeemed items linked to members  

### **Relationships**
- `movies.age_rating` → `age_rating.label`  
- `rentals.member_id` → `members.member_id`  
- `rentals.movie_id` → `movies.movie_id`  
- `rewards.member_id` → `members.member_id`  

---

## 🎭 Creative Scenario (Included in the Project)

A fully‑written narrative simulates a rainy Friday night in Sheffield where three friends — Noah, Amaya, and Zion — visit the last Blockbusters on the high street.

The scenario includes:

- personalised movie choices  
- rental transactions  
- reward point updates  
- a “mystery vault” teaser  
- a random comedy selector for next week’s movie night  

This adds realism and demonstrates how SQL can support story‑driven data operations.

---

## 🔍 Example Queries Included

### **Retrieval**
```sql
-- All movies ordered by release year
select movie_title, release_year, genre
from movies
order by release_year;
```

### **Overdue Rentals**
```sql
select rental_id, member_id, movie_id, rental_date
from rentals
where return_status = 'Overdue'
order by rental_date;
```

### **Low Stock Supplies**
```sql
select supply_name, item_count, minimum_required
from store_supplies
where item_count < minimum_required;
```

### **Joins**
```sql
select m.first_name, m.last_name, mv.movie_title, r.rental_date
from rentals r
join members m on r.member_id = m.member_id
join movies mv on r.movie_id = mv.movie_id
order by r.rental_date;
```

### **Aggregate**
```sql
select sum(late_fee) as total_late_fees
from rentals;
```

### **Stored Procedure**
```sql
create procedure top_rented_movies()
as
begin
    select mv.movie_title, count(*) as rental_count
    from rentals r
    join movies mv on r.movie_id = mv.movie_id
    group by mv.movie_title
    order by rental_count desc
    offset 0 rows fetch next 5 rows only;
end;
```

---

## 🛠 Tools Used

- **SQL Server**  
- SQL Server Management Studio (SSMS)  
- ERD + schema planning  
- T‑SQL functions, joins, aggregates, and stored procedures  

---

## 🚀 How to Run the Project

1. Open SQL Server Management Studio  
2. Run `blockbusters.sql` to create the database + tables + mock data  
3. Run `blockbusters_creative_scenario.sql` for the story‑based inserts  
4. Run `blockbusters_retrieval_queries.sql` to test functionality  
5. (Optional) Execute the stored procedure:

```sql
exec top_rented_movies;
```

---

## 📌 Future Improvements

- Add triggers for automatic late fee calculation  
- Add a view for “Member Rental History”  
- Add a function to calculate age rating suitability  
- Add a web front‑end to interact with the database  
- Add more genres, languages, and international titles  

---

## 👤 Author

**Tahlia Hercules**  
Early‑career engineer specialising in SQL, Python, cybersecurity fundamentals, and backend development.  
This was a **solo project** — all schema design, data modelling, mock data creation, scenario writing, and SQL logic were created independently.

