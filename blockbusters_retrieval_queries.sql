-- RETRIEVAL QUERIES -- 
-- SELECT -- 
	-- all movies ordered by release year 
		select movie_title, release_year, genre from movies order by release_year;

	-- members who prefer animation movies 
		select first_name, last_name, preferred_genre from members where preferred_genre = 'Animation' order by last_name;
        
	-- show members who have overdue rentals 
		select rental_id, member_id, movie_id, rental_date from rentals where return_status = 'Overdue' order by rental_date;
        
	-- supplies that have fallen below minimum stock amount 
		select supply_name, item_count, minimum_required from store_supplies where item_count < minimum_required order by item_count;
	
    -- number of rewards redeemed this year 
		select reward_id, member_id, item_type, date_redeemed from rewards where date_redeemed >= date_sub(curdate(), interval 10 month) order by date_redeemed;

-- DELETE -- 
	--  delete a member (commented out to avoid auto-run)
	-- delete from members where member_id = 230;

-- AGGREGATE -- 
	-- total late feels collected from members 
		select sum(late_fee) as total_late_fees from rentals where late_fee is not null;

	-- average points per membership tier 
		select membership_tier, avg(points_collected) as avg_points from members group by membership_tier;

-- JOINS -- 
	-- member names and movie titles for all rented movies 
		select m.first_name, m.last_name, mv.movie_title, r.rental_date
			from rentals r
			join members m on r.member_id = m.member_id
			join movies mv on r.movie_id = mv.movie_id
			order by r.rental_date;

	-- rew details with member names 
		select rw.reward_id, m.first_name, m.last_name, rw.item_type, rw.date_redeemed
		from rewards rw
		join members m on rw.member_id = m.member_id
		order by rw.date_redeemed;

-- INBUILT FUNCTIONS -- 
	-- format member names 
		select concat(first_name, ' ', upper(last_name)) as member_full_name from members order by last_name;

	-- calculate the age of members
		select first_name, last_name, timestampdiff(year, date_of_birth, curdate()) as age from members order by age;

-- STORED PROCEDURE -- 
	-- a procedure to get the top 5 most rented movies
		delimiter //
		create procedure top_rented_movies()
		begin
			select mv.movie_title, count(*) as rental_count
			from rentals r
			join movies mv on r.movie_id = mv.movie_id
			group by mv.movie_title
			order by rental_count desc
			limit 5;
		end //
		delimiter ;
	-- call the procedure (commented out)
		-- call top_rented_movies();





