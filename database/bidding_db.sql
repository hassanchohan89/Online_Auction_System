-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 02, 2023 at 11:49 PM
-- Server version: 10.4.25-MariaDB
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bidding_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `bids`
--

CREATE TABLE `bids` (
  `id` int(30) NOT NULL,
  `user_id` int(30) NOT NULL,
  `product_id` int(30) NOT NULL,
  `bid_amount` float NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1=bid,2=confirmed,3=cancelled',
  `date_created` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bids`
--

INSERT INTO `bids` (`id`, `user_id`, `product_id`, `bid_amount`, `status`, `date_created`) VALUES
(8, 5, 6, 300, 1, '2023-06-20 19:03:04');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(30) NOT NULL,
  `name` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(2, 'Appliances'),
(3, 'Desktop Computers'),
(4, 'Laptop'),
(5, 'Mobile Phone');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(30) NOT NULL,
  `category_id` int(30) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `start_bid` float NOT NULL,
  `regular_price` float NOT NULL,
  `bid_end_datetime` datetime NOT NULL,
  `img_fname` text NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `user_id`, `name`, `description`, `start_bid`, `regular_price`, `bid_end_datetime`, `img_fname`, `date_created`) VALUES
(6, 4, 6, 'Dell Laptop Inspiron 5515 15.6 inches AMD Ryzen 7 (8GB RAM - 512GB SSD)', '15.6 Inches\r\nDisplay\r\n\r\nAMD\r\nGeneration\r\n\r\n\r\nAMD Ryzen™ 7 5700U (1.8 GHz base clock, up to 4.3 GHz max boost clock, 8 MB L3 cache, 8 cores, 16 threads)\r\nProcessor\r\n\r\n\r\n512GB SSD\r\nInternal Memory', 256, 256, '2024-06-20 14:47:00', '6.jpg', '2023-06-20 14:48:23'),
(7, 5, 6, 'Samsung Galaxy S23 Ultra', 'NETWORK	Technology	\r\nGSM / CDMA / HSPA / EVDO / LTE / 5G\r\nLAUNCH	Announced	2023, February 01\r\nStatus	Available. Released 2023, February 17\r\nBODY	Dimensions	163.4 x 78.1 x 8.9 mm (6.43 x 3.07 x 0.35 in)\r\nWeight	234 g (8.25 oz)\r\nBuild	Glass front (Gorilla Glass Victus 2), glass back (Gorilla Glass Victus 2), aluminum frame\r\nSIM	Nano-SIM and eSIM or Dual SIM (2 Nano-SIMs and eSIM, dual stand-by)\r\n 	IP68 dust/water resistant (up to 1.5m for 30 min)\r\nArmor aluminum frame with tougher drop and scratch resistance (advertised)\r\nStylus (Bluetooth integration, accelerometer, gyro)\r\nDISPLAY	Type	Dynamic AMOLED 2X, 120Hz, HDR10+, 1200 nits (HBM), 1750 nits (peak)\r\nSize	6.8 inches, 114.7 cm2 (~89.9% screen-to-body ratio)\r\nResolution	1440 x 3088 pixels, 19.3:9 ratio (~500 ppi density)\r\nProtection	Corning Gorilla Glass Victus 2\r\n 	Always-on display\r\nPLATFORM	OS	Android 13, One UI 5.1\r\nChipset	Qualcomm SM8550-AC Snapdragon 8 Gen 2 (4 nm)\r\nCPU	Octa-core (1x3.36 GHz Cortex-X3 & 2x2.8 GHz Cortex-A715 & 2x2.8 GHz Cortex-A710 & 3x2.0 GHz Cortex-A510)\r\nGPU	Adreno 740\r\nMEMORY	Card slot	No\r\nInternal	256GB 8GB RAM, 256GB 12GB RAM, 512GB 12GB RAM, 1TB 12GB RAM\r\n 	UFS 4.0\r\nMAIN CAMERA	Quad	200 MP, f/1.7, 24mm (wide), 1/1.3\", 0.6µm, multi-directional PDAF, Laser AF, OIS\r\n10 MP, f/4.9, 230mm (periscope telephoto), 1/3.52\", 1.12µm, Dual Pixel PDAF, OIS, 10x optical zoom\r\n10 MP, f/2.4, 70mm (telephoto), 1/3.52\", 1.12µm, Dual Pixel PDAF, OIS, 3x optical zoom\r\n12 MP, f/2.2, 13mm, 120˚ (ultrawide), 1/2.55\", 1.4µm, Dual Pixel PDAF, Super Steady video\r\nFeatures	LED flash, auto-HDR, panorama\r\nVideo	8K@24/30fps, 4K@30/60fps, 1080p@30/60/240fps, 1080p@960fps, HDR10+, stereo sound rec., gyro-EIS\r\nSELFIE CAMERA	Single	12 MP, f/2.2, 26mm (wide), Dual Pixel PDAF\r\nFeatures	Dual video call, Auto-HDR, HDR10+\r\nVideo	4K@30/60fps, 1080p@30fps\r\nSOUND	Loudspeaker	Yes, with stereo speakers\r\n3.5mm jack	No\r\n 	32-bit/384kHz audio\r\nTuned by AKG\r\nCOMMS	WLAN	Wi-Fi 802.11 a/b/g/n/ac/6e, tri-band, Wi-Fi Direct\r\nBluetooth	5.3, A2DP, LE\r\nPositioning	GPS, GLONASS, BDS, GALILEO\r\nNFC	Yes\r\nRadio	No\r\nUSB	USB Type-C 3.2, OTG\r\nFEATURES	Sensors	Fingerprint (under display, ultrasonic), accelerometer, gyro, proximity, compass, barometer\r\n 	Samsung DeX, Samsung Wireless DeX (desktop experience support)\r\nBixby natural language commands and dictation\r\nSamsung Pay (Visa, MasterCard certified)\r\nUltra Wideband (UWB) support\r\nBATTERY	Type	Li-Ion 5000 mAh, non-removable\r\nCharging	45W wired, PD3.0, 65% in 30 min (advertised)\r\n15W wireless (Qi/PMA)\r\n4.5W reverse wireless\r\nMISC	Colors	Phantom Black, Green, Cream, Lavender, Graphite, Sky Blue, Lime, Red, BMW M Edition\r\nModels	SM-S918B, SM-S918B/DS, SM-S918U, SM-S918U1, SM-S918W, SM-S918N, SM-S9180, SM-S918E, SM-S918E/DS\r\nSAR	1.12 W/kg (head)     0.92 W/kg (body)    \r\nSAR EU	0.96 W/kg (head)     1.40 W/kg (body)    \r\nPrice	$ 860.00 / € 1,098.90 / £ 973.20 / ₹ 124,999\r\nTESTS	Performance	AnTuTu: 1241531 (v9)\r\nGeekBench: 4927 (v5.1)\r\nGFXBench: 67fps (ES 3.1 onscreen)\r\nDisplay	Contrast ratio: Infinite (nominal)\r\nCamera	Photo / Video\r\nLoudspeaker	-25.6 LUFS (Very good)\r\nBattery life	\r\nEndurance rating 126h', 324, 324, '2024-06-20 17:11:00', '7.jpg', '2023-06-20 17:11:54'),
(8, 3, 5, 'Dell Vostro 3910 Tower Ci3 12th 4GB 1TB (1 Year Warranty)', 'Intel Core I3-12100 12th Gen Processor\r\n4GB DDR4 Ram\r\n1TB SATA HDD\r\nKeyboard And Mouse', 144, 144, '2024-06-20 17:13:00', '8.jpg', '2023-06-20 17:14:20'),
(9, 2, 5, 'Samsung Microwave Grill with Glass Mirror MG402MADXBB - 40L - Malaysia', 'Luxurious Black Mirror Design\r\nEnergy Saving\r\nInnovative distribution\r\nCapacity - 1.4 cu.ft / 40 L\r\nHeat Source - Grill\r\nDisplay Type - LED\r\nPower Source - 220 V / 50 ~ 60 Hz\r\nGrill Heater - Yes\r\nCooking Stages - 2 stage\r\nMax Cooking Time - 99 min 90 sec (Microwave)\r\nAuto Cook - Yes\r\nMax Cooking Time - 99 min 90 sec (Microwave)\r\nChild Lock - Yes\r\nSound Option - Yes', 86, 86, '2024-06-20 18:57:00', '9.jpeg', '2023-06-20 19:00:13');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `email` varchar(200) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `cover_img` text NOT NULL,
  `about_content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `name`, `email`, `contact`, `cover_img`, `about_content`) VALUES
(1, 'Online Auction System', 'info@auction.com', '+9738 8542 623', '1688329980_Bidding-process.jpg', '&lt;p style=&quot;text-align: center; background: transparent; position: relative;&quot;&gt;&lt;span style=&quot;color: rgb(0, 0, 0); font-family: &amp;quot;Open Sans&amp;quot;, Arial, sans-serif; font-weight: 400; text-align: justify;&quot;&gt;&amp;nbsp;For the majority of individuals in the nation and around the world, finding things has always been a confusing task. People are constantly travelling to their trusted suppliers of goods, the nearest market, or local peddlers who occasionally supply the goods. When a buyer cannot find the goods they desire, they frequently reach out to obtain them. However, occasionally they spoil and bring counterfeits, and quarks deliver stolen and undesirable items. This is a result of unqualified individuals offering to deliver products to customers.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;&lt;p style=&quot;text-align: center; background: transparent; position: relative;&quot;&gt;&lt;br&gt;&lt;/p&gt;&lt;p style=&quot;text-align: center; background: transparent; position: relative;&quot;&gt;&lt;br&gt;&lt;/p&gt;&lt;p&gt;&lt;/p&gt;');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` text NOT NULL,
  `email` varchar(200) NOT NULL,
  `contact` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 2 COMMENT '1=Admin,2=Subscriber',
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `email`, `contact`, `address`, `type`, `date_created`) VALUES
(1, 'Administrator', 'admin', '0192023a7bbd73250516f069df18b500', 'admin@admin.com', '+123456789', '', 1, '2020-10-27 09:19:59'),
(5, 'John Smith', 'jsmith', '16d7a4fca7442dda3ad93c9a726597e4', 'jsmith@sample.com', '+18456-5455-55', 'Sample', 2, '2020-10-27 14:18:32'),
(6, 'test', 'test', '16d7a4fca7442dda3ad93c9a726597e4', 'test@gmail.com', '1111', 'test street', 2, '2023-06-17 16:22:17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bids`
--
ALTER TABLE `bids`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bids`
--
ALTER TABLE `bids`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
