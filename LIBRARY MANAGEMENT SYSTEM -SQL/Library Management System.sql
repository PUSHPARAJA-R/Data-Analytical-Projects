create database library;
use library;

-- book table
create table books (
book_id int auto_increment,
book_name varchar(50),
book_category varchar(50),
author_name varchar(50),
date_of_arrival date,
book_status enum ("available","not available"),
primary key (book_id)
 );
 
 -- book table record
  INSERT INTO books (book_id, book_name, book_category, author_name, date_of_arrival, book_status) VALUES
(1, 'The Lost Horizon', 'Fiction', 'James Morris', '2023-02-10', 'available'),
(2, 'Quantum Shadows', 'Science Fiction', 'Lara Brooks', '2022-11-23', 'available'),
(3, 'The Art of War', 'History', 'Sun Tzu', '2020-01-15', 'not available'),
(4, 'Heart of Ice', 'Romance', 'Diane Carter', '2021-07-08', 'available'),
(5, 'Beneath the Sands', 'Adventure', 'Tom Reynolds', '2024-03-29', 'not available'),
(6, 'Silent Truths', 'Mystery', 'Clara James', '2023-06-05', 'available'),
(7, 'Rise of the Phoenix', 'Fantasy', 'Kevin Park', '2022-12-01', 'available'),
(8, 'Chasing Eternity', 'Philosophy', 'Alice Monroe', '2021-10-17', 'not available'),
(9, 'Blueprints of Reality', 'Science', 'Nathan Fields', '2020-09-22', 'available'),
(10, 'Storm Watchers', 'Thriller', 'Rita Miles', '2024-01-02', 'available'),
(11, 'Twilight Realms', 'Fantasy', 'George Hill', '2023-04-14', 'not available'),
(12, 'History Rewritten', 'History', 'Sandra Lane', '2022-05-25', 'available'),
(13, 'Dreams and Dust', 'Poetry', 'Martin Steele', '2023-09-30', 'available'),
(14, 'The Broken Circle', 'Mystery', 'Olivia Craig', '2021-12-12', 'not available'),
(15, 'Echoes of Silence', 'Drama', 'Frank Douglas', '2020-06-20', 'available'),
(16, 'The Binary Curse', 'Science Fiction', 'Leo Nash', '2024-02-16', 'available'),
(17, 'Garden of Shadows', 'Fiction', 'Rachel Bloom', '2023-07-01', 'not available'),
(18, 'Lost in the Light', 'Biography', 'Samuel Kent', '2021-05-10', 'available'),
(19, 'Wings of Glass', 'Romance', 'Tina Roberts', '2020-03-19', 'available'),
(20, 'Tides of Time', 'Science Fiction', 'Brian Cole', '2023-08-11', 'available'),
(21, 'Fading Footprints', 'Mystery', 'Harriet Wells', '2022-10-05', 'not available'),
(22, 'Realm of Ashes', 'Fantasy', 'Eric Stone', '2024-04-20', 'available'),
(23, 'Living Legends', 'Non-Fiction', 'Nina Howard', '2020-08-13', 'available'),
(24, 'The Final Algorithm', 'Science', 'Trevor Blake', '2023-01-25', 'not available'),
(25, 'Ashes of Tomorrow', 'Drama', 'Sophie Graham', '2022-06-18', 'available'),
(26, 'Of Myths and Men', 'Fantasy', 'Greg Burns', '2021-03-03', 'available'),
(27, 'Bitter Harvest', 'Thriller', 'Ann Kelly', '2023-10-21', 'available'),
(28, 'Parallel Lines', 'Science Fiction', 'Mason Lee', '2020-11-30', 'not available'),
(29, 'Paths Unknown', 'Adventure', 'Joan Briggs', '2022-02-09', 'available'),
(30, 'Fractured Earth', 'Science', 'Henry Doyle', '2024-06-06', 'not available'),
(31, 'Where the River Ends', 'Fiction', 'Monica Ray', '2021-01-01', 'available'),
(32, 'Cold Steel Heart', 'Romance', 'Tommy Grant', '2023-03-28', 'available'),
(33, 'Silent Screams', 'Mystery', 'Helen Ward', '2020-12-12', 'not available'),
(34, 'Infinite Loops', 'Science Fiction', 'Carl Jacobs', '2021-11-05', 'available'),
(35, 'Fire and Fury', 'Fantasy', 'Andrea Blake', '2022-07-09', 'available'),
(36, 'Torn Pages', 'Drama', 'Victor Lane', '2023-05-15', 'available'),
(37, 'Distant Stars', 'Science Fiction', 'Natalie Cross', '2020-04-11', 'not available'),
(38, 'After the Fall', 'Fiction', 'Derek Holmes', '2021-09-26', 'available'),
(39, 'Darkened Skies', 'Fantasy', 'Elaine York', '2022-01-20', 'available'),
(40, 'Unwritten Rules', 'Non-Fiction', 'Craig Peters', '2023-02-03', 'available'),
(41, 'Beyond the Mirror', 'Fantasy', 'Wendy Rhodes', '2024-07-17', 'not available'),
(42, 'The Mind’s Prison', 'Philosophy', 'Isaac Lee', '2020-05-07', 'available'),
(43, 'Frozen Empire', 'History', 'Douglas Stone', '2023-06-19', 'available'),
(44, 'Wanderer’s Path', 'Adventure', 'Debra Cook', '2022-09-23', 'available'),
(45, 'Fragments of Fire', 'Fiction', 'Logan Myers', '2021-08-08', 'not available'),
(46, 'Threads of Fate', 'Romance', 'Fiona Grant', '2020-02-14', 'available'),
(47, 'Shadows Rising', 'Fantasy', 'Zoe Palmer', '2022-11-30', 'available'),
(48, 'Glass Horizon', 'Science Fiction', 'Philip Ross', '2024-05-03', 'not available'),
(49, 'Reckoning Day', 'Thriller', 'Kendra Thomas', '2021-04-04', 'available'),
(50, 'The Infinite Thread', 'Philosophy', 'Owen Shaw', '2023-12-09', 'available');

-- Publisher table
create table publishers (
pub_id int,
pub_name varchar(50),
pub_address varchar (50),
book_id int,
foreign key (book_id) references books(book_id)
);

-- Publishers table record
INSERT INTO publishers (pub_id, pub_name, pub_address, book_id) VALUES
(101, 'Pearson Publishing', '123 Main St, NY', 1),
(102, 'Harper Books', '456 Oak Ave, CA', 2),
(103, 'Random House', '789 Pine Rd, TX', 3),
(104, 'Penguin Books', '321 Elm St, IL', 4),
(105, 'Simon & Schuster', '654 Cedar Blvd, FL', 5),
(106, 'Oxford Press', '987 Birch Ln, MA', 6),
(107, 'Macmillan Publishers', '234 Willow Dr, WA', 7),
(108, 'Scholastic Inc.', '345 Maple Ct, NJ', 8),
(109, 'Houghton Mifflin', '567 Aspen St, CO', 9),
(110, 'Cengage Learning', '890 Spruce Rd, AZ', 10),
(111, 'Wiley Publishing', '111 Fir St, NV', 11),
(112, 'Bloomsbury', '222 Hemlock Ln, OR', 12),
(113, 'Springer', '333 Magnolia Dr, GA', 13),
(114, 'Elsevier', '444 Redwood St, PA', 14),
(115, 'McGraw-Hill', '555 Poplar Blvd, VA', 15),
(116, 'Thomson Reuters', '666 Chestnut Rd, MI', 16),
(117, 'Academic Press', '777 Dogwood Ln, OH', 17),
(118, 'Sage Publications', '888 Walnut Ct, NC', 18),
(119, 'MIT Press', '999 Larch Ave, CT', 19),
(120, 'Dover Publications', '121 Maple Ave, TN', 20),
(121, 'Vintage Books', '131 Pine Dr, WI', 21),
(122, 'Blackwell Publishing', '141 Oak St, MO', 22),
(123, 'CRC Press', '151 Cedar Ln, MN', 23),
(124, 'Norton & Company', '161 Elm Rd, LA', 24),
(125, 'Palgrave Macmillan', '171 Spruce Dr, AL', 25),
(126, 'Farrar Straus & Giroux', '181 Birch Blvd, KY', 26),
(127, 'Kensington Publishing', '191 Willow Ct, SC', 27),
(128, 'Zed Books', '201 Magnolia Ave, OK', 28),
(129, 'Verso Books', '211 Redwood Rd, KS', 29),
(130, 'Tor Books', '221 Poplar Dr, AR', 30),
(131, 'Hay House', '231 Hemlock St, MS', 31),
(132, 'Chronicle Books', '241 Chestnut Ave, NM', 32),
(133, 'Melville House', '251 Dogwood Blvd, NE', 33),
(134, 'Seven Stories Press', '261 Walnut Rd, IA', 34),
(135, 'Workman Publishing', '271 Larch Ln, ID', 35),
(136, 'Beacon Press', '281 Maple Ct, NH', 36),
(137, 'Counterpoint Press', '291 Pine Blvd, ME', 37),
(138, 'Island Press', '301 Oak Ave, ND', 38),
(139, 'Berrett-Koehler', '311 Cedar St, SD', 39),
(140, 'Manhattan Publishing', '321 Elm Dr, MT', 40),
(141, 'PublicAffairs', '331 Spruce Ct, WV', 41),
(142, 'New Press', '341 Birch Ave, DE', 42),
(143, 'Arcade Publishing', '351 Willow Rd, RI', 43),
(144, 'Skyhorse Publishing', '361 Magnolia Ln, VT', 44),
(145, 'TarcherPerigee', '371 Redwood Ct, WY', 45),
(146, 'Prometheus Books', '381 Poplar St, DC', 46),
(147, 'Akashic Books', '391 Hemlock Dr, HI', 47),
(148, 'Clairview Books', '401 Chestnut Blvd, AK', 48),
(149, 'New Directions', '411 Dogwood Ave, UT', 49),
(150, 'Graywolf Press', '421 Walnut Rd, IN', 50);

-- Borrowrers table
create table borrowers (
borrow_cardno int not null primary key,
borrow_join_date date,
borrow_name varchar(25),
borrow_age int,
borrow_mobileno bigint,
borrow_emailid varchar(100),
borrow_address varchar(100),
borrow_fees double
);

-- Borrowers table rocord
INSERT INTO borrowers (borrow_cardno,borrow_join_date,borrow_name, borrow_age,borrow_mobileno,borrow_emailid,borrow_address,borrow_fees) VALUES
(1, '2022-01-10', 'Alice Martin', 23, 9876543210, 'alice.martin@example.com', '123 Main St, NY', 15.00),
(2, '2021-05-22', 'Bob Smith', 31, 8765432109, 'bob.smith@example.com', '456 Oak Ave, CA', 12.50),
(3, '2020-11-03', 'Cathy Johnson', 27, 7654321098, 'cathy.j@example.com', '789 Pine Rd, TX', 10.00),
(4, '2023-02-18', 'David Lee', 34, 6543210987, 'david.lee@example.com', '321 Elm St, IL', 18.00),
(5, '2022-07-14', 'Eva Green', 22, 5432109876, 'eva.green@example.com', '654 Cedar Blvd, FL', 20.00),
(6, '2021-09-30', 'Frank White', 29, 4321098765, 'frank.w@example.com', '987 Birch Ln, MA', 9.50),
(7, '2020-06-17', 'Grace Hill', 35, 3210987654, 'grace.h@example.com', '234 Willow Dr, WA', 11.00),
(8, '2023-01-05', 'Henry Adams', 41, 2109876543, 'henry.adams@example.com', '345 Maple Ct, NJ', 17.25),
(9, '2022-03-11', 'Ivy Scott', 30, 1098765432, 'ivy.scott@example.com', '567 Aspen St, CO', 13.75),
(10, '2021-08-28', 'Jack Turner', 26, 9988776655, 'jack.turner@example.com', '890 Spruce Rd, AZ', 16.00),
(11, '2023-06-01', 'Kara Foster', 33, 8877665544, 'kara.f@example.com', '111 Fir St, NV', 14.00),
(12, '2020-12-10', 'Leo Carter', 28, 7766554433, 'leo.carter@example.com', '222 Hemlock Ln, OR', 8.50),
(13, '2021-04-19', 'Mia Brooks', 24, 6655443322, 'mia.b@example.com', '333 Magnolia Dr, GA', 9.75),
(14, '2022-10-23', 'Noah Bennett', 36, 5544332211, 'noah.b@example.com', '444 Redwood St, PA', 18.50),
(15, '2023-07-12', 'Olivia Cox', 21, 4433221100, 'olivia.cox@example.com', '555 Poplar Blvd, VA', 20.00),
(16, '2021-03-03', 'Paul Ross', 38, 3322110099, 'paul.ross@example.com', '666 Chestnut Rd, MI', 11.00),
(17, '2020-05-15', 'Quinn Ray', 29, 2211009988, 'quinn.r@example.com', '777 Dogwood Ln, OH', 7.25),
(18, '2022-01-25', 'Rose Lane', 32, 1100998877, 'rose.lane@example.com', '888 Walnut Ct, NC', 13.50),
(19, '2023-09-07', 'Steve Diaz', 27, 9998887776, 'steve.d@example.com', '999 Larch Ave, CT', 12.00),
(20, '2021-11-30', 'Tina Shaw', 25, 8887776665, 'tina.s@example.com', '121 Maple Ave, TN', 16.25),
(21, '2020-08-02', 'Uma Gill', 40, 7776665554, 'uma.gill@example.com', '131 Pine Dr, WI', 14.00),
(22, '2023-03-18', 'Victor Nash', 31, 6665554443, 'victor.n@example.com', '141 Oak St, MO', 10.50),
(23, '2022-05-09', 'Wendy Kim', 26, 5554443332, 'wendy.k@example.com', '151 Cedar Ln, MN', 11.25),
(24, '2021-01-29', 'Xander Holt', 37, 4443332221, 'xander.h@example.com', '161 Elm Rd, LA', 17.00),
(25, '2020-09-05', 'Yara Neal', 28, 3332221110, 'yara.n@example.com', '171 Spruce Dr, AL', 8.75),
(26, '2023-04-22', 'Zane Fox', 34, 2221110009, 'zane.fox@example.com', '181 Birch Blvd, KY', 19.00),
(27, '2022-12-12', 'Amy Hunt', 23, 1110009998, 'amy.h@example.com', '191 Willow Ct, SC', 15.00),
(28, '2021-07-06', 'Ben Cole', 30, 9990008887, 'ben.c@example.com', '201 Magnolia Ave, OK', 14.25),
(29, '2020-02-17', 'Cara Moon', 22, 8881112223, 'cara.m@example.com', '211 Redwood Rd, KS', 13.00),
(30, '2023-10-10', 'Dean Pike', 39, 7772223334, 'dean.p@example.com', '221 Poplar Dr, AR', 12.75),
(31, '2021-06-21', 'Ella Rowe', 27, 6663334445, 'ella.r@example.com', '231 Hemlock St, MS', 11.00),
(32, '2022-02-08', 'Finn West', 25, 5554445556, 'finn.w@example.com', '241 Chestnut Ave, NM', 9.25),
(33, '2020-11-14', 'Gina York', 33, 4445556667, 'gina.y@example.com', '251 Dogwood Blvd, NE', 10.50),
(34, '2023-05-01', 'Harry Voss', 29, 3336667778, 'harry.v@example.com', '261 Walnut Rd, IA', 8.00),
(35, '2021-09-27', 'Isla Watts', 31, 2227778889, 'isla.w@example.com', '271 Larch Ln, ID', 15.25),
(36, '2022-06-04', 'Jake Reed', 36, 1118889990, 'jake.r@example.com', '281 Maple Ct, NH', 16.50),
(37, '2020-04-11', 'Kate Stone', 28, 9999990001, 'kate.s@example.com', '291 Pine Blvd, ME', 18.75),
(38, '2023-08-15', 'Liam Black', 26, 8888881112, 'liam.b@example.com', '301 Oak Ave, ND', 9.00),
(39, '2021-02-13', 'Maya Fields', 32, 7777772223, 'maya.f@example.com', '311 Cedar St, SD', 13.00),
(40, '2022-11-26', 'Nate Bell', 30, 6666663334, 'nate.b@example.com', '321 Elm Dr, MT', 17.50),
(41, '2020-07-19', 'Opal Wynn', 27, 5555554445, 'opal.w@example.com', '331 Spruce Ct, WV', 12.25),
(42, '2023-03-02', 'Pete Yang', 29, 4444445556, 'pete.y@example.com', '341 Birch Ave, DE', 10.00),
(43, '2021-10-09', 'Quincy Lowe', 35, 3333336667, 'quincy.l@example.com', '351 Willow Rd, RI', 9.50),
(44, '2022-04-13', 'Rita North', 24, 2222227778, 'rita.n@example.com', '361 Magnolia Ln, VT', 11.75),
(45, '2020-03-07', 'Sam Ortiz', 38, 1111118889, 'sam.o@example.com', '371 Redwood Ct, WY', 14.00),
(46, '2023-12-16', 'Tara Yost', 25, 9998887770, 'tara.y@example.com', '381 Poplar St, DC', 10.50),
(47, '2021-08-29', 'Uma Blake', 31, 8887776661, 'uma.b@example.com', '391 Hemlock Dr, HI', 12.00),
(48, '2022-09-16', 'Vik Reed', 28, 7776665552, 'vik.r@example.com', '401 Chestnut Blvd, AK', 13.75),
(49, '2020-12-03', 'Willa Dean', 29, 6665554443, 'willa.d@example.com', '411 Dogwood Ave, UT', 11.25),
(50, '2023-06-27', 'Xenia Cruz', 26, 5554443334, 'xenia.c@example.com', '421 Walnut Rd, IN', 15.00);

-- Lending table
create table lending (
lending_cardno int,
lending_book_id int,
comment set ("check out","return","renewal"),
checkoutdate date,
duedate date,
renewaldate date ,
returndate date,
foreign key (lending_book_id) references books(book_id) 
);

-- Lending table record
INSERT INTO lending (lending_cardno, lending_book_id, comment, checkoutdate, duedate, renewaldate, returndate) VALUES
(1, 1, 'check out', '2025-01-05', '2025-01-20', NULL, NULL),
(2, 2, 'return', '2025-02-01', '2025-02-16', NULL, '2025-02-15'),
(3, 3, 'renewal', '2025-03-10', '2025-03-25', '2025-03-24', NULL),
(4, 4, 'return', '2025-01-12', '2025-01-27', NULL, '2025-01-26'),
(5, 5, 'check out', '2025-02-14', '2025-03-01', NULL, NULL),
(6, 6, 'return', '2025-03-02', '2025-03-17', NULL, '2025-03-16'),
(7, 7, 'check out', '2025-03-20', '2025-04-04', NULL, NULL),
(8, 8, 'renewal', '2025-04-01', '2025-04-16', '2025-04-15', NULL),
(9, 9, 'return', '2025-01-25', '2025-02-09', NULL, '2025-02-08'),
(10, 10, 'check out', '2025-05-10', '2025-05-25', NULL, NULL),
(11, 11, 'return', '2025-04-05', '2025-04-20', NULL, '2025-04-19'),
(12, 12, 'check out', '2025-05-15', '2025-05-30', NULL, NULL),
(13, 13, 'return', '2025-06-01', '2025-06-16', NULL, '2025-06-15'),
(14, 14, 'check out', '2025-06-10', '2025-06-25', NULL, NULL),
(15, 15, 'renewal', '2025-07-01', '2025-07-16', '2025-07-15', NULL),
(16, 16, 'check out', '2025-07-05', '2025-07-20', NULL, NULL),
(17, 17, 'return', '2025-07-10', '2025-07-25', NULL, '2025-07-24'),
(18, 18, 'check out', '2025-07-15', '2025-07-30', NULL, NULL),
(19, 19, 'return', '2025-07-20', '2025-08-04', NULL, '2025-08-03'),
(20, 20, 'check out', '2025-07-25', '2025-08-09', NULL, NULL),
(21, 21, 'return', '2025-07-30', '2025-08-14', NULL, '2025-08-13'),
(22, 22, 'check out', '2025-08-01', '2025-08-16', NULL, NULL),
(23, 23, 'renewal', '2025-08-02', '2025-08-17', '2025-08-16', NULL),
(24, 24, 'check out', '2025-08-03', '2025-08-18', NULL, NULL),
(25, 25, 'return', '2025-08-04', '2025-08-19', NULL, '2025-08-18'),
(26, 26, 'check out', '2025-08-05', '2025-08-20', NULL, NULL),
(27, 27, 'return', '2025-08-06', '2025-08-21', NULL, '2025-08-20'),
(28, 28, 'check out', '2025-08-07', '2025-08-22', NULL, NULL),
(29, 29, 'renewal', '2025-08-08', '2025-08-23', '2025-08-22', NULL),
(30, 30, 'check out', '2025-08-09', '2025-08-24', NULL, NULL),
(31, 31, 'return', '2025-08-10', '2025-08-25', NULL, '2025-08-24'),
(32, 32, 'check out', '2025-08-11', '2025-08-26', NULL, NULL),
(33, 33, 'return', '2025-08-12', '2025-08-27', NULL, '2025-08-26'),
(34, 34, 'check out', '2025-08-13', '2025-08-28', NULL, NULL),
(35, 35, 'return', '2025-08-14', '2025-08-29', NULL, '2025-08-28'),
(36, 36, 'check out', '2025-08-15', '2025-08-30', NULL, NULL),
(37, 37, 'return', '2025-08-16', '2025-08-31', NULL, '2025-08-30'),
(38, 38, 'check out', '2025-08-17', '2025-09-01', NULL, NULL),
(39, 39, 'return', '2025-08-18', '2025-09-02', NULL, '2025-09-01'),
(40, 40, 'check out', '2025-08-19', '2025-09-03', NULL, NULL),
(41, 41, 'return', '2025-08-20', '2025-09-04', NULL, '2025-09-03'),
(42, 42, 'check out', '2025-08-21', '2025-09-05', NULL, NULL),
(43, 43, 'return', '2025-08-22', '2025-09-06', NULL, '2025-09-05'),
(44, 44, 'check out', '2025-08-23', '2025-09-07', NULL, NULL),
(45, 45, 'return', '2025-08-24', '2025-09-08', NULL, '2025-09-07'),
(46, 46, 'check out', '2025-08-25', '2025-09-09', NULL, NULL),
(47, 47, 'return', '2025-08-26', '2025-09-10', NULL, '2025-09-09'),
(48, 48, 'check out', '2025-08-27', '2025-09-11', NULL, NULL),
(49, 49, 'renewal', '2025-08-28', '2025-09-12', '2025-09-11', NULL),
(50, 50, 'check out', '2025-08-29', '2025-09-13', NULL, NULL);

-- Reterival command
-- (ques-1) LIST OF PUBLISHER AND  THEIR BOOKS KEPT IN THE LIBRARY
-- Query
select p.pub_name,b.book_name from publishers p join books b on p.book_id=b.book_id;

-- (ques-2) WHO ARE THE MEMBER IN THE LIBRARY AND WHAT ARE THE BOOKS THEY HAVE BORROWED
-- Query
select b.book_name,brw.borrow_name from books b join borrowers brw on borrow_cardno=book_id;

 -- (ques-3) NEW ARRIVALS OF THE BOOK WHICH CAME IN THIS YEAR
 -- Query
select book_name, author_name,year(date_of_arrival)as year from Books where year(date_of_arrival)='2024';

-- (ques-4) WHICH ARE THE BOOKS LIST WHICH HAS TO BE RETURN TO THE LIBRARY THIS MONTH AND WHO ARE THE MEMBERS TO GIVE INFORMATION
 -- Query
 select brw.borrow_name,b.book_name,l.returndate from borrowers brw join lending l on brw.borrow_cardno=l.lending_cardno
join books b on  l.lending_book_id=b.book_id where extract(month from l.returndate)=8;

-- (ques-5) WHAT ARE THE BOOKS HAS BEEN CHECKEDOUT
-- Query
select b.book_name,l.checkoutdate from books b join lending l on b.book_id=l.lending_book_id where l.comment='check out';

-- (ques - 6) WHAT ARE THE BOOKS ARE  AVAILABLE IN ROMANTIC CATEGORY
-- Query
select book_name,book_category from books where book_category='romance' and book_status='Available';

-- (ques-7) WHAT ARE THE BOOKS NOT ARE AVAILABLE IN LIBRARY
-- Query
select book_category,COUNT(book_category)as total from books where book_status='Not Available' group by book_category order by book_category;

-- (ques - 8) WHAT ARE THE BOOKS ARE AVAILABLE IN LIBRARY
-- Query
select book_name as Available_book,book_category,author_name from books where book_status='Available' order by book_category; 

-- (ques-9) PREPARE THE LATEST REPORT BORROWER NAME,CHECKOUTDATE,RETURNDATE,PUBLISHER NAME
-- Query
select brw.borrow_name,b.book_name,p.pub_name,l.checkoutdate,l.returndate from borrowers brw join lending l on brw.borrow_cardno=l.lending_cardno 
join books b on b.book_id=l.lending_book_id join publishers p on b.book_id=p.book_id;


