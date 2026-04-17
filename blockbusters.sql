-- CREATING DATABASE -- 
create database blockbusters;
use blockbusters;

-- CREATING TABLE -- 
create table age_rating (
	age_rating_id int not null,
	label varchar(30) not null,
    description varchar(60) not null,
    constraint PK_label_id primary key (label)
);

create table movies (
	movie_id int not null,
    movie_title varchar(50) not null,
    age_rating varchar(10) not null,
    release_year year not null,
    genre varchar(20) not null, 
    price float not null, 
    stock_quantity int not null,
	movie_language varchar(25) not null, -- change to language
    constraint PK_movie_id primary key (movie_id),
    constraint FK_age_rating_id foreign key (age_rating) references age_rating(label)
);

create table members (
	member_id int not null,
	first_name varchar(50) not null, 
    last_name varchar(50) not null,
    email_address varchar(50) not null,
    phone_number varchar(20) not null,
    date_of_birth date not null,
    member_since date not null, 
    membership_tier varchar(10) not null, 
    preferred_genre varchar(15) not null, 
    points_collected int not null,
    last_rental_date date not null,
    constraint PK_member_id primary key (member_id)
);

create table rentals (
	rental_id int not null,
	member_id int not null, 
    movie_id int not null,
    rental_date date not null,
    return_date date not null, 
    return_status varchar(20) not null, 
    rental_fee float not null, 
    late_fee float,
	payment_method varchar(25) not null, 
    constraint PK_rental_id primary key (rental_id),
    constraint FK_member_id foreign key (member_id) references members(member_id),
    constraint FK_movie_id foreign key (movie_id) references movies(movie_id)
);

create table store_supplies (
	supply_id int not null,
	supply_name varchar(40) not null, 
    item_count int not null,
    minimum_required int not null,
    last_restock date not null, 
    usage_rate varchar(50) not null, 
    constraint PK_supply_id primary key (supply_id)
);

create table rewards (
	reward_id int not null, 
    member_id int not null,
    item_type varchar(15) not null,
    item_id int not null,
    date_redeemed date not null,
    constraint PK_reward_id primary key (reward_id),
    constraint FK_reward_member_id foreign key (member_id) references members(member_id)
);

-- INSERT MOCK DATA INTO TABLES 
insert into age_rating
(age_rating_id, label, description)
values
		(1, 'Universal', 'Suitable for all ages'), 
		(2, 'Parental Guidance', 'Some scenes may be unsuitable for young children'),
		(3, '12', 'Suitable for 12 and over'),
		(4, '15', 'Suitable only for 15 and over'),
		(5, '18', 'Suitable only for adults');

insert into movies 
(movie_id, movie_title, age_rating, release_year, genre, price, stock_quantity, movie_language) 
VALUES 
		(1, 'Shes The Man', 'DVD', '12', 2006, 'Comedy, Romance', 2.99, 12, 'English'),
		(2, 'Twitches', 'DVD', 'Parental Guidance', 2005, 'Fantasy, Family', 2.49, 8, 'English'),
		(3, 'Camp Rock', 'Universal', 2008, 'Musical, Teen', 2.49, 10, 'English'),
		(4, 'Scooby Doo and The Cyber Chase', 'Universal', 2001, 'Animation, Mystery', 1.99, 6, 'English'),
		(5, 'The Incredibles', 'Parental Guidance', 2004, 'Animation, Action', 3.49, 15, 'English'),
		(6, 'Saw', '18', 2004, 'Horror, Thriller', 3.99, 5, 'English'),
		(7, 'Pretty Woman', '15', 1990, 'Romance, Comedy', 4.99, 9, 'English'),
		(8, 'The Blind Side', '12', 2009, 'Drama, Sport', 3.49, 7, 'English'),
		(9, 'Rush Hour 3', '12', 2007, 'Action, Comedy', 3.49, 10, 'English'),
		(10, 'IT', '15', 2017, 'Horror, Thriller', 3.99, 6, 'English'),
		(11, 'Signs', '12', 2002, 'Sci-Fi, Thriller', 3.79, 7, 'English'),
		(12, 'Spirited Away', 'Parental Guidance', 2001, 'Animation, Fantasy', 3.49, 10, 'Japanese'),
		(13, 'The Truman Show', 'Parental Guidance', 1998, 'Drama, Satire', 2.99, 8, 'English'),
		(14, 'The Mask', 'Parental Guidance', 1994, 'Comedy, Fantasy', 2.99, 10, 'English'),
		(15, 'The Iron Giant', 'Universal', 1999, 'Animation, Sci-Fi', 3.49, 6, 'English'),
		(16, 'Dont Be A Menace', '15', 1996, 'Comedy, Parody', 2.99, 5, 'English'),
		(17, 'Baby Boy', '18', 2001, 'Drama, Urban', 2.99, 4, 'English'),
		(18, 'Goodnight Mr Tom', 'Parental Guidance', 1998, 'Drama, War', 2.49, 6, 'English'),
		(19, 'The Silence of the Lambs', '18', 1991, 'Thriller, Crime', 3.99, 5, 'English'),
		(20, 'The Dark Knight', '12', 2008, 'Action, Drama', 5.99, 15, 'English'),
		(21, 'Soul Plane', '15', 2004, 'Comedy, Urban', 2.49, 4, 'English'),
		(22, 'Scary Movie 2', '15', 2001, 'Comedy, Horror', 2.99, 7, 'English'),
		(23, '50 First Dates', '12', 2004, 'Romance, Comedy', 2.99, 10, 'English'),
		(24, 'The Break-Up', '12', 2006, 'Romance, Comedy', 2.99, 9, 'English'),
		(25, 'Save The Last Dance', '12', 2001, 'Drama, Romance', 2.99, 10, 'English'),
		(26, 'The Best Man', '15', 1999, 'Romance, Comedy', 6.99, 6, 'English'),
		(27, 'Why Did I Get Married?', '12', 2007, 'Drama, Relationship', 2.99, 7, 'English'),
		(28, 'Finding Nemo', 'Universal', 2003, 'Animation, Adventure', 3.49, 15, 'English'),
		(29, 'Shrek', 'Universal', 2001, 'Animation, Comedy', 3.49, 15, 'English'),
		(30, 'Final Destination', '15', 2000, 'Horror, Thriller', 2.99, 8, 'English'),
		(31, 'Kung Fu Panda', 'Universal', 2008, 'Animation, Action', 3.49, 12, 'English'),
		(32, '28 Days Later', '18', 2002, 'Horror, Drama', 3.99, 6, 'English'),
		(33, 'Casino Royale', '15', 2006, 'Action, Spy', 3.99, 10, 'English'),
		(34, 'Avatar', '12', 2009, 'Sci-Fi, Adventure', 3.49, 15, 'English'),
		(35, 'Monsters, Inc.', 'Universal', 2001, 'Animation, Comedy', 3.49, 12, 'English'),
		(36, 'The Boy In Striped Pyjamas', '12', 2008, 'Drama, War', 2.99, 7, 'English'),
		(37, 'Cloudy with a Chance of Meatballs', 'Universal', 2009, 'Animation, Comedy', 3.49, 10, 'English'),
		(38, 'Harry Potter and the Philosophers Stone', 'Parental Guidance', 2001, 'Fantasy, Adventure', 3.99, 15, 'English'),
		(39, 'The Fast and The Furious', '15', 2001, 'Action, Crime', 3.49, 12, 'English'),
		(40, 'Transformers', '12', 2007, 'Action, Sci-Fi', 3.49, 12, 'English');

insert into members 
(member_id, first_name, last_name, email_address, phone_number, date_of_birth, member_since, membership_tier, preferred_genre, points_collected, last_rental_date)
values
		(201, 'Ava', 'Johnson', 'ava.j@example.com', '07123456789', '1990-05-12', '2022-01-01', 'Gold', 'Romance', 120, '2025-09-28'),
		(202, 'Leo', 'Martins', 'leo.m@example.com', '07234567890', '1985-11-03', '2021-06-15', 'Silver', 'Thriller', 85, '2025-09-30'),
		(203, 'Zara', 'Ali', 'zara.a@example.com', '07345678901', '1998-03-22', '2023-03-10', 'Bronze', 'Fantasy', 40, '2025-09-25'),
		(204, 'Noah', 'Green', 'noah.g@example.com', '07456789012', '2000-07-19', '2024-05-20', 'Gold', 'Sci-Fi', 150, '2025-10-01'),
		(205, 'Maya', 'Singh', 'maya.s@example.com', '07567890123', '1995-12-30', '2022-11-11', 'Silver', 'Drama', 95, '2025-09-29'),
		(206, 'Ethan', 'Brown', 'ethan.b@example.com', '07678901234', '1988-08-08', '2020-08-08', 'Bronze', 'Mystery', 30, '2025-09-27'),
		(207, 'Chloe', 'Nguyen', 'chloe.n@example.com', '07789012345', '1993-02-14', '2023-02-14', 'Gold', 'Animation', 110, '2025-09-26'),
		(208, 'Jayden', 'Osei', 'jayden.o@example.com', '07890123456', '1999-09-09', '2024-09-09', 'Silver', 'Action', 70, '2025-09-30'),
		(209, 'Isla', 'Wright', 'isla.w@example.com', '07123456780', '1991-06-21', '2022-06-21', 'Gold', 'Romance', 130, '2025-09-28'),
		(210, 'Liam', 'Patel', 'liam.p@example.com', '07234567881', '1987-10-10', '2021-10-10', 'Silver', 'Thriller', 90, '2025-09-30'),
		(211, 'Amara', 'Jones', 'amara.j@example.com', '07345678982', '1996-04-04', '2023-04-04', 'Bronze', 'Fantasy', 45, '2025-09-25'),
		(212, 'Elijah', 'Taylor', 'elijah.t@example.com', '07456789083', '2001-01-01', '2024-01-01', 'Gold', 'Sci-Fi', 160, '2025-10-01'),
		(213, 'Freya', 'Ahmed', 'freya.a@example.com', '07567890184', '1994-07-07', '2022-07-07', 'Silver', 'Drama', 100, '2025-09-29'),
		(214, 'Oscar', 'White', 'oscar.w@example.com', '07678901285', '1989-09-09', '2020-09-09', 'Bronze', 'Mystery', 35, '2025-09-27'),
		(215, 'Sienna', 'Kim', 'sienna.k@example.com', '07789012386', '1992-03-03', '2023-03-03', 'Gold', 'Animation', 115, '2025-09-26'),
		(216, 'Theo', 'Mensah', 'theo.m@example.com', '07890123487', '1997-12-12', '2024-12-12', 'Silver', 'Action', 75, '2025-09-30'),
		(217, 'Nia', 'Robinson', 'nia.r@example.com', '07123456788', '1990-08-08', '2022-08-08', 'Gold', 'Romance', 125, '2025-09-28'),
		(218, 'Jacob', 'Khan', 'jacob.k@example.com', '07234567889', '1986-06-06', '2021-06-06', 'Silver', 'Thriller', 95, '2025-09-30'),
		(219, 'Luna', 'Evans', 'luna.e@example.com', '07345678990', '1999-05-05', '2023-05-05', 'Bronze', 'Fantasy', 50, '2025-09-25'),
		(220, 'Isaac', 'Hall', 'isaac.h@example.com', '07456789091', '2002-02-02', '2024-02-02', 'Gold', 'Sci-Fi', 170, '2025-10-01'),
		(221, 'Aria', 'Campbell', 'aria.c@example.com', '07123456701', '1993-11-11', '2022-11-11', 'Gold', 'Romance', 135, '2025-09-28'),
		(222, 'Mason', 'Davies', 'mason.d@example.com', '07234567802', '1984-04-04', '2021-04-04', 'Silver', 'Thriller', 88, '2025-09-30'),
		(223, 'Imani', 'Foster', 'imani.f@example.com', '07345678903', '1997-07-07', '2023-07-07', 'Bronze', 'Fantasy', 42, '2025-09-25'),
		(224, 'Caleb', 'Gordon', 'caleb.g@example.com', '07456789004', '2003-03-03', '2024-03-03', 'Gold', 'Sci-Fi', 155, '2025-10-01'),
		(225, 'Layla', 'Hughes', 'layla.h@example.com', '07567890105', '1992-06-06', '2022-06-06', 'Silver', 'Drama', 98, '2025-09-29'),
		(226, 'Nathan', 'Ibrahim', 'nathan.i@example.com', '07678901206', '1986-12-12', '2020-12-12', 'Bronze', 'Mystery', 33, '2025-09-27'),
		(227, 'Jade', 'Jackson', 'jade.j@example.com', '07789012307', '1995-01-01', '2023-01-01', 'Gold', 'Animation', 118, '2025-09-26'),
		(228, 'Malik', 'Kaur', 'malik.k@example.com', '07890123408', '1998-10-10', '2024-10-10', 'Silver', 'Action', 72, '2025-09-30'),
		(229, 'Tiana', 'Lewis', 'tiana.l@example.com', '07123456709', '1990-09-09', '2022-09-09', 'Gold', 'Romance', 128, '2025-09-28'),
		(230, 'Owen', 'Morris', 'owen.m@example.com', '07234567810', '1983-08-08', '2021-08-08', 'Silver', 'Thriller', 92, '2025-09-30'),
		(231, 'Nyla', 'Nelson', 'nyla.n@example.com', '07345678911', '1996-05-05', '2023-05-05', 'Bronze', 'Fantasy', 48, '2025-09-25'),
		(232, 'Ezra', 'Okafor', 'ezra.o@example.com', '07456789012', '2004-02-02', '2024-02-02', 'Gold', 'Sci-Fi', 165, '2025-10-01'),
		(233, 'Serena', 'Parker', 'serena.p@example.com', '07567890113', '1991-03-03', '2022-03-03', 'Silver', 'Drama', 102, '2025-09-29'),
		(234, 'Miles', 'Quinn', 'miles.q@example.com', '07678901214', '1987-07-07', '2020-07-07', 'Bronze', 'Mystery', 38, '2025-09-27'),
		(235, 'Alina', 'Reid', 'alina.r@example.com', '07789012315', '1994-12-12', '2023-12-12', 'Gold', 'Animation', 122, '2025-09-26'),
		(236, 'Kofi', 'Smith', 'kofi.s@example.com', '07890123416', '1999-06-06', '2024-06-06', 'Silver', 'Action', 78, '2025-09-30'),
		(237, 'Esme', 'Turner', 'esme.t@example.com', '07123456717', '1992-02-02', '2022-02-02', 'Gold', 'Romance', 140, '2025-09-28'),
		(238, 'Jasper', 'Uddin', 'jasper.u@example.com', '07234567818', '1985-05-05', '2021-05-05', 'Silver', 'Thriller', 87, '2025-09-30'),
		(239, 'Amaya', 'Vaughn', 'amaya.v@example.com', '07345678919', '1997-09-09', '2023-09-09', 'Bronze', 'Fantasy', 52, '2025-09-25'),
		(240, 'Riley', 'Walker', 'riley.w@example.com', '07456789020', '2000-01-01', '2024-01-01', 'Gold', 'Sci-Fi', 175, '2025-10-01'),
		(241, 'Lola', 'Xavier', 'lola.x@example.com', '07567890121', '1993-08-08', '2022-08-08', 'Silver', 'Drama', 105, '2025-09-29'),
		(242, 'Zion', 'Young', 'zion.y@example.com', '07678901222', '1989-11-11', '2020-11-11', 'Bronze', 'Mystery', 36, '2025-09-27'),
		(243, 'Nina', 'Zhang', 'nina.z@example.com', '07789012323', '1995-04-04', '2023-04-04', 'Gold', 'Animation', 125, '2025-09-26'),
		(244, 'Andre', 'Bello', 'andre.b@example.com', '07890123424', '1998-03-03', '2024-03-03', 'Silver', 'Action', 80, '2025-09-30'),
		(245, 'Malia', 'Chambers', 'malia.c@example.com', '07123456725', '1990-07-07', '2022-07-07', 'Gold', 'Romance', 145, '2025-09-28'),
		(246, 'Reuben', 'Dixon', 'reuben.d@example.com', '07234567826', '1986-09-09', '2021-09-09', 'Silver', 'Thriller', 93, '2025-09-30'),
		(247, 'Aisha', 'Ellis', 'aisha.e@example.com', '07345678927', '1996-06-06', '2023-06-06', 'Bronze', 'Fantasy', 55, '2025-09-25'),
		(248, 'Tobias', 'Fleming', 'tobias.f@example.com', '07456789028', '2001-12-12', '2024-12-12', 'Gold', 'Sci-Fi', 180, '2025-10-01'),
		(249, 'Naomi', 'Griffin', 'naomi.g@example.com', '07567890129', '1994-01-01', '2022-01-01', 'Silver', 'Drama', 108, '2025-09-29'),
		(250, 'Dante', 'Harris', 'dante.h@example.com', '07678901230', '1988-10-10', '2020-10-10', 'Bronze', 'Mystery', 40, '2025-09-27'),
		(251, 'Yara', 'Ingram', 'yara.i@example.com', '07789012331', '1993-03-03', '2023-03-03', 'Gold', 'Animation', 130, '2025-09-26'),
		(252, 'Zeke', 'James', 'zeke.j@example.com', '07890123432', '1999-05-05', '2024-05-05', 'Silver', 'Action', 85, '2025-09-30'),
		(253, 'Skye', 'Kelley', 'skye.k@example.com', '07123456733', '1991-02-02', '2022-02-02', 'Gold', 'Romance', 150, '2025-09-28'),
		(254, 'Micah', 'Lopez', 'micah.l@example.com', '07234567834', '1984-06-06', '2021-06-06', 'Silver', 'Thriller', 90, '2025-09-30'),
		(255, 'Talia', 'Morgan', 'talia.m@example.com', '07345678935', '1997-11-11', '2023-11-11', 'Bronze', 'Fantasy', 58, '2025-09-25'),
		(256, 'Devon', 'Norris', 'devon.n@example.com', '07456789036', '2002-04-04', '2024-04-04', 'Gold', 'Sci-Fi', 185, '2025-10-01'),
		(257, 'Keira', 'Owens', 'keira.o@example.com', '07567890137', '1993-06-06', '2022-06-06', 'Silver', 'Drama', 112, '2025-09-29'),
		(258, 'Jalen', 'Perez', 'jalen.p@example.com', '07678901238', '1989-08-08', '2020-08-08', 'Bronze', 'Mystery', 44, '2025-09-27'),
		(259, 'Raya', 'Quartey', 'raya.q@example.com', '07789012339', '1995-02-02', '2023-02-02', 'Gold', 'Animation', 132, '2025-09-26'),
		(260, 'Tyson', 'Reyes', 'tyson.r@example.com', '07890123440', '1998-09-09', '2024-09-09', 'Silver', 'Action', 82, '2025-09-30');

insert into rentals 
(rental_id, member_id, movie_id, rental_date, return_date, return_status, rental_fee, late_fee, payment_method)
values
		(301, 201, 8, '2025-09-25', '2025-09-28', 'Returned', 3.49, 0.00, 'Card'),
		(302, 202, 33, '2025-09-20', '2025-09-27', 'Returned Late', 4.99, 1.00, 'Cash'),
		(303, 203, 2, '2025-09-29', null, 'Overdue', 3.99, null, 'Apple Pay'),
		(304, 204, 17, '2025-09-30', '2025-10-01', 'Returned', 5.99, 0.00, 'Card'),
		(305, 205, 4, '2025-09-26', '2025-09-29', 'Returned', 3.99, 0.00, 'Online'),
		(306, 206, 11, '2025-09-28', null, 'Overdue', 3.75, null, 'Cash'),
		(307, 207, 11, '2025-09-30', '2025-10-02', 'Returned Late', 2.99, 0.50, 'Card'),
		(308, 208, 8, '2025-09-27', '2025-09-30', 'Returned', 2.49, 0.00, 'Apple Pay'),
		(309, 209, 38, '2025-10-01', null, 'Overdue', 3.49, null, 'Card'),
		(310, 210, 38, '2025-09-29', '2025-10-03', 'Returned Late', 4.99, 1.50, 'Cash'),
		(311, 211, 9, '2025-09-30', '2025-10-01', 'Returned', 3.99, 0.00, 'Card'),
		(312, 212, 9, '2025-10-02', null, 'Overdue', 5.99, null, 'Online'),
		(313, 213, 22, '2025-09-28', '2025-10-01', 'Returned Late', 3.99, 0.75, 'Card'),
		(314, 214, 27, '2025-09-27', '2025-09-30', 'Returned', 3.75, 0.00, 'Cash'),
		(315, 215, 6, '2025-10-01', null, 'Overdue', 2.99, null, 'Online'),
		(316, 216, 1, '2025-09-29', '2025-10-02', 'Returned Late', 2.49, 0.50, 'Card'),
		(317, 217, 19, '2025-09-30', '2025-10-01', 'Returned', 3.49, 0.00, 'Cash'),
		(318, 218, 13, '2025-09-26', '2025-09-29', 'Returned', 4.99, 0.00, 'Card'),
		(319, 219, 40, '2025-10-01', null, 'Overdue', 3.99, null, 'Online'),
		(320, 220, 23, '2025-09-28', '2025-10-01', 'Returned Late', 5.99, 1.25, 'Card');

insert into store_supplies 
(supply_id, supply_name, item_count, minimum_required, last_restock, usage_rate)
values
		(401, 'DVD Cases', 15, 20, '2025-09-15', 'Used for packaging rentals'),
		(402, 'Cleaning Wipes', 5, 10, '2025-09-20', 'Used for disc maintenance'),
		(403, 'Membership Cards', 25, 15, '2025-09-10', 'Issued to new members'),
		(404, 'Printer Ink', 2, 5, '2025-09-18', 'Used for receipts and labels'),
		(405, 'Posters', 10, 5, '2025-09-12', 'Used for store promotions'),
		(406, 'Snack Packs', 8, 10, '2025-09-22', 'Sold at checkout'),
		(407, 'Rental Slips', 30, 25, '2025-09-25', 'Used for tracking rentals'),
		(408, 'USB Drives', 3, 5, '2025-09-19', 'Used for digital rentals');

insert into rewards 
(reward_id, member_id, item_type, item_id, date_redeemed)
values
		(1, 233, 'Movie', 7, '2025-09-30'),
		(2, 248, 'Movie', 28, '2025-10-01'),
		(3, 202, 'Movie', 19, '2025-02-20');