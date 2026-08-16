use movies;
create table Act_mast(
		Act_id int auto_increment primary key,
        Act_name varchar(50) unique
        );

insert into act_mast (act_name)
select distinct act_name
from movies
order by act_name;

select * from Act_mast;

create table Lang_mast(
        Lang_id int auto_increment primary key,
        Lang_name char(50) 
        );
        
insert into Lang_mast(Lang_name)
select distinct lang 
from movies;

select * from Lang_mast;

create table Mov_det(
		Rel_year int,
        mov_name char(100),
        Lang_id int,
        Act_id int
        );
        
insert into Mov_det (
 select
		m.rel_year,
        m.mov_name,
        l.lang_id,
        a.act_id
 from movies as m
 inner join lang_mast as l
	on m.lang = l.lang_nam
 inner join  act_mast as a
	on m.act_name = a.act_name);
    
select * from mov_det;

#Display all movie details from the table.
select 
	m.rel_year,
    m.mov_name,
    a.act_name,
    l.lang_name
from mov_det as m
inner join act_mast as a
	on m.act_id = a.act_id
inner join lang_mast as l
	on m.lang_id = l.lang_id;
    
#Display only the movie_name and actor_name for all movies.
select 
	m.mov_name,
    a.act_name
from mov_det as m
inner join act_mast as a
	on m.act_id = a.act_id;
    
#Show all movies released in the year 2020.
select 
	m.rel_year,
    m.mov_name
from mov_det as m
where m.rel_year = 2020;
    
#Retrieve all movies acted by a specific actor (e.g., “Vijay”).
select 
	m.mov_name,
    a.act_name
from mov_det as m
inner join act_mast as a
	on m.act_id = a.act_id
where act_name = "Vijay";

#Show all movies in the Tamil language.
select 
	m.mov_name,
    l.lang_name
from mov_det as m
inner join lang_mast as l
	on m.lang_id = l.lang_id
where lang_name = "Tamil";

#Display distinct movie release languages.
select 
	distinct lang_name
from lang_mast;

#Show unique actor names from the table.
select 
	distinct act_name
from act_mast;


#Show all movies whose name starts with the letter ‘K’.
select 
	m.mov_name
from mov_det as m
where m.mov_name
like 'k%';

#Display all movies released between 2010 and 2020.
select 
	m.mov_name,
    m.rel_year
from mov_det as m
where m.rel_year 
between  2010 and 2020;

#Show all movies sorted by release_year in ascending order.
select 
	m.mov_name,
    m.rel_year
from mov_det as m
order by  m.rel_year asc; 

#Show all movies sorted by movie_name in alphabetical order. 
select 
	m.rel_year,
	m.mov_name,
    a.act_name,
    l.lang_name
from mov_det m
inner join act_mast as a
	on m.act_id = a.act_id
inner join lang_mast as l
	on m.lang_id = l.lang_id
order by m.mov_name asc;

#List the latest 10 movies based on release_year.
select 
	m.rel_year,
    m.mov_name
from mov_det m
order by m.rel_year desc 
limit 10;

#List old (earliest) 10 movies. 
select 
	m.mov_name,
    m.rel_year
from mov_det m
order by m.rel_year 
limit 10;

#Show movies where actor_name contains the word “Khan”.
select
	m.rel_year,
	m.mov_name,
    a.act_name
from mov_det m
inner join act_mast as a
	on m.act_id = a.act_id
where a.act_name like "%khan%";

#. Count the total number of movies in the table.
select 
	count(m.mov_name) as no_of_movies
from  mov_det m;

#Count how many movies are released in each language.
select 
	l.lang_name,
    count(m.mov_name) as no_of_movies
from mov_det m
inner join lang_mast as l
	on m.lang_id = l.lang_id
group by l.lang_name;

#Find the number of movies acted by each actor. 
select 
	a.act_name,
    count(m.mov_name) as no_oof_movies
from mov_det m
inner join act_mast as a
	on m.act_id = a.act_id
group by a.act_name;
	
#Find how many movies were released each year. 
select 
	m.rel_year,
    count(m.mov_name) as no_of_movies
from mov_det m
group by m.rel_year;
    
# Identify the year with the highest number of movie releases. 
select 
	m.rel_year,
    count(m.mov_name) as no_of_movies
from mov_det m
group by m.Rel_year
order by no_of_movies desc
limit 1;

#Find the actor who acted in the most movies. 
select
	a.act_name,
    count(m.mov_name) as no_of_movies
from mov_det m
inner join act_mast as a
	on m.act_id = a.Act_id
group by  a.Act_name
order by no_of_movies desc
limit 1;

#List languages that have more than 100 movies. 
select
	l.lang_name,
    count(m.mov_name) as no_of_movies
from mov_det m
inner join lang_mast as l
	on m.Lang_id = l.Lang_id
group by l.Lang_name
having no_of_movies > 100
order by Lang_name;

#List actors who acted in more than 10 movies
select 
	a.act_name,
    count(m.mov_name) as no_of_movies
from mov_det m
inner join act_mast as a
	on m.Act_id = a.act_id
group by a.Act_name
having no_of_movies > 100;

#Find years where more than 50 movies were released. 
select 
	m.rel_year,
    count(m.mov_name) as no_of_movies
from mov_det m
group by Rel_year
having no_of_movies > 50;

#List actors who have worked in more than 3 languages.
select 
	a.act_name,
    count(distinct l.Lang_name) as no_of_lang
from  mov_det m
inner join lang_mast as l
	on m.lang_id = l.lang_id
inner join  act_mast as a
	on m.act_id = a.act_id
group by a.act_name
having count( distinct Lang_name) > 3;o