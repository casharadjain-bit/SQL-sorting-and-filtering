DROP TABLE book;
CREATE TABLE IF NOT EXISTS book(
bID integer PRIMARY KEY,
title text NOT NULL,
genre text NOT NULL,
rating real NOT NULL,
pages integer NOT NULL,
pyear integer NOT NULL);

INSERT into book (bID,title,genre,rating,pages,pyear) VALUES
(001,"percy jackson","fantasy",7.9,200,2012),
(002,"harry potter","fantasy",9,267,2011),
(003,"days at torunka cafe","fiction",8.3,156,2018),
(004,"one piece","fantasy",8.5,180,1997),
(005,"atomic habits","motivatoinal",7.9,260,2014);

select * from book;

select rating from book order by rating ASC;

select rating from book order by rating desc;

select genre,rating from book order by genre asc, rating desc;

select rating from book order by rating desc limit 3;

select pyear, title from book order by pyear asc limit 5;

select genre, count(*) from book group by genre;

select genre, count(*) from book;

select genre, sum(pages),avg(rating) from book group by genre;

select genre, count(*) from book group by genre having count(*) >2;

select genre avg(rating) from book group by genre having avg(rating) >8.5;














