create database MovieStreamDB;
use MovieStreamDB;
create table movies(movie_id int primary key,
					movie_name varchar(50),
                    genre varchar(50),
                    language varchar(50),
                    rating decimal(2,1),
                    duration_min int,
                    release_year int);

insert into movies(movie_id,movie_name,genre,language,rating,duration_min,release_year) values(101,"Leo","Action","Tamil",8.2,164,2023);
insert into movies(movie_id,movie_name,genre,language,rating,duration_min,release_year) values(102,"Premalu","romance","malayalam",8.5,156,2024),
																								(103,"KGF","action","Kannada",8.4,168,2018),
                                                                                                (104,"Drishyam","Thriller","malayalam",8.6,160,2013),
                                                                                                (105,"Jawan","Action","Hindi",7.4,169,2023),
                                                                                                (106,"96","Romance","Tamil",8.5,158,2018);
select * from movies;

select movie_name,rating from movies;

select distinct genre from movies;

select distinct language from movies;

select movie_name from movies order by rating desc limit 3;

select movie_name from movies order by rating desc limit 2;

select movie_name from movies where rating > 8.0;

select movie_name from movies where release_year > 2020;

select movie_name from movies where genre = "action";

select movie_name from movies order by rating desc;

select movie_name from movies order by release_year asc;

select movie_name,max(rating) from movies group by movie_name;

select movie_name,min(duration_min) from movies group by movie_name;

select movie_name,avg(rating) from movies group by movie_name;

SELECT genre, count(*) AS MovieCount from movies group by genre;

select genre,avg(rating) from movies group by genre;

select count(*) from employee group by location having count(*) > 100;

SELECT genre, count(*) as MovieCount from movies group by genre having count(*) > 1;

SELECT language, count(*) as LanguageCount from movies group by language having count(*) > 1;








