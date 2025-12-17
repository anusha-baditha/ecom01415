-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom_data
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_address` tinytext,
  `admin_phone` char(10) NOT NULL,
  `admin_password` varbinary(255) NOT NULL,
  `admin_profilepic` varchar(20) DEFAULT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_email` (`admin_email`),
  UNIQUE KEY `admin_phone` (`admin_phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'hy•\√∆∑\É\Â #Lê]\Ó','anusha Baditha','anusha@codegnan.com','vijayawada pb siddhartha nagar 61-90-12','3333333',_binary '$2b$12$46MR7q7/J8mt3BQgPc/5j.SsqRzsUh2q4m4MdO70LenTfDt6XzNiK','T3rT4p.jpeg','on');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itemreviews`
--

DROP TABLE IF EXISTS `itemreviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itemreviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `rating` enum('1','2','3','4','5') NOT NULL,
  `reviewtext` longtext NOT NULL,
  `itemid` binary(16) NOT NULL,
  `userid` binary(16) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `itemreviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`),
  CONSTRAINT `itemreviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itemreviews`
--

LOCK TABLES `itemreviews` WRITE;
/*!40000 ALTER TABLE `itemreviews` DISABLE KEYS */;
INSERT INTO `itemreviews` VALUES (1,'4','good quality',_binary 'BûR\œZ\É\Â #Lê]\Ó',_binary 'ˇ,S\œ`\É\Â #Lê]\Ó','2025-12-16 14:38:10');
/*!40000 ALTER TABLE `itemreviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` longtext NOT NULL,
  `description` longtext,
  `about` longtext,
  `item_price` decimal(20,4) DEFAULT NULL,
  `item_quantity` bigint DEFAULT NULL,
  `item_category` enum('Home_appliences','electronics','fashion','grocery','toys','sports') DEFAULT NULL,
  `item_imgname` varchar(15) DEFAULT NULL,
  `added_by` binary(16) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\Z\‡F\œ[\É\Â #Lê]\Ó','Happilo Premium Natural Whole Cashews 1 Kg Value Pack | Dry Fruits, Kaju, Healthy Snacks | Unsalted Cashew Nuts | Crunchy, Nutritious & Delicious Nuts | Rich in Protein, Magnesium & Phosphorus','Flavour	cashew\r\nBrand	Happilo\r\nAllergen Information	Dairy Free, Gluten Free, Non-GMO, Tree Nuts\r\nItem Weight	1000 Grams\r\nItem Form	Dried','',600.0000,5000,'grocery','K7uS0a.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary 'BûR\œZ\É\Â #Lê]\Ó','Doormat (Pack of 2) Quick-Dry Anti-Slip Bathroom Mat | Non-Slip Home Print Bathroom Mat | Water-Absorbing Rubber Doormat, for Home, Kitchen, Washroom, Office, Rectangular (Grey)','Brand	VERVENIX\r\nSize	Pack of 2\r\nMaterial	Rubber\r\nWeave Type	Flat Woven\r\nItem Weight	150 Grams\r\nPile Height	Medium Pile\r\nConstruction Type	Machine Made\r\nBack Material Type	Rubber\r\nColour	Grey\r\nIndoor/Outdoor Usage	Indoor','About this item\r\nüß∫ Package Contains: 2 Bathroom Mats Grey, suitable for bathroom, kitchen, and washroom use.\r\nüíß Quick Dry & Super Absorbent ‚Äì Made from premium technical velvet that soaks up water instantly and dries fast.\r\nüö´ Anti-Skid Rubber Backing ‚Äì Features durable PVC mesh backing that prevents slips and keeps the mat in place.\r\nü¶∂ Soft & Comfortable Feel ‚Äì Plush velvet surface feels ultra-smooth underfoot, offering comfort with every step.\r\nüßº Easy to Clean & Maintain ‚Äì Repels dirt and hair; simply wipe with a damp cloth or rinse with water.\r\nüßµ Durable & No Shedding ‚Äì Built to last with machine-made construction that resists shedding and fading over time.\r\nüè† Multi-Purpose Use ‚Äì Ideal for indoor use in bathrooms, kitchens, living rooms, entryways, and more.',322.0000,5000,'Home_appliences','S9hD2q.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary 'L~\Z1\œ[\É\Â #Lê]\Ó','Skillmatics Sizzle - Classic Magnetic Attraction Game, Strategy & Travel Game, Magnetic Games, Fun for Family Game Nights, Gifts for Teens & Adults Ages 15+, 2-4 Players','Age Range (Description)	Teens, Adults\r\nNumber of Players	2-4\r\nBrand	Skillmatics\r\nTheme	Entertainment\r\nMaterial	Cord, Magnet','About this item\r\nCLASSIC GAME OF MAGNETIC ATTRACTION: Skillmatics Sizzle is a strategy game where every move counts! Carefully place your magnets, one by one, inside the battlefield made by the cord, but don‚Äôt let them sizzle - if they link, they‚Äôre yours to keep! The first player to get rid of all their magnets wins. The more magnets in play, the higher the pressure - so act carefully, and let the sizzling madness begin!\r\nINCLUDES: 24 Magnets, 2 Cords, and an Instruction Manual. Great addition to your collection of fun games for ages 15 and up.\r\nHOW TO PLAY: Shape a cord of your choice into a circle and divide the magnets equally. Players take turns placing a magnet inside the battlefield made by the cord, if any link and sizzle together, that player collects them. The first to get rid of all their magnets wins!\r\nDEVELOP KEY SKILLS: Sharpen problem-solving and strategic thinking as you tactically place magnets, aiming to avoid a sizzling chain reaction!\r\nTHRILLING & INFINITE PLAY: Designed for 2 to 4 players, Sizzle delivers quick rounds, simple rules, and non-stop excitement, keeping you on edge until the last move! With endless replay value, every game brings a fresh, exciting challenge!\r\nUNIQUE GAMEPLAY: Every magnet placement is a calculated risk, adding an exciting element of surprise and strategy as players aim to avoid \"sizzling\" combos.\r\nTRAVEL-FRIENDLY: Compact and portable, Sizzle is perfect for on-the-go fun! Challenge friends and family anytime, anywhere - at home, trips, or game nights.\r\nBEST GIFT EVER!: Perfect for bringing friends and family together, Sizzle sparks friendly competition and laughter, making it an ideal gift for birthdays, holidays, and special occasions.',500.0000,5000,'toys','J6vB4q.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary 'Åª\∆\œZ\É\Â #Lê]\Ó','screwdriver Kit with 8 in 1 Blades and Electrical Tester for Multipurpose Application/Precision Screwdriver Set (PYE 595','Brand	B.K.Jagan and Co\r\nNumber of Items	1\r\nHead Style	MULTIPLE\r\nMaterial	Alloy Steel\r\nColour	Blue\r\nRecommended Uses For Product	indoor and outdoor\r\nSpecial Feature	set\r\nItem dimensions L x W x H	18 x 8 x 7 Centimeters\r\nItem Weight	300 Grams\r\nModel Name	HN595','About this item\r\nMULTIPLE BLADES: Screwdriver kit comes with electrical tester & 8 standard blades along with extension rod\r\nINCLUDE COMPONENTS: These screwdrivers comes in a handy plastic box which has sections made inside it to keep your screwdrivers in place\r\nWIDE APPLICATION: Loosening and tightening small screw of spectacles, cameras, Watches, Mobile phones, Computers and other electrical and electronics appliances\r\nDESIGN: Made of smooth Nickel Chrome plating finish the blades are of non-corrosive material. The blade tip is magnetized to lift small screw or to hold the screw with no lost motion\r\nPRODUCT DIMENSION: 12cm X 4cm x 6cm , Can stand any rough use, even hammering',329.0000,5000,'Home_appliences','I7jN6e.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary 'â\Z5˚\œ[\É\Â #Lê]\Ó','Polyvinyl Chlorine-Adjustable Heavy Jump Rope For Men,Women&Children-Heavy Skipping Rope For Men&Women Exercise Workout,Endurance&Weight Loss-Tangle Free Jumping Rope-10 Feet-Pop Yellow','Brand	High Activity\r\nTarget Audience	Adult\r\nSpecial Feature	Ergonomic, Tangle Free, Weighted\r\nRecommended Uses For Product	Exercise and Fitness\r\nMaterial	PVC','About this item\r\nIntroducing our Heavy Jump Rope, a game-changer in your fitness routine. This premium-quality jump rope is designed to provide a challenging and effective workout, helping you build strength, endurance, and coordination.\r\nThe heavy-duty construction of this jump rope sets it apart from traditional ropes. With a thicker and weighted design, it adds resistance to your jumps, intensifying your workout and engaging more muscle groups. Whether you\'re a beginner looking to level up your fitness or a seasoned athlete seeking a new challenge, this heavy jump rope is the perfect companion.',200.0000,5000,'sports','A1rB7k.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary '∏≤\Ó¶\œZ\É\Â #Lê]\Ó','KLOSIA Women Embroidery Solid Anarkali Kurta and Pant Set with Dupatta','Product details\r\nMaterial compositionSilk\r\nSleeve type3/4 Sleeve\r\nLengthCalf Length\r\nPatternSolid\r\nStyleAnarkali\r\nCare instructionsDry Clean Only','About this item\r\nElegant Design: Premium women‚Äôs kurta set with pant and dupatta, perfect for festivals, weddings, parties, and daily wear.\r\nComfortable Fabric: Made with soft and breathable fabric for all-day comfort ‚Äì ideal for office, casual outings, or special occasions.\r\nProduct Material:- Viscose | Colour:- Orange & Green | Pattern :- Solid & Embroidery | Dupatta :- Chanderi Cotton | Style:- Anarkali Kurta | Sleeve Length:- 3/4 Sleeve | Bottom:- Pant Includes a coordinated Anarkali kurta, ankle-length pants, and a stunning printed dupatta, offering a complete traditional look with minimal styling effort.\r\nComplete Outfit: This ethnic wear set includes a stylish kurta, matching pant, and dupatta ‚Äì a ready-to-wear suit set for women.\r\nSizes:- S, M, L, XL, XXL, 3XL, 4XL, 5XL (All Regular Sizes Available)',1500.0000,5000,'fashion','A6xH9l.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary '\‹hãü\œ[\É\Â #Lê]\Ó','HAMMER Pulse 3.0 Bluetooth Calling Smart Watch with IP67 Rating & 1.69\" Large Display with SpO2 Monitoring, Full Touch Screen & Multiple Watch Faces with Camera & Music Control (Black)','Operating System	For IOS8.0 & aboveÔºåFor Android 5.0 & above\r\nSpecial Feature	Bluetooth Calling, SpO2 Monitor, Touchscreen, Multiple Watch Faces, Camera Control, Music Control, Speaker, Mic, Activity Tracker, Heart Rate Monitor, Blood Oxygen Monitor, Blood Pressure Monitor, Phone Calls, Meditation Mode, Lightweight, Multiple Sports Mode, Dialpad, Recent Dials, ContactsSleep Monitor, NotificationsBluetooth Calling, SpO2 Monitor, Touchscreen, Multiple Watch Faces, Camera Control, Music Control, Speaker, Mic, Activity Tracker, Heart‚Ä¶ See more\r\nBattery Capacity	220\r\nConnectivity Technology	wireless\r\nWireless Communication Standard	Blueto','About this item\r\n7 days battery backup - Enjoy this calling smart watch with battery backup up to 7 days and with a stand by time up to 30 days. It takes just 1 hour to charge, so that you can move ahead with your day faster\r\nBluetooth Calling Watch - Hammer Pulse 3.0 smart watch enables you to dial and receive calls directly from your watch via the built-in speaker and microphone. This smart watch with call function has a dial pad, option to access recent calls & sync your phone‚Äôs contacts',15000.0000,5000,'electronics','E9tR0g.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó'),(_binary '\„$ Æ\œZ\É\Â #Lê]\Ó','KLOSIA Women Rayon Printed Anarkali Kurta Set with Dupatta','Product details\r\nMaterial composition100% Viscose\r\nCare instructionsMachine Wash','About this item\r\nFit Type: Anarkali Kurta; Anarkali Kurta set for women: Anarkali Kurta Pant and printed Dupatta Set\r\nProduct Material :- Viscose | Colour :- Multicolored | Pattern :- Printed & Embroidery | Dupatta :- Chanderi Cotton |\r\nStyle :- Anarkali Kurta | Sleeve Length :- 3/4 Sleeve | Bottom :- Pant\r\nSizes:- S, M, L, XL, XXL (All Regular Sizes Available)\r\nCasual,Office wear ,Party ,Wedding , Regular & Festive',800.0000,5000,'fashion','C6bQ5w.jpg',_binary 'hy•\√∆∑\É\Â #Lê]\Ó');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(20,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `category` enum('Home_appliences','electronics','fashion','grocery','toys','sports') DEFAULT NULL,
  `img_name` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,2,_binary '\Z\‡F\œ[\É\Â #Lê]\Ó','Happilo Premium Natural Whole Cashews 1 Kg Value Pack | Dry Fruits, Kaju, Healthy Snacks | Unsalted Cashew Nuts | Crunchy, Nutritious & Delicious Nuts | Rich in Protein, Magnesium & Phosphorus',600.0000,1,600.00,'grocery','K7uS0a.jpg'),(2,2,_binary 'L~\Z1\œ[\É\Â #Lê]\Ó','Skillmatics Sizzle - Classic Magnetic Attraction Game, Strategy & Travel Game, Magnetic Games, Fun for Family Game Nights, Gifts for Teens & Adults Ages 15+, 2-4 Players',500.0000,1,500.00,'toys','J6vB4q.jpg'),(3,3,_binary '\„$ Æ\œZ\É\Â #Lê]\Ó','KLOSIA Women Rayon Printed Anarkali Kurta Set with Dupatta',800.0000,1,800.00,'fashion','C6bQ5w.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_orderid` varchar(100) NOT NULL,
  `razorpay_paymentid` varchar(100) NOT NULL,
  `user` binary(16) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `delivery` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user` (`user`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (2,'order_RprSYAUBQTQl5B','pay_RprSibyfnl1oSd',_binary 'ˇ,S\œ`\É\Â #Lê]\Ó',1100.00,40.00,55.00,1195.00,'paid','2025-12-10 15:06:11'),(3,'order_RqdOl2aSS2yNWC','pay_RqdP1m3fCjxglZ',_binary 'ˇ,S\œ`\É\Â #Lê]\Ó',800.00,40.00,40.00,880.00,'paid','2025-12-12 13:59:58');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `userphone_no` varchar(20) NOT NULL,
  `usergender` enum('Male','Female','Other') DEFAULT NULL,
  `useraddress` text,
  `userpassword` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone_no` (`userphone_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'ˇ,S\œ`\É\Â #Lê]\Ó','anusha','anusha@codegnan.com','1231231','Female','vijayawada pb siddhartha nagar 61-90-12',_binary '$2b$12$mEsKYFKF9k5KPIbhYDl8eeBPQ2AGNH3K1E1GMfk08lPzRmdujjsOy');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-17 14:47:43
