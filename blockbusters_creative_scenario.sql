-- It's a rainy Friday night in Sheffield and 3 friends – Noah Green, Amaya Vaughn, and Zion Young – are looking for something to do.
-- They wander into the last Blockbusters left on the high street and plan a movie marathon night.
-- They're part of the Blockbusters Members Program (member_id:204, 239, 242) that earns points for every rental.

-- Noah (member_id:204) is in the mood for something hilarious and nostalgic.
-- He picks movie_id 16: "Don't Be A Menace" (1996) – an absolute classic if I say so myself

-- Amaya Vaugh (member_id:239) wants something magical and cosy.
-- She chooses movie_id 2: "Twitches" (2005) – a classic, especially on a rainy night

-- Zion (member_id:242) is feeling adventurous and goes for a high-energy pick.
-- He grabs movie_id 39: "The Fast and The Furious" (2001) – fast cars, street races, pure adrenaline, and family. 

-- They each scan their membership cards and rent their chosen movies:
insert into rentals 
(rental_id, member_id, movie_id, rental_date, return_date, return_status, rental_fee, late_fee, payment_method)
values 
  (334, 204, 16, '2025-05-05', null, 'Pending', 2.99, 0, 'Apple Pay'),
  (335, 239, 2, '2025-01-05', null, 'Pending', 3.99, 0, 'Apple Pay'),
  (336, 242, 39, '2024-11-05', null, 'Pending', 3.99, 0, 'Apple Pay');

-- The system awards them 10 points each for their rentals.
    update members
    set points_collected = points_collected + 10
    where member_id in (204, 239, 242);

-- As they go to leave, the sales advisor tells them 
-- "You’re just one rental away from unlocking the Mystery Vault - Come back next week for a surprise pick from the secret shelf!"

-- The friends make a pact to return next Friday and let random selector decide which movie they'll watch // Comedy with an age rating >= 12:
    select movie_title
    from movies
    where genre like '%Comedy%' and age_rating >= 12
    ORDER BY RAND()
    LIMIT 1;