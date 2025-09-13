-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 16, 2020 at 09:27 AM
-- Server version: 10.3.16-MariaDB
-- PHP Version: 7.3.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bakery`
--

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `id` int(12) NOT NULL,
  `user` varchar(255) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `contact` varchar(255) NOT NULL,
  `dt` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`id`, `user`, `pass`, `type`, `gender`, `email`, `contact`, `dt`) VALUES
(10, 'Admin', 'admin', 'Admin', '', '', '', ''),
(14, 'Haresh', 'haresh', 'User', 'Male', 'haresh@gmail.com', '9004176506', '4/25/2020 1:32:51 AM'),
(15, 'Mitesh', 'mitesh', 'User', 'Male', 'mitesh@gmail.com', '7208921898', '4/25/2020 2:53:35 AM'),
(16, 'Yash', 'yash', 'User', 'Male', 'yash@gmail.com', '7350059415', '4/25/2020 1:32:53 PM'),
(17, 'Manish', 'manish', 'User', 'Male', 'manish@gmail.com', '1234567898', '4/26/2020 10:22:14 PM'),
(18, 'Yash Ghole', 'yash', 'User', 'Male', 'yashghole12@gmail.com', '7350059415', '5/9/2020 2:37:20 AM');

-- --------------------------------------------------------

--
-- Table structure for table `orderaddress`
--

CREATE TABLE `orderaddress` (
  `id` int(12) NOT NULL,
  `orderid` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `mobilenumber` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `orderaddress`
--

INSERT INTO `orderaddress` (`id`, `orderid`, `address`, `mobilenumber`, `name`) VALUES
(1, 'Order1827162542020plfix', 'Baraf Pada,virar(East)', '7350059415', 'Yash'),
(2, 'Order1828342542020jz81q', 'Post office,Virar', '7208921898', 'Haresh'),
(3, 'Order1829522542020yel25', 'Goregaon,Oshiwara depot', '8655125767', 'Mitesh'),
(4, 'Order103842642020tv5yf', 'post office', '9004176506', 'Haresh'),
(5, 'Order125052642020zhbui', 'post office', '900416546', 'Haresh'),
(6, 'Order2223402642020ofy1s', 'Goregaon(West)', '1234567898', 'Manish'),
(7, 'Order046332842020q41sj', 'Goregaon(West),Oshiwara Depot', '1234567', 'Mitesh'),
(8, 'Order1349222942020qsabs', 'Andheri Metro Station', '987654321', 'Manish'),
(9, 'Order245269520205djar', 'virar(E)', '1234567', 'Yash Ghole');

-- --------------------------------------------------------

--
-- Table structure for table `orderdetails`
--

CREATE TABLE `orderdetails` (
  `id` int(12) NOT NULL,
  `orderid` varchar(255) NOT NULL,
  `sno` int(12) NOT NULL,
  `productid` int(12) NOT NULL,
  `productname` varchar(255) NOT NULL,
  `price` int(12) NOT NULL,
  `quantity` int(12) NOT NULL,
  `dateoforder` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `orderdetails`
--

INSERT INTO `orderdetails` (`id`, `orderid`, `sno`, `productid`, `productname`, `price`, `quantity`, `dateoforder`, `name`, `address`, `mobile`) VALUES
(17, 'Order1827162542020plfix', 1, 28, 'Brioche', 1200, 1, '4/25/2020', 'Yash', 'Baraf Pada,virar(East)', '7350059415'),
(18, 'Order1828342542020jz81q', 1, 32, 'Frog Cake', 550, 1, '4/25/2020', 'Haresh', 'Post office,Virar', '7208921898'),
(19, 'Order1829522542020yel25', 1, 36, 'Bakewell Pie', 560, 1, '4/25/2020', 'Mitesh', 'Goregaon,Oshiwara depot', '8655125767'),
(20, 'Order1921142542020skk67', 1, 29, 'Bammies', 230, 1, '4/25/2020', 'Yash', 'Baraf Pada', '7350059415'),
(21, 'Order103842642020tv5yf', 1, 37, 'Hot Dog Bun', 950, 1, '4/26/2020', 'Haresh', 'post office', '9004176506'),
(22, 'Order103842642020tv5yf', 2, 40, 'Sweet Buns', 150, 1, '4/26/2020', 'Haresh', 'post office', '9004176506'),
(23, 'Order103842642020tv5yf', 3, 53, 'Chocolate Ice Cream', 99, 1, '4/26/2020', 'Haresh', 'post office', '9004176506'),
(24, 'Order125052642020zhbui', 1, 45, 'Caramel Custard', 440, 1, '4/26/2020', 'Haresh', 'post office', '900416546'),
(25, 'Order125052642020zhbui', 2, 51, 'Frozen Dessert', 1099, 1, '4/26/2020', 'Haresh', 'post office', '900416546'),
(26, 'Order2223402642020ofy1s', 1, 37, 'Hot Dog Bun', 950, 1, '4/26/2020', 'Manish', 'Goregaon(West)', '1234567898'),
(27, 'Order042102842020oxios', 1, 60, 'Christmas Cake', 1370, 1, '4/28/2020', 'Haresh', 'Post Office', '9004176506'),
(28, 'Order042102842020oxios', 2, 58, 'Black Forest Cake', 1280, 1, '4/28/2020', 'Haresh', 'Post Office', '9004176506'),
(29, 'Order042102842020oxios', 3, 64, 'Mango Cake', 1450, 1, '4/28/2020', 'Haresh', 'Post Office', '9004176506'),
(30, 'Order046332842020q41sj', 1, 66, 'Strawberry Cake', 1650, 1, '4/28/2020', 'Mitesh', 'Goregaon(West),Oshiwara Depot', '1234567'),
(31, 'Order046332842020q41sj', 2, 65, 'PineApple Cake', 1500, 1, '4/28/2020', 'Mitesh', 'Goregaon(West),Oshiwara Depot', '1234567'),
(32, 'Order1349222942020qsabs', 1, 72, 'Suji  Rusk', 330, 1, '4/29/2020', 'Manish', 'Andheri Metro Station', '987654321'),
(33, 'Order1349222942020qsabs', 2, 76, 'Bacon & Egg Pie', 660, 1, '4/29/2020', 'Manish', 'Andheri Metro Station', '987654321'),
(34, 'Order1349222942020qsabs', 3, 41, 'Organic Bread', 360, 1, '4/29/2020', 'Manish', 'Andheri Metro Station', '987654321'),
(35, 'Order245269520205djar', 1, 58, 'Black Forest Cake', 1280, 1, '5/9/2020', 'Yash Ghole', 'virar(E)', '1234567'),
(36, 'Order245269520205djar', 2, 37, 'Hot Dog Bun', 950, 1, '5/9/2020', 'Yash Ghole', 'virar(E)', '1234567');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `pid` int(12) NOT NULL,
  `pname` varchar(255) NOT NULL,
  `price` int(12) NOT NULL,
  `category` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`pid`, `pname`, `price`, `category`, `image`) VALUES
(36, 'Bakewell Pie', 560, 'Pies', 'products/123px-BakewellCake-pie.jpg'),
(37, 'Hot Dog Bun', 950, 'Breads & Buns', 'products/hot-dog-bun-125x125.jpg'),
(39, 'Burger Bun', 140, 'Breads & Buns', 'products/burger-bun-125x125.jpg'),
(40, 'Sweet Buns', 150, 'Breads & Buns', 'products/sweet buns.jpg'),
(41, 'Organic Bread', 360, 'Breads & Buns', 'products/organic-bread-125x125.jpg'),
(43, 'Sweet Bread', 250, 'Breads & Buns', 'products/sweet-bread-125x125.jpg'),
(46, 'Caramel Pudding', 435, 'Sweets', 'products/caramel-pudding-125x125.jpg'),
(47, 'Donut', 220, 'Sweets', 'products/donut-125x125.jpg'),
(48, 'Macarons', 570, 'Sweets', 'products/macarons-125x125.jpg'),
(49, 'Pudding', 355, 'Sweets', 'products/pudding-125x125.jpg'),
(51, 'Frozen Dessert', 1099, 'Ice Creams', 'products/frozen-dessert-125x125.jpg'),
(52, 'Ice Cream Roll', 880, 'Ice Creams', 'products/ice-cream-roll-125x125.jpg'),
(54, 'Ice Cream Bars', 65, 'Ice Creams', 'products/ice-cream-bars-125x125.jpg'),
(55, 'Ice Cream Cones', 320, 'Ice Creams', 'products/ice-cream-cones-125x125.jpg'),
(56, 'Wafer Cone', 135, 'Ice Creams', 'products/wafer-cone-125x125.jpg'),
(58, 'Black Forest Cake', 1280, 'Cakes', 'products/black-forest-cake-125x125.jpg'),
(59, 'Chocolate Cake', 880, 'Cakes', 'products/chocolate-cake-125x125.jpg'),
(60, 'Christmas Cake', 1370, 'Cakes', 'products/christmas-cake-125x125.jpg'),
(61, 'Coffee Cake', 550, 'Cakes', 'products/coffee-cakes-125x125.jpg'),
(62, 'Eggless Cake', 999, 'Cakes', 'products/eggless-cake-125x125.jpg'),
(63, 'Kiwi Cake', 1000, 'Cakes', 'products/kiwi-cake-125x125.jpg'),
(64, 'Mango Cake', 1450, 'Cakes', 'products/mango-cake-125x125.jpg'),
(65, 'PineApple Cake', 1500, 'Cakes', 'products/pineapple-cake-125x125.jpg'),
(66, 'Strawberry Cake', 1650, 'Cakes', 'products/strawberry-cake-125x125.jpg'),
(67, 'Sugar Free Cake', 1100, 'Cakes', 'products/sugar-free-cake-125x125.jpg'),
(69, 'Butter Toast', 280, 'Rusk Toast', 'products/butter-toast-125x125.jpg'),
(70, 'Milk Rusk', 365, 'Rusk Toast', 'products/milk-rusk-125x125.jpg'),
(71, 'Milk Toast', 290, 'Rusk Toast', 'products/milk-toast-125x125.jpg'),
(72, 'Suji  Rusk', 330, 'Rusk Toast', 'products/suji-rusk-125x125.jpg'),
(73, 'Wheat Rusk', 130, 'Rusk Toast', 'products/wheat-rusk-125x125.png'),
(74, 'Apple Pie', 245, 'Pies', 'products/123px-Apple_pie.jpg'),
(75, 'Strawberry Cheese Pie', 555, 'Pies', 'products/123px-Strawberry_Cheese_Pie.jpg'),
(76, 'Bacon & Egg Pie', 660, 'Pies', 'products/123px-Bacon&egg_pie.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orderaddress`
--
ALTER TABLE `orderaddress`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`pid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `login`
--
ALTER TABLE `login`
  MODIFY `id` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `orderaddress`
--
ALTER TABLE `orderaddress`
  MODIFY `id` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `id` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `pid` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
