create database lesson;
\c lesson;



----------------------------customers
drop table if exists customers;
create table customers (
    id serial primary key,
    name varchar(50) not null,
    phone_number varchar(20) unique not null
);


INSERT INTO customers (name, phone_number) VALUES 
('Ali Valiyev', '+998901110001'),
('Olim Hakimov', '+998901110002'),
('Zafar Ergashev', '+998901110003'), 
('Madina Yusupova', '+998901110004'), 
('Sardor Komilov', '+998901110005'),
('Guli Karimoa', '+998901110006'), 
('Rustam Ahmedov', '+998901110007'),
('Nodira Tolipova', '+998901110008'),
('Jasur Abduvaxobov', '+998901110009'),
('Laylo Saidova', '+998901110010'),
('Aziz Mansurov', '+998901110011'),
('Malika Aliyeva', '+998901110012'),
('Bekzod Rahimov', '+998901110013'),
('Durdona Ismatova', '+998901110014'),
('Shaxzod Ikromov', '+998901110015'),
('Dilnoza Orifova', '+998901110016'),
('Anvar Sobirov', '+998901110017'),
('Zuhra Tursunova', '+998901110018'),
('Bobur Umidov', '+998901110019'),
('Kamola Ganiyeva', '+998901110020'),
('Farhod Mamadaliyev', '+998901110021'),
('Nilufar Azimova', '+998901110022'),
('Sanjar Bozorov', '+998901110023'),
('Shahlo Norova', '+998901110024'),
('Elyor Toirov', '+998901110025'),
('Umida Yoqubova', '+998901110026'),
('Otabek Shokirov', '+998901110027'),
('Feruza Mirzayeva', '+998901110028'),
('Javohir Husanov', '+998901110029'),
('Gulnoza Karimova', '+998901110030'),
('Abror Qodirov', '+998901110031'),
('Sevara Islomova', '+998901110032'),
('Sherzod Aminov', '+998901110033'),
('Mohira Akramova', '+998901110034'),
('Hamid Boltayev', '+998901110035'),
('Shirin Nazarova', '+998901110036'),
('Mansur Fayziyev', '+998901110037'),
('Munira Jamilova', '+998901110038'),
('Ravshan Hamroyev', '+998901110039'),
('Iroda Obidova', '+998901110040'),
('Botir Soliyev', '+998901110041'),
('Rayxon Jalolova', '+998901110042'),
('Mirali Sharipov', '+998901110043'),
('Nargiza Raxmonova', '+998901110044'),
('Iskandar Karimov', '+998901110045'),
('Go''zal Usmonova', '+998901110046'),
('Doston Nosirov', '+998901110047'),
('Lobar Odilova', '+998901110048'),
('Akmal Toshmatov', '+998901110049'),
('Zilola Eshonova', '+998901110050');



--------------------products
drop table if exist products;
create table products (
    id serial primary key,
    title varchar(100) not null,
    price int not null
);


INSERT INTO products (title, price) VALUES 
('Noutbuk HP', 8500000), ('Monitor Samsung 24', 1800000), ('Klaviatura RGB', 250000), ('Sichqoncha Logitech', 120000), ('Naushnik Sony', 1500000),
('Printer Canon', 2200000), ('USB Fleshka 64GB', 75000), ('Hard Drive 1TB', 600000), ('SSD 512GB', 550000), ('Video Karta RTX 3060', 4500000),
('Protsessor i5-12400', 2100000), ('Ona plata B660', 1400000), ('RAM 16GB DDR4', 450000), ('Blok Pitaniya 600W', 650000), ('Keys Gaming', 800000),
('Web Kamera HD', 350000), ('Mikrofon Studiyaviy', 1200000), ('Kalonka 2.1', 450000), ('UPS 650VA', 700000), ('Router TP-Link', 300000),
('Sichqoncha Gilamchasi', 45000), ('HDMI Kabel 3m', 60000), ('Kuler Protsessor', 250000), ('Termopasta', 35000), ('Monitor Podstavka', 180000),
('Smartfon Redmi Note 12', 2800000), ('Planshet Galaxy Tab', 3500000), ('Smart Soat', 450000), ('Powerbank 20000mAh', 350000), ('Simsiz Naushnik', 280000),
('Proyektor', 4200000), ('Ekran Proyektor', 600000), ('Skaner Epson', 1900000), ('Kabel Organayzer', 25000), ('Tashqi SSD 1TB', 950000),
('Grafik Planshet', 1100000), ('WiFi Adapter', 120000), ('Bluetooth Dongle', 65000), ('Sumka Noutbuk uchun', 220000), ('Tozalovchi Suyuqlik', 40000),
('Klaviatura Simsiz', 420000), ('Sichqoncha Vertikal', 280000), ('Yoritgich Chiroq', 150000), ('Kreslo Gaming', 2100000), ('Stol Computer', 1500000),
('Joystik PS5', 950000), ('O''yin Disk', 450000), ('Kabel Type-C', 55000), ('Zaryadchi Blok', 110000), ('Tashqi Akkumulyator', 180000);






------------------orders
drop table if exists orders;
create table orders (
    id serial primary key,
    customer_id int not null,
    product_id int not null,
    quantity int not null,
    constraint fk_customer_id foreign key (customer_id) references customers(id),
    constraint fk_product_id foreign key (product_id) references products(id)
);

INSERT INTO orders (customer_id, product_id, quantity) VALUES 
(1,5,1), (2,10,2), (3,15,1), (4,1,1), (5,20,3), (6,25,1), (7,30,2), (8,35,1), (9,40,5), (10,45,1),
(11,2,1), (12,7,4), (13,12,1), (14,17,1), (15,22,2), (16,27,1), (17,32,1), (18,37,2), (19,42,1), (20,47,3),
(21,3,1), (22,8,1), (23,13,2), (24,18,1), (25,23,1), (26,28,4), (27,33,1), (28,38,1), (29,43,2), (30,48,1),
(31,4,1), (32,9,2), (33,14,1), (34,19,1), (35,24,10), (36,29,1), (37,34,5), (38,39,1), (39,44,1), (40,49,2),
(41,6,1), (42,11,1), (43,16,1), (44,21,2), (45,26,1), (46,31,1), (47,36,1), (48,41,1), (49,46,1), (50,50,2),
(1,12,1), (2,22,1), (3,32,1), (4,42,1), (5,2,2), (6,7,3), (7,17,1), (8,27,1), (9,37,1), (10,47,1),
(11,1,1), (12,6,1), (13,11,2), (14,16,1), (15,21,5), (16,26,1), (17,31,1), (18,36,1), (19,41,2), (20,46,1),
(21,5,1), (22,10,1), (23,20,1), (24,30,1), (25,40,1), (26,50,1), (27,4,1), (28,9,2), (29,14,1), (30,19,1),
(31,24,3), (32,29,1), (33,34,1), (34,39,1), (35,44,1), (36,49,1), (37,3,1), (38,8,1), (39,13,2), (40,18,1),
(41,23,1), (42,28,1), (43,33,1), (44,38,1), (45,43,2), (46,48,1), (47,2,1), (48,7,1), (49,12,1), (50,17,3);



\c lesson


select c.name mijoz, p.title mahsulot, o.quantity miqdor
from orders o
join customers c on c.id = o.customer_id
join products p on p.id = o.product_id;


select p.title, o.id
from products p
left join orders o on p.id = o.product_id
where o.id is null;








-----------------2-vazifa

create database lesson_2;
\c lesson_2

create table courses (
    id serial primary key,
    title varchar(100) not null
);

INSERT INTO courses (title) VALUES 
('Dasturlash'), ('Matematika'), ('Ingliz tili'), ('Fizika'), ('Tarix');




create table students (
    id serial primary key,
    name varchar(50) not null
);

INSERT INTO students (name) VALUES 
('Ali Valiyev'), ('Vali Aliyev'), ('Gani Tojiyev'), ('Olim Hakimov'), ('Zafar Ergashev'),
('Madina Yusupova'), ('Sardor Komilov'), ('Guli Karimova'), ('Rustam Ahmedov'), ('Nodira Tolipova'),
('Jasur Abduvaxobov'), ('Laylo Saidova'), ('Aziz Mansurov'), ('Malika Aliyeva'), ('Bekzod Rahimov'),
('Durdona Ismatova'), ('Shaxzod Ikromov'), ('Dilnoza Orifova'), ('Anvar Sobirov'), ('Zuhra Tursunova'),
('Bobur Umidov'), ('Kamola Ganiyeva'), ('Farhod Mamadaliyev'), ('Nilufar Azimova'), ('Sanjar Bozorov'),
('Shahlo Norova'), ('Elyor Toirov'), ('Umida Yoqubova'), ('Otabek Shokirov'), ('Feruza Mirzayeva'),
('Javohir Husanov'), ('Gulnoza Karimova'), ('Abror Qodirov'), ('Sevara Islomova'), ('Sherzod Aminov'),
('Mohira Akramova'), ('Hamid Boltayev'), ('Shirin Nazarova'), ('Mansur Fayziyev'), ('Munira Jamilova'),
('Ravshan Hamroyev'), ('Iroda Obidova'), ('Botir Soliyev'), ('Rayxon Jalolova'), ('Mirali Sharipov'),
('Nargiza Raxmonova'), ('Iskandar Karimov'), ('Go''zal Usmonova'), ('Doston Nosirov'), ('Lobar Odilova'),
('Akmal Toshmatov'), ('Zilola Eshonova'), ('Sanjar Toirov'), ('Nilufar Obidova'), ('Jamshid Karimov'),
('Shahzoda Olimova'), ('Davron Ergashev'), ('Munisa Rizayeva'), ('Sirojiddin Ahmedov'), ('Barno Saidova'),
('Umid Iskandarov'), ('Nigora Tursunova'), ('Shavkat Mirziyoyev'), ('Gulchehra Jamilova'), ('Xurshid Tojiyev'),
('Zulfiya Islomova'), ('Mansur Olimov'), ('Dilshod Rahimov'), ('Maftuna Azimova'), ('Sherzod Mirzayev'),
('Otabek Ganiyev'), ('Malika Yusupova'), ('Jasur Tolipov'), ('Laylo Ahmedova'), ('Azizbek Karimov'),
('Kamola Sohibova'), ('Farrux Ergashev'), ('Sevinch Mo''minova'), ('Dostonbek Tursunov'), ('Gulasal Orifova'),
('Sardorbek Aliyev'), ('Nodirabegim Mansurova'), ('Javohirbek Ismatov'), ('Zuhraxon Ikromova'), ('Shahrizoda Sobirova'),
('Boburbek Umidov'), ('Dilfuza Ganiyeva'), ('Sanjarbek Bozorov'), ('Shahlobonu Norova'), ('Elyorbek Toirov'),
('Umidaxon Yoqubova'), ('Otabekbek Shokirov'), ('Feruzaxon Mirzayeva'), ('Javohirbek Husanov'), ('Gulnozaxon Karimova'),
('Abrorbek Qodirov'), ('Sevaraxon Islomova'), ('Sherzodbek Aminov'), ('Mohiraxon Akramova'), ('Hamidbek Boltayev');




create table enrollments (
    id serial primary key,
    student_id int references students(id),
    course_id int references courses(id),
    constraint fk_student_id foreign key (student_id) references students(id),
    constraint fk_course_id foreign key (course_id) references courses(id)
);

INSERT INTO enrollments (student_id, course_id) VALUES 
(1,1), (2,2), (3,3), (4,4), (5,5), (6,1), (7,2), (8,3), (9,4), (10,5),
(11,1), (12,2), (13,3), (14,4), (15,5), (16,1), (17,2), (18,3), (19,4), (20,5),
(21,1), (22,2), (23,3), (24,4), (25,5), (26,1), (27,2), (28,3), (29,4), (30,5),
(31,1), (32,2), (33,3), (34,4), (35,5), (36,1), (37,2), (38,3), (39,4), (40,5),
(41,1), (42,2), (43,3), (44,4), (45,5), (46,1), (47,2), (48,3), (49,4), (50,5),
(51,1), (52,2), (53,3), (54,4), (55,5), (56,1), (57,2), (58,3), (59,4), (60,5),
(61,1), (62,2), (63,3), (64,4), (65,5), (66,1), (67,2), (68,3), (69,4), (70,5),
(71,1), (72,2), (73,3), (74,4), (75,5), (76,1), (77,2), (78,3), (79,4), (80,5),
(81,1), (82,2), (83,3), (84,4), (85,5), (86,1), (87,2), (88,3), (89,4), (90,5),
(91,1), (92,2), (93,3), (94,4), (95,5), (96,1), (97,2), (98,3), (99,4), (100,5);



select s.name talaba, c.title kurs
from enrollments e
join students s on s.id = e.student_id
join courses c on c.id = e.course_id;


select s.name talaba, c.title kurs
from students s
full join enrollments e on s.id = e.student_id
full join courses c on c.id = e.course_id
where s.id is null or c.id is null;