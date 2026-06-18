
# BUISNESS PROBLEMS:
# Q1. FROM DIFFERENT PAYMENT METHOD AND NUMBER OF TRANSACTIONS , NUMBER OF QTY SOLD

SELECT 
     payment_method,
     COUNT(*) as no_payments,
     SUM(quantity) as no_qty_sold
FROM walmart
GROUP BY payment_method

# Q2. IDENTIFY THE HIGHEST RATED CATEGORY IN EACH BRANCH , DISPLAYING THE BRANCH, CATEGORY, AVG RATING 

SELECT branch, category, AVG(rating) AS avg_rating 
FROM walmart 
GROUP BY branch, category;

# Q3. IDENTIFY THE BUSIEST DAY OF HT BRANCH BASED ON THE NUMBER OF TRANSACTIONS 

 SELECT 
    branch, 
    DAYNAME(STR_TO_DATE(date, '%d/%m/%Y')) AS day_name, 
    COUNT(*) AS no_transactions
FROM walmart
GROUP BY branch, day_name
ORDER BY branch, no_transactions DESC;


# Q4. Calculate the total quantity of items sold per payment method , list_payment and total quantity 

SELECT 
    payment_method, 
    SUM(quantity) AS total_qty_sold
FROM walmart
GROUP BY payment_method;


# Q5. DETERMINE THE AVERAGE , MINIMUM , AND MAXIMUM RATING CATEGORY FOR EACH CITY . LIST THE CITY , average_rating , min_rating , max_rating.
SELECT 
    city,
    category,
    AVG(rating) AS average_rating, 
    MIN(rating) AS min_rating, 
    MAX(rating) AS max_rating
FROM walmart
GROUP BY city,category;