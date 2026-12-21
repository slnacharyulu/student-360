-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `StudentID` int NOT NULL,
  `StudentName` text,
  `Age` int DEFAULT NULL,
  `Gender` text,
  `Class` int DEFAULT NULL,
  `Section` text,
  `City` text,
  PRIMARY KEY (`StudentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'Aarav Sharma',10,'Male',5,'A','Hyderabad'),(2,'Ananya Reddy',11,'Female',6,'B','Warangal'),(3,'Rahul Kumar',12,'Male',7,'C','Karimnagar'),(4,'Priya Singh',13,'Female',8,'A','Nizamabad'),(5,'Arjun Rao',14,'Male',9,'B','Khammam'),(6,'Sneha Patel',10,'Female',5,'C','Hyderabad'),(7,'Vikram Das',11,'Male',6,'A','Warangal'),(8,'Kavya Nair',12,'Female',7,'B','Karimnagar'),(9,'Rohan Gupta',13,'Male',8,'C','Nizamabad'),(10,'Meera Joshi',14,'Female',9,'A','Khammam'),(11,'Aditya Verma',10,'Male',5,'B','Hyderabad'),(12,'Divya Reddy',11,'Female',6,'C','Warangal'),(13,'Kiran Kumar',12,'Male',7,'A','Karimnagar'),(14,'Pooja Sharma',13,'Female',8,'B','Nizamabad'),(15,'Sanjay Rao',14,'Male',9,'C','Khammam'),(16,'Nisha Patel',10,'Female',5,'A','Hyderabad'),(17,'Manoj Das',11,'Male',6,'B','Warangal'),(18,'Sahana Nair',12,'Female',7,'C','Karimnagar'),(19,'Varun Gupta',13,'Male',8,'A','Nizamabad'),(20,'Aishwarya Joshi',14,'Female',9,'B','Khammam'),(21,'Ravi Verma',10,'Male',5,'C','Hyderabad'),(22,'Keerthi Reddy',11,'Female',6,'A','Warangal'),(23,'Naveen Kumar',12,'Male',7,'B','Karimnagar'),(24,'Swathi Singh',13,'Female',8,'C','Nizamabad'),(25,'Harish Rao',14,'Male',9,'A','Khammam'),(26,'Lakshmi Patel',10,'Female',5,'B','Hyderabad'),(27,'Abhishek Das',11,'Male',6,'C','Warangal'),(28,'Madhavi Nair',12,'Female',7,'A','Karimnagar'),(29,'Siddharth Gupta',13,'Male',8,'B','Nizamabad'),(30,'Ritika Joshi',14,'Female',9,'C','Khammam'),(31,'Akash Verma',10,'Male',5,'A','Hyderabad'),(32,'Bhavya Reddy',11,'Female',6,'B','Warangal'),(33,'Suresh Kumar',12,'Male',7,'C','Karimnagar'),(34,'Neha Singh',13,'Female',8,'A','Nizamabad'),(35,'Pranav Rao',14,'Male',9,'B','Khammam'),(36,'Shreya Patel',10,'Female',5,'C','Hyderabad'),(37,'Deepak Das',11,'Male',6,'A','Warangal'),(38,'Anjali Nair',12,'Female',7,'B','Karimnagar'),(39,'Mohit Gupta',13,'Male',8,'C','Nizamabad'),(40,'Isha Joshi',14,'Female',9,'A','Khammam'),(41,'Ramesh Verma',10,'Male',5,'B','Hyderabad'),(42,'Tanvi Reddy',11,'Female',6,'C','Warangal'),(43,'Gopal Kumar',12,'Male',7,'A','Karimnagar'),(44,'Riya Singh',13,'Female',8,'B','Nizamabad'),(45,'Karthik Rao',14,'Male',9,'C','Khammam'),(46,'Payal Patel',10,'Female',5,'A','Hyderabad'),(47,'Sandeep Das',11,'Male',6,'B','Warangal'),(48,'Nandini Nair',12,'Female',7,'C','Karimnagar'),(49,'Ajay Gupta',13,'Male',8,'A','Nizamabad'),(50,'Simran Joshi',14,'Female',9,'B','Khammam'),(51,'Rohit Verma',10,'Male',5,'C','Hyderabad'),(52,'Mounika Reddy',11,'Female',6,'A','Warangal'),(53,'Chandra Kumar',12,'Male',7,'B','Karimnagar'),(54,'Sakshi Singh',13,'Female',8,'C','Nizamabad'),(55,'Tarun Rao',14,'Male',9,'A','Khammam'),(56,'Pallavi Patel',10,'Female',5,'B','Hyderabad'),(57,'Vishal Das',11,'Male',6,'C','Warangal'),(58,'Harini Nair',12,'Female',7,'A','Karimnagar'),(59,'Nikhil Gupta',13,'Male',8,'B','Nizamabad'),(60,'Aditi Joshi',14,'Female',9,'C','Khammam'),(61,'Abhinav Verma',10,'Male',5,'A','Hyderabad'),(62,'Sravya Reddy',11,'Female',6,'B','Warangal'),(63,'Mohan Kumar',12,'Male',7,'C','Karimnagar'),(64,'Ishita Singh',13,'Female',8,'A','Nizamabad'),(65,'Varsha Rao',14,'Female',9,'B','Khammam'),(66,'Rahul Patel',10,'Male',5,'C','Hyderabad'),(67,'Suman Das',11,'Female',6,'A','Warangal'),(68,'Kritika Nair',12,'Female',7,'B','Karimnagar'),(69,'Arnav Gupta',13,'Male',8,'C','Nizamabad'),(70,'Roshni Joshi',14,'Female',9,'A','Khammam'),(71,'Tejas Verma',10,'Male',5,'B','Hyderabad'),(72,'Mahi Reddy',11,'Female',6,'C','Warangal'),(73,'Ganesh Kumar',12,'Male',7,'A','Karimnagar'),(74,'Sonia Singh',13,'Female',8,'B','Nizamabad'),(75,'Prakash Rao',14,'Male',9,'C','Khammam'),(76,'Nitya Patel',10,'Female',5,'A','Hyderabad'),(77,'Surya Das',11,'Male',6,'B','Warangal'),(78,'Akhila Nair',12,'Female',7,'C','Karimnagar'),(79,'Rajat Gupta',13,'Male',8,'A','Nizamabad'),(80,'Diya Joshi',14,'Female',9,'B','Khammam'),(81,'Anil Verma',10,'Male',5,'C','Hyderabad'),(82,'Lavanya Reddy',11,'Female',6,'A','Warangal'),(83,'Raghu Kumar',12,'Male',7,'B','Karimnagar'),(84,'Pavani Singh',13,'Female',8,'C','Nizamabad'),(85,'Nitin Rao',14,'Male',9,'A','Khammam'),(86,'Sushma Patel',10,'Female',5,'B','Hyderabad'),(87,'Dinesh Das',11,'Male',6,'C','Warangal'),(88,'Amrutha Nair',12,'Female',7,'A','Karimnagar'),(89,'Yash Gupta',13,'Male',8,'B','Nizamabad'),(90,'Tanya Joshi',14,'Female',9,'C','Khammam'),(91,'Vivek Verma',10,'Male',5,'A','Hyderabad'),(92,'Sowmya Reddy',11,'Female',6,'B','Warangal'),(93,'Narasimha Kumar',12,'Male',7,'C','Karimnagar'),(94,'Mansi Singh',13,'Female',8,'A','Nizamabad'),(95,'Lokesh Rao',14,'Male',9,'B','Khammam'),(96,'Geetha Patel',10,'Female',5,'C','Hyderabad'),(97,'Pradeep Das',11,'Male',6,'A','Warangal'),(98,'Siri Nair',12,'Female',7,'B','Karimnagar'),(99,'Dev Gupta',13,'Male',8,'C','Nizamabad'),(100,'Navya Joshi',14,'Female',9,'A','Khammam');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

-- Table structure for table `feedetails`
--

DROP TABLE IF EXISTS `feedetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedetails` (
  `FeeID` int NOT NULL,
  `StudentID` int DEFAULT NULL,
  `TotalFees` double DEFAULT NULL,
  `FeesPaid` double DEFAULT NULL,
  `FeesStatus` text,
  PRIMARY KEY (`FeeID`),
  KEY `StudentID` (`StudentID`),
  CONSTRAINT `feedetails_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedetails`
--

LOCK TABLES `feedetails` WRITE;
/*!40000 ALTER TABLE `feedetails` DISABLE KEYS */;
INSERT INTO `feedetails` VALUES (1,1,30000,30000,'Paid'),(2,2,35000,20000,'Partial'),(3,3,25000,25000,'Paid'),(4,4,40000,15000,'Partial'),(5,5,30000,0,'Pending'),(6,6,35000,35000,'Paid'),(7,7,25000,10000,'Partial'),(8,8,40000,0,'Pending'),(9,9,30000,30000,'Paid'),(10,10,35000,20000,'Partial'),(11,11,25000,25000,'Paid'),(12,12,40000,10000,'Partial'),(13,13,30000,0,'Pending'),(14,14,35000,35000,'Paid'),(15,15,25000,15000,'Partial'),(16,16,40000,0,'Pending'),(17,17,30000,30000,'Paid'),(18,18,35000,20000,'Partial'),(19,19,25000,25000,'Paid'),(20,20,40000,15000,'Partial'),(21,21,30000,0,'Pending'),(22,22,35000,35000,'Paid'),(23,23,25000,10000,'Partial'),(24,24,40000,0,'Pending'),(25,25,30000,30000,'Paid'),(26,26,35000,20000,'Partial'),(27,27,25000,25000,'Paid'),(28,28,40000,10000,'Partial'),(29,29,30000,0,'Pending'),(30,30,35000,35000,'Paid'),(31,31,25000,15000,'Partial'),(32,32,40000,0,'Pending'),(33,33,30000,30000,'Paid'),(34,34,35000,20000,'Partial'),(35,35,25000,25000,'Paid'),(36,36,40000,15000,'Partial'),(37,37,30000,0,'Pending'),(38,38,35000,35000,'Paid'),(39,39,25000,10000,'Partial'),(40,40,40000,0,'Pending'),(41,41,30000,30000,'Paid'),(42,42,35000,20000,'Partial'),(43,43,25000,25000,'Paid'),(44,44,40000,10000,'Partial'),(45,45,30000,0,'Pending'),(46,46,35000,35000,'Paid'),(47,47,25000,15000,'Partial'),(48,48,40000,0,'Pending'),(49,49,30000,30000,'Paid'),(50,50,35000,20000,'Partial'),(51,51,25000,25000,'Paid'),(52,52,40000,15000,'Partial'),(53,53,30000,0,'Pending'),(54,54,35000,35000,'Paid'),(55,55,25000,10000,'Partial'),(56,56,40000,0,'Pending'),(57,57,30000,30000,'Paid'),(58,58,35000,20000,'Partial'),(59,59,25000,25000,'Paid'),(60,60,40000,10000,'Partial'),(61,61,30000,0,'Pending'),(62,62,35000,35000,'Paid'),(63,63,25000,15000,'Partial'),(64,64,40000,0,'Pending'),(65,65,30000,30000,'Paid'),(66,66,35000,20000,'Partial'),(67,67,25000,25000,'Paid'),(68,68,40000,15000,'Partial'),(69,69,30000,0,'Pending'),(70,70,35000,35000,'Paid'),(71,71,25000,10000,'Partial'),(72,72,40000,0,'Pending'),(73,73,30000,30000,'Paid'),(74,74,35000,20000,'Partial'),(75,75,25000,25000,'Paid'),(76,76,40000,10000,'Partial'),(77,77,30000,0,'Pending'),(78,78,35000,35000,'Paid'),(79,79,25000,15000,'Partial'),(80,80,40000,0,'Pending'),(81,81,30000,30000,'Paid'),(82,82,35000,20000,'Partial'),(83,83,25000,25000,'Paid'),(84,84,40000,15000,'Partial'),(85,85,30000,0,'Pending'),(86,86,35000,35000,'Paid'),(87,87,25000,10000,'Partial'),(88,88,40000,0,'Pending'),(89,89,30000,30000,'Paid'),(90,90,35000,20000,'Partial'),(91,91,25000,25000,'Paid'),(92,92,40000,10000,'Partial'),(93,93,30000,0,'Pending'),(94,94,35000,35000,'Paid'),(95,95,25000,15000,'Partial'),(96,96,40000,0,'Pending'),(97,97,30000,30000,'Paid'),(98,98,35000,20000,'Partial'),(99,99,25000,25000,'Paid'),(100,100,40000,15000,'Partial');
/*!40000 ALTER TABLE `feedetails` ENABLE KEYS */;


-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `AttendanceID` int NOT NULL,
  `StudentID` int DEFAULT NULL,
  `AttendancePercent` double DEFAULT NULL,
  PRIMARY KEY (`AttendanceID`),
  KEY `StudentID` (`StudentID`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (1,1,95),(2,2,88),(3,3,76),(4,4,92),(5,5,65),(6,6,98),(7,7,81),(8,8,90),(9,9,72),(10,10,96),(11,11,85),(12,12,91),(13,13,68),(14,14,97),(15,15,79),(16,16,94),(17,17,73),(18,18,89),(19,19,99),(20,20,82),(21,21,87),(22,22,96),(23,23,70),(24,24,93),(25,25,64),(26,26,98),(27,27,80),(28,28,91),(29,29,75),(30,30,99),(31,31,69),(32,32,95),(33,33,83),(34,34,92),(35,35,72),(36,36,97),(37,37,86),(38,38,99),(39,39,77),(40,40,94),(41,41,62),(42,42,90),(43,43,88),(44,44,79),(45,45,96),(46,46,71),(47,47,89),(48,48,98),(49,49,81),(50,50,93),(51,51,67),(52,52,95),(53,53,84),(54,54,91),(55,55,74),(56,56,99),(57,57,80),(58,58,92),(59,59,97),(60,60,70),(61,61,94),(62,62,78),(63,63,98),(64,64,86),(65,65,90),(66,66,63),(67,67,96),(68,68,82),(69,69,93),(70,70,75),(71,71,98),(72,72,89),(73,73,71),(74,74,95),(75,75,83),(76,76,92),(77,77,68),(78,78,99),(79,79,80),(80,80,94),(81,81,87),(82,82,98),(83,83,73),(84,84,96),(85,85,81),(86,86,90),(87,87,66),(88,88,99),(89,89,77),(90,90,91),(91,91,97),(92,92,85),(93,93,94),(94,94,72),(95,95,98),(96,96,88),(97,97,79),(98,98,96),(99,99,91),(100,100,93);
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;


-- Table structure for table `studentactivities`
--

DROP TABLE IF EXISTS `studentactivities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `studentactivities` (
  `ActivityID` int NOT NULL,
  `StudentID` int DEFAULT NULL,
  `CurricularActivities` text,
  PRIMARY KEY (`ActivityID`),
  KEY `StudentID` (`StudentID`),
  CONSTRAINT `studentactivities_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `studentactivities`
--

LOCK TABLES `studentactivities` WRITE;
/*!40000 ALTER TABLE `studentactivities` DISABLE KEYS */;
INSERT INTO `studentactivities` VALUES (1,1,'Cricket'),(2,2,'Dance'),(3,3,'Football'),(4,4,'Singing'),(5,5,'Drawing'),(6,6,'Chess'),(7,7,'Yoga'),(8,8,'Debate'),(9,9,'Science Exhibition'),(10,10,'Essay Writing'),(11,11,'Cricket'),(12,12,'Dance'),(13,13,'Football'),(14,14,'Singing'),(15,15,'Drawing'),(16,16,'Chess'),(17,17,'Yoga'),(18,18,'Debate'),(19,19,'Science Exhibition'),(20,20,'Essay Writing'),(21,21,'Cricket'),(22,22,'Dance'),(23,23,'Football'),(24,24,'Singing'),(25,25,'Drawing'),(26,26,'Chess'),(27,27,'Yoga'),(28,28,'Debate'),(29,29,'Science Exhibition'),(30,30,'Essay Writing'),(31,31,'Cricket'),(32,32,'Dance'),(33,33,'Football'),(34,34,'Singing'),(35,35,'Drawing'),(36,36,'Chess'),(37,37,'Yoga'),(38,38,'Debate'),(39,39,'Science Exhibition'),(40,40,'Essay Writing'),(41,41,'Cricket'),(42,42,'Dance'),(43,43,'Football'),(44,44,'Singing'),(45,45,'Drawing'),(46,46,'Chess'),(47,47,'Yoga'),(48,48,'Debate'),(49,49,'Science Exhibition'),(50,50,'Essay Writing'),(51,51,'Cricket'),(52,52,'Dance'),(53,53,'Football'),(54,54,'Singing'),(55,55,'Drawing'),(56,56,'Chess'),(57,57,'Yoga'),(58,58,'Debate'),(59,59,'Science Exhibition'),(60,60,'Essay Writing'),(61,61,'Cricket'),(62,62,'Dance'),(63,63,'Football'),(64,64,'Singing'),(65,65,'Drawing'),(66,66,'Chess'),(67,67,'Yoga'),(68,68,'Debate'),(69,69,'Science Exhibition'),(70,70,'Essay Writing'),(71,71,'Cricket'),(72,72,'Dance'),(73,73,'Football'),(74,74,'Singing'),(75,75,'Drawing'),(76,76,'Chess'),(77,77,'Yoga'),(78,78,'Debate'),(79,79,'Science Exhibition'),(80,80,'Essay Writing'),(81,81,'Cricket'),(82,82,'Dance'),(83,83,'Football'),(84,84,'Singing'),(85,85,'Drawing'),(86,86,'Chess'),(87,87,'Yoga'),(88,88,'Debate'),(89,89,'Science Exhibition'),(90,90,'Essay Writing'),(91,91,'Cricket'),(92,92,'Dance'),(93,93,'Football'),(94,94,'Singing'),(95,95,'Drawing'),(96,96,'Chess'),(97,97,'Yoga'),(98,98,'Debate'),(99,99,'Science Exhibition'),(100,100,'Essay Writing');
/*!40000 ALTER TABLE `studentactivities` ENABLE KEYS */;


-- Table structure for table `academicperformance`
--

DROP TABLE IF EXISTS `academicperformance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `academicperformance` (
  `PerformanceID` int NOT NULL,
  `StudentID` int DEFAULT NULL,
  `ExamPercentage` double DEFAULT NULL,
  PRIMARY KEY (`PerformanceID`),
  KEY `StudentID` (`StudentID`),
  CONSTRAINT `academicperformance_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academicperformance`
--

LOCK TABLES `academicperformance` WRITE;
/*!40000 ALTER TABLE `academicperformance` DISABLE KEYS */;
INSERT INTO `academicperformance` VALUES (1,1,85),(2,2,92),(3,3,76),(4,4,88),(5,5,65),(6,6,95),(7,7,72),(8,8,81),(9,9,69),(10,10,90),(11,11,78),(12,12,86),(13,13,55),(14,14,94),(15,15,73),(16,16,89),(17,17,67),(18,18,82),(19,19,91),(20,20,74),(21,21,80),(22,22,96),(23,23,68),(24,24,87),(25,25,59),(26,26,93),(27,27,75),(28,28,84),(29,29,71),(30,30,98),(31,31,66),(32,32,89),(33,33,77),(34,34,92),(35,35,63),(36,36,85),(37,37,79),(38,38,97),(39,39,70),(40,40,88),(41,41,56),(42,42,90),(43,43,83),(44,44,76),(45,45,94),(46,46,68),(47,47,81),(48,48,95),(49,49,73),(50,50,87),(51,51,62),(52,52,91),(53,53,78),(54,54,86),(55,55,69),(56,56,99),(57,57,75),(58,58,84),(59,59,92),(60,60,64),(61,61,88),(62,62,71),(63,63,96),(64,64,80),(65,65,85),(66,66,58),(67,67,93),(68,68,77),(69,69,89),(70,70,72),(71,71,94),(72,72,83),(73,73,67),(74,74,90),(75,75,79),(76,76,86),(77,77,61),(78,78,97),(79,79,74),(80,80,88),(81,81,82),(82,82,95),(83,83,69),(84,84,91),(85,85,76),(86,86,87),(87,87,63),(88,88,98),(89,89,72),(90,90,84),(91,91,93),(92,92,78),(93,93,89),(94,94,66),(95,95,96),(96,96,81),(97,97,74),(98,98,92),(99,99,85),(100,100,90);
/*!40000 ALTER TABLE `academicperformance` ENABLE KEYS */;
