-- Create Restaurant table
CREATE TABLE IF NOT EXISTS Restaurant (
name TEXT,
neighborhood TEXT,
cuisine TEXT,
review REAL,
price TEXT,
health TEXT
);

-- Insert data
INSERT INTO Restaurant (name, neighborhood, cuisine, review, price, health)
VALUES

('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', ''),
('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ''),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

-- distinct nbhd
SELECT DISTINCT neighborhood
FROM Restaurant;

-- Distinct cuisine types
SELECT DISTINCT cuisine 
FROM Restaurant;

-- Chinese takeout option 
SELECT*
FROM Restaurant
WHERE cuisine = 'Chinese'

-- Restaurant with reviews 4 and above
SELECT *
FROM Restaurant
WHERE review >=4.0;

-- Italian restaurants with $$ to $$$
SELECT*
FROM Restaurant
WHERE cuisine = 'Italian'
AND PRICE IN ('$$','$$$');

-- Restaurants with exactly $$$
SELECT*
FROM Restaurant
WHERE price = '$$$'

-- Restaurant name which contains "Candy"
SELECT*
FROM Restaurant
WHERE name LIKE '%Candy%';

-- Restaurants in Midtown, Downtown or Chinatown
SELECT* FROM Restaurant
WHERE neighborhood IN ('Midtown','Downtown','Chinatown');

-- Health grade pending
SELECT* 
FROM Restaurant
WHERE health = '' OR health IS NULL;

-- Top 4 restaurants based on reviews
SELECT*
FROM Restaurant
ORDER BY review DESC
LIMIT 4;