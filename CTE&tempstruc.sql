-- Active: 1789500142875@@127.0.0.1@3306@lecture_practice

-- getting started
DROP TABLE ratings;
CREATE TABLE ratings (
  rating_id INT PRIMARY KEY,
  restaurant VARCHAR(100) NOT NULL,
  stars TINYINT NULL,
  CHECK (stars IS NULL OR (stars BETWEEN 1 AND 5))
) ENGINE=InnoDB;

CREATE TABLE sales_date (
  sale_id INT PRIMARY KEY,
  salesperson VARCHAR(50) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  INDEX idx_sales_date_salesperson (salesperson),
  INDEX idx_sales_date_amount (amount)
) ENGINE=InnoDB;


INSERT INTO ratings (rating_id, restaurant, stars) VALUES
(1, 'Cafe Aroma', 4),
(2, 'Cafe Aroma', 5),
(3, 'Pasta Hub', 3),
(4, 'Pasta Hub', 4),
(5, 'Spice Box', 5),
(6, 'Burger Barn', 4),
(7, 'Burger Barn', NULL),
(8, 'Sushi Zen', 4),
(9, 'Sushi Zen', 4),
(10, 'Taco Town', 2),
(11, 'Taco Town', 3),
(12, 'Noodle Nest', 4);

INSERT INTO sales_date (sale_id, salesperson, amount) VALUES
(101, 'Aditi', 500),
(102, 'Rahul', 300),
(103, 'Aditi', 700),
(104, 'Karan', 250),
(105, 'Neha', 900),
(106, 'Rahul', 150),
(107, 'Karan', 100),
(108, 'Ishan', 600),
(109, 'Ishan', 100),
(110, 'Neha', 200),
(111, 'Rahul', 50),
(112, 'Karan', 20);



--BASIc CTE
-- SELECT 
-- restaurant,

-- FROM ratingsFROUP BY restaurant

WITH avg_ratings AS (
  SELECT restaurant, AVG(stars) AS avg_stars
  FROM ratings
  GROUP BY restaurant
)
SELECT restaurant, avg_stars
FROM avg_ratings
WHERE avg_stars > 4.0
ORDER BY restaurant ASC;

WITH avg_ratings(restaurant,avg_stars,min_rating) AS (
SELECT restaurant,
AVG(stars) AS avg_stars,
MIN(stars) AS min_rating
FROM ratings
GROUP BY restaurant
)
SELECT restaurant,
avg_stars,
min_rating
FROM avg_ratings
WHERE avg_stars > 4.0
ORDER BY restaurant ASC;

---will continue tommorow