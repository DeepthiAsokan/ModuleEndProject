/* Creating Database*/
create database salestrends;

/* Creating the Table - learners*/
use salestrends;
create table learners
	(learner_id int Primary Key,
	full_name varchar(20),
	Country varchar(20)
    );

/* Creating the Table - courses*/
use salestrends;
create table courses
	( course_id int Primary Key,
	course_name varchar(20),
	category varchar(20),
	unit_price int
    );
    
/* Creating the Table -  purchases*/
use salestrends;
create table purchases
	(purchase_id int,
	learner_id int,
	course_id int,
	Quantity int,
	purchase_date date,
    primary key(purchase_id,learner_id,course_id),
    foreign key(learner_id) references learners(learner_id),
    foreign key(course_id) references courses(course_id)
    );
    
/* Inserting the Values - Learners*/
use salestrends;
insert into learners(learner_id,full_name,Country) values
(101, 'Ajay','India'),
(102,'Boddy','India'),
(103,'Clara','India'),
(104,'Devilin','India'),
(105,'Edvin','India'),
(106,'Fraha','India');

/*Inserting the values - courses*/
use salestrends;
insert into courses(course_id,course_name,category,unit_price) values 
(1,'AI','online',30000),
(2,'Clound Computing','online',40000),
(3,'Data Science','Both',45000),
(4,'Data Analyst','offline',35000);

/* Inserting the Values-  purchases*/
use salestrends; 
insert into purchases(purchase_id,learner_id,course_id,Quantity,purchase_date) values
(10,101,3,1,'2025-06-01'),
(20,102,1,2,'2025-03-01'),
(30,103,4,2,'2025-02-15'),
(40,104,2,1,'2025-07-01'),
(50,105,1,1,'2025-04-02'),
(60,106,4,2,'2025-05-01');

/* Data Exploration in Joins - Total Revenue & Highest Total Spend*/
use salestrends; 
SELECT 
    l.learner_id,
    l.full_name,
    SUM(c.unit_price * p.Quantity) AS total_revenue
		FROM learners l
		LEFT JOIN purchases p 
		ON l.learner_id = p.learner_id
		LEFT JOIN courses c
		ON p.course_id = c.course_id
		GROUP BY 
		l.learner_id, l.full_name
		ORDER BY 
		total_revenue DESC LIMIT 3;

/*Combine learner, course, and purchase data*/
use salestrends; 
select l.learner_id,l.full_name,l.Country,
	   c.course_id,c.course_name,c.category,c.unit_price,
       p.purchase_id,
       (p.quantity*c.unit_price) As Total_Amount
       from purchases p
       Join learners l
       on p.learner_id=l.learner_id
       Join courses c 
       on p.course_id=c.course_id
       order by p.purchase_date desc;
       
/*Display each learner’s purchase details (course name, category, quantity, total amount, and purchase date)*/
use salestrends; 
select c.course_name,c.category,
	   p.quantity,
	   (p.quantity*c.unit_price) As Total_Amount,
       p.purchase_date
       from purchases p
       Join courses c 
       on p.course_id=c.course_id
       order by p.purchase_date desc;
/* Display each learner’s total spending (quantity × unit_price) along with their country*/
use salestrends;
select (p.quantity*c.unit_price) As Total_Spend,
        l.country
       from purchases p
       Join courses c 
       on p.course_id=c.course_id
       Join learners l
       on p.learner_id=l.learner_id
	   order by Total_Spend;
      

select * from courses;
select * from learners;
select * from purchases;

/*Find the top 3 most purchased courses based on total quantity sold*/

use salestrends;
SELECT 
    course_id,
    (SELECT course_name 
     FROM courses c 
     WHERE c.course_id = p.course_id) AS course_name,
    SUM(Quantity) AS total_quantity_sold
FROM purchases p
GROUP BY course_id
ORDER BY total_quantity_sold DESC
LIMIT 3;

 /*Show each course category’s total revenue and the number of unique 
 learners who purchased from that category*/
 
 use salestrends;
 SELECT 
    c.category,
    SUM(p.Quantity * c.unit_price) AS total_revenue,
    COUNT(DISTINCT p.learner_id) AS unique_learners
FROM purchases p
JOIN courses c 
    ON p.course_id = c.course_id
GROUP BY c.category;

/* List all learners who have purchased courses from more than one category*/
use salestrends;
SELECT 
    l.learner_id,
    l.full_name,
    COUNT(c.category) AS category_count
FROM purchases p
JOIN courses c 
    ON p.course_id = c.course_id
JOIN learners l
    ON p.learner_id = l.learner_id
GROUP BY 
    l.learner_id, l.full_name
HAVING 
    COUNT(DISTINCT c.category) > 1;
    
/* Identify courses that have not been purchased at all*/

use salestrends;
insert into courses(course_id,course_name,category,unit_price) values 
(5,'Financial Analyst','online',35000),
(6,'Marketing Excutive','online',44000);

use salestrends;
SELECT 
    c.course_id,
    c.course_name,
    c.category,
    c.unit_price
FROM courses c
LEFT JOIN purchases p 
    ON c.course_id = p.course_id
WHERE p.course_id IS NULL;

