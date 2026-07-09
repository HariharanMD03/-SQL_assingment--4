create database school_db;
use school_db;

create table student_marks(
  student_id int,
  student_name varchar(50),
  subject varchar(30),
  marks int
);

insert into student_marks values
(1,'hari','Maths',85),
(2,'Arun','Maths',90),
(3,'Rakesh','Science',75),
(4,'Ani','Science',80),
(5,'Rahul','English',88),
(6,'Avan','English',92);

select subject, sum(marks) as total_marks, avg(marks) as average_marks
from student_marks
group by subject;

select 
  max(marks) as highest_marks,
  min(marks) as lowest_marks,
  avg(marks) as average_marks
from student_marks;

create table food(
  food_item varchar(50),
  category varchar(30),
  price decimal(6,2)
);

insert into food values
('Biscuit','Snacks',50.00),
('Samosa','Snacks',30.00),
('Pizza','Fast Food',250.00),
('Sandwich','Fast Food',80.00),
('Ice Cream','Dessert',60.00),
('Cake','Dessert',150.00),
('Coffee','Beverages',40.00);

select * from food;

select category, food_item, price
from food
where price < 100
group by category, food_item, price
order by category;