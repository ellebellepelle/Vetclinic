-- ------Del A!!--------

-- Anna Berg finns med på tre ställen, om jag vill updatera hennes tel nr tex så måste jag göra det
-- på alla hennes raden så om jag missar nån så har hon även kvar sitt gamla nummer.
-- Det kallas uppdateringsanomali.

drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner (
    id int auto_increment primary key,
    name varchar(255) not null,
    phone varchar(255) not null unique
);

create table pet (
    id int auto_increment primary key,
    name varchar(255) not null,
    species varchar(255) not null,
    owner_id int,
    foreign key (owner_id) references owner(id)
);

create table visit (
    id int auto_increment primary key,
    visit_date date not null,
    diagnosis varchar(255),
    fee decimal(10,2) check (fee >= 0),
    pet_id int not null,
    foreign key (pet_id) references pet(id)
);

insert into owner (name, phone)
values
    ('Anna Berg', '0701111111'),
    ('Erik Holm', '0702222222'),
    ('Sara Lind', '0703333333'),
    ('Elise Elf', '070444444');

select * from owner;

update owner
set phone = '0704444444'
where id = 4;

select * from owner
where id = 4;

select phone from owner
where id = 4;

insert into pet (name, species, owner_id)
values
    ('Rex', 'Hund', 1),
    ('Misse', 'Katt', 1),
    ('Bella', 'Hund', 2),
    ('Pelle', 'Kanin', 3),
    ('Smulan', 'Hund', 4);

select * from pet;

-- select pet.name, owner.name --> anger vilka kolumner jag vill hämta
select pet.name, owner.name
-- from pet --> anger vilken tabell jag utgår ifrån
from pet
-- join owner --> kopplar samman tabellen pet med tabellen owner
-- on pet.owner_id = owner.id --> anger vilka kolumner som ska matcha varandra.
-- här använder jag kopplingen mellan den främmande nycklen och primärnycklen.
join owner on pet.owner_id = owner.id
-- where pet.name = 'Rex' --> gör att jag endast får information om Rex.
where pet.name = 'Rex';

-- select pet.name, owner.name --> anger vilka kolumner jag vill hämta
select pet.name, owner.name
-- from pet --> anger vilken tabell jag utgår ifrån
from pet
         -- join owner --> kopplar samman tabellen pet med tabellen owner
-- on pet.owner_id = owner.id --> anger vilka kolumner som ska matcha varandra.
-- här använder jag kopplingen mellan den främmande nycklen och primärnycklen.
         join owner on pet.owner_id = owner.id
-- utan where får jag alla djur och dess äger.

insert into visit (visit_date, diagnosis, fee, pet_id)
values
    ('2026-01-10', 'Vaccination', 450, 1),
    ('2026-03-02', 'Kloklippning', 150, 1),
    ('2026-02-14', 'Öroninflammation', 600, 2),
    ('2026-01-20', 'Hälta', 800, 3),
    ('2026-04-05', 'Kontroll', 300, 3),
    ('2026-09-16', 'Tandkontroll', 350, 4);

select * from visit;

-- Räkna antalet ägare
select count(*) from owner;

-- Räkna antalet djur
select count(*) from pet;

-- Räkna antalet besök
select count(*) from visit;

-- har skrivit fel datum på tandkontroll med pet_id 4
select id, visit_date from visit;
update visit
set visit_date = '2026-02-28'
where id = 6;
select * from visit;

-- gör alla i samma
select
    (select count(*) from owner),
    (select count(*) from pet),
    (select count(*) from visit);
-- snyggar till kolumnnamnen
select
    (select count(*) from owner) as antal_agare,
    (select count(*) from pet) as antal_djur,
    (select count(*) from visit) as antal_besök;


-- ------Del B!!--------
-- Eftersom att jag la till tabellernas regler redan när jag creatade tabellerna
-- så behöver jag inte göra någon alter nu, jag visar ist dem för att kontrollera.
show create table owner;
-- jag kan också klicka på databasen till höger i intelliJ och välja rätt tabell
-- och se under den på indexes att owner har uique på phone.
show create table pet;
show create table visit;
-- samma här i intelliJ databasen, under visit-tabellen hittar jag checks och ser att
-- visit_chk_1 ('fee >= 0')
-- Hade jag behövt göra alter hade det sett ut såhär:
-- alter table owner
-- add unique (phone);

-- Försöker lägga till ett djur som har en koppling till en ägare som inte finns
-- för jag har ingen ägare med id 20.
insert into pet (name, species, owner_id)
value
    ('Nikita', 'Världens sötaste hund', 20);
-- FELMEDDELANDE:
-- [23000][1452] Cannot add or update a child row: a foreign key constraint fails
-- (`vetclinic`.`pet`, CONSTRAINT `pet_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `owner` (`id`))

-- Försöker lägga in ett negativt belopp. Går inte eftersom jag har en check på att
-- fee ska va 0 eller högre.
insert into visit (visit_date, diagnosis, fee, pet_id)
values (
    '2026-08-25', 'Snuva', -80, 5
    );
-- FELMEDDELNADE:
-- [HY000][3819] Check constraint 'visit_chk_1' is violated.

start transaction;
select * from information_schema.innodb_trx;
insert into owner (name, phone)
value ('Gilli','0706666666');
select * from owner;
-- Gillis fick id 5
select * from pet;
-- smulan har id 5
update pet
set owner_id = 5
where id = 5;
commit;


-- ------Del C!!--------