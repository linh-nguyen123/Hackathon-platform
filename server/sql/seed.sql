-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hackmate
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES (1,1,3,'backend','Mình có kinh nghiệm Laravel + MySQL 2 năm, có thể phụ trách phần API upload PDF và phân quyền.','accepted','Kinh nghiệm API rất phù hợp, chào mừng bạn vào nhóm!','2026-11-26 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(2,1,5,'ai_ml','Mình từng dựng pipeline RAG tóm tắt tài liệu tiếng Việt bằng OpenAI API và LangChain.','pending',NULL,NULL,'2026-11-29 10:00:57','2026-11-29 10:00:57'),(3,1,2,'ui_ux','Mình rất thích ý tưởng StudyFlow AI, mình có thể thiết kế Figma và bộ flashcard mượt hơn.','pending',NULL,NULL,'2026-11-29 10:00:57','2026-11-29 10:00:57'),(4,1,12,'frontend','Mình mới học React và Tailwind CSS, muốn xin vào hỗ trợ làm giao diện phụ.','rejected','Hiện đội đã đủ người làm Frontend và ưu tiên slot còn lại cho AI/ML và UI/UX.','2026-11-27 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(5,2,6,'mobile','Mình từng làm app Flutter quét mã vạch và chụp ảnh hóa đơn, có thể dựng bản mobile nhanh.','accepted','Rất cần bạn phụ trách app Flutter chụp toa thuốc.','2026-11-25 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(6,2,10,'ai_ml','Mình muốn phụ trách bước chuẩn hóa text OCR và đối chiếu tên thuốc qua OpenAI API.','pending',NULL,NULL,'2026-11-29 10:00:57','2026-11-29 10:00:57'),(7,3,1,'fullstack','Mình có thể hỗ trợ cả React/Next.js lẫn API tính toán chỉ số CO2 cho dự án GreenRoute.','pending',NULL,NULL,'2026-11-29 10:00:57','2026-11-29 10:00:57'),(8,3,11,'backend','Mình quen viết API Node.js và PostgreSQL, muốn tham gia phần quản lý tuyến xe buýt.','rejected','Đội đang ưu tiên bạn có kinh nghiệm xử lý dữ liệu bản đồ PostGIS.','2026-11-28 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(9,4,6,'mobile','Mình muốn đóng góp bản Flutter để người dùng quét bill trực tiếp trên điện thoại.','withdrawn',NULL,NULL,'2026-11-29 10:00:57','2026-11-29 10:00:57'),(10,5,1,'fullstack','Mình có thể dựng web client React + TypeScript kết nối luồng webcam với model PyTorch.','accepted','Chào mừng Khôi vào team, cùng hoàn thiện phần demo webcam nhé.','2026-11-23 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(11,6,11,'backend','Mình hỗ trợ viết API gom đơn theo giờ và kiểm tra postman collection cho cả nhóm.','accepted','Đã duyệt, bạn phối hợp cùng Đức phần backend và cache nhé.','2026-11-24 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(12,7,10,'ai_ml','Mình muốn phụ trách phân tích chuỗi thời gian lượng mưa và tổng hợp cảnh báo sớm.','accepted','Rất phù hợp với module dự báo ngập của dự án.','2026-11-17 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57');
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_16_043805_create_personal_access_tokens_table',1),(5,'2026_11_29_000001_add_profile_fields_to_users_table',1),(6,'2026_11_29_000002_create_skills_table',1),(7,'2026_11_29_000003_create_skill_user_table',1),(8,'2026_11_29_000004_create_projects_table',1),(9,'2026_11_29_000005_create_project_skill_table',1),(10,'2026_11_29_000006_create_project_members_table',1),(11,'2026_11_29_000007_create_applications_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `project_members`
--

LOCK TABLES `project_members` WRITE;
/*!40000 ALTER TABLE `project_members` DISABLE KEYS */;
INSERT INTO `project_members` VALUES (1,1,1,'fullstack','2026-11-19 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,1,3,'backend','2026-11-26 10:00:57','2026-11-29 10:00:56','2026-11-29 10:00:57'),(3,2,3,'backend','2026-11-19 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,2,6,'mobile','2026-11-25 10:00:57','2026-11-29 10:00:56','2026-11-29 10:00:57'),(5,3,8,'pm','2026-11-19 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,3,4,'frontend','2026-11-24 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,4,4,'frontend','2026-11-19 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,4,9,'fullstack','2026-11-27 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,5,5,'ai_ml','2026-11-19 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,5,1,'fullstack','2026-11-23 10:00:57','2026-11-29 10:00:56','2026-11-29 10:00:57'),(11,5,2,'ui_ux','2026-11-23 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,6,6,'mobile','2026-11-19 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(13,6,11,'backend','2026-11-24 10:00:57','2026-11-29 10:00:56','2026-11-29 10:00:57'),(14,6,7,'devops','2026-11-25 10:00:56','2026-11-29 10:00:56','2026-11-29 10:00:56'),(15,7,7,'devops','2026-11-19 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(16,7,9,'fullstack','2026-11-15 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(17,7,10,'ai_ml','2026-11-17 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(18,7,8,'pm','2026-11-15 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(19,8,1,'fullstack','2026-11-19 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(20,8,2,'ui_ux','2026-11-09 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57'),(21,8,11,'backend','2026-11-09 10:00:57','2026-11-29 10:00:57','2026-11-29 10:00:57');
/*!40000 ALTER TABLE `project_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `project_skill`
--

LOCK TABLES `project_skill` WRITE;
/*!40000 ALTER TABLE `project_skill` DISABLE KEYS */;
INSERT INTO `project_skill` VALUES (3,2),(5,2),(2,4),(5,4),(7,4),(6,5),(1,7),(4,7),(5,7),(8,7),(7,8),(3,9),(1,10),(4,10),(8,10),(1,11),(2,11),(6,11),(8,11),(4,12),(2,13),(6,13),(1,14),(2,14),(6,14),(8,14),(3,15),(7,15),(4,16),(6,17),(3,18),(8,18),(1,21),(2,21),(4,21),(5,22),(3,24),(5,24),(7,24),(7,25);
/*!40000 ALTER TABLE `project_skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,1,'StudyFlow AI — Trợ lý ôn thi thông minh','studyflow-ai','Biến slide bài giảng thành lộ trình ôn tập và bộ câu hỏi trắc nghiệm cá nhân hóa.','StudyFlow AI hỗ trợ sinh viên tải lên tài liệu PDF hoặc slide bài giảng, tự động trích xuất khái niệm trọng tâm, tạo flashcard và lịch nhắc ôn theo phương pháp lặp lại ngắt quãng. Đội mình cần thêm bạn AI/ML tinh chỉnh prompt RAG và bạn UI/UX hoàn thiện giao diện.','UIT Hackathon 2026','recruiting',NULL,'https://github.com/hackmate-vn/studyflow-ai',NULL,4,'[\"ai_ml\", \"ui_ux\"]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,3,'MediCheck VN — Cảnh báo tương tác thuốc bằng OCR','medicheck-vn','Chụp ảnh đơn thuốc để tra cứu liều dùng và phát hiện tương tác thuốc nguy hiểm.','Ứng dụng giúp người cao tuổi và bệnh nhân mãn tính chụp ảnh toa thuốc bằng điện thoại, nhận diện tên hoạt chất tiếng Việt và cảnh báo ngay nếu có thuốc dùng chung gây tác dụng phụ. Backend Laravel đã hoàn thành khung API, đang tuyển thêm Fullstack và AI/ML.','Google Solution Challenge VN 2026','recruiting',NULL,'https://github.com/hackmate-vn/medicheck-vn',NULL,4,'[\"fullstack\", \"ai_ml\"]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,8,'GreenRoute Sài Gòn — Lộ trình di chuyển xanh','greenroute-saigon','Gợi ý kết hợp xe buýt điện, metro và xe đạp công cộng kèm thống kê lượng CO2 tiết kiệm.','GreenRoute Sài Gòn tối ưu hành trình đi học và đi làm của sinh viên bằng cách kết nối dữ liệu tuyến buýt, metro Bến Thành – Suối Tiên và trạm xe đạp công cộng. Dự án có bảng xếp hạng sống xanh theo từng trường đại học.','Smart City Hackathon TP.HCM','recruiting',NULL,NULL,NULL,5,'[\"fullstack\", \"backend\", \"ui_ux\"]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,4,'ChiaTiềnNhanh — Tách hóa đơn nhóm bằng AI','chiatiennhanh-ocr','Quét hóa đơn ăn uống, tự nhận diện từng món và tạo mã QR chuyển khoản cho từng thành viên.','Giải quyết cảnh ngồi tính tay sau mỗi buổi liên hoan sinh viên: chỉ cần chụp hóa đơn, chọn món từng người gọi, hệ thống tự chia thuế/phí dịch vụ và xuất link thanh toán riêng. Đang tìm thêm bạn Mobile và UI/UX.','FPT Edu Hackathon 2026','recruiting',NULL,'https://github.com/hackmate-vn/chiatiennhanh-ocr',NULL,4,'[\"mobile\", \"ui_ux\", \"backend\"]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,5,'SignBridge AI — Phiên dịch ngôn ngữ ký hiệu Việt','signbridge-ai','Nhận diện cử chỉ tay qua webcam và chuyển thành văn bản tiếng Việt thời gian thực.','SignBridge AI giúp người khiếm thính giao tiếp thuận lợi hơn trong lớp học trực tuyến và quầy dịch vụ công. Đội đang trong giai đoạn tích hợp mô hình PyTorch vào giao diện web để chuẩn bị demo vòng bán kết.','JunctionX Vietnam 2026','in_progress',NULL,'https://github.com/hackmate-vn/signbridge-ai','https://signbridge-staging.hackmate.vn',4,'[\"frontend\"]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,6,'CampusEats — Đặt cơm nội khu ký túc xá ĐHQG','campuseats-express','Gom đơn đặt cơm trưa theo tòa nhà ký túc xá giúp giảm phí ship và chờ đợi giờ cao điểm.','Nền tảng kết nối các quán ăn quanh Làng Đại học với sinh viên ở ký túc xá theo khung giờ giao chung. Hiện đã hoàn thiện app Flutter và API đặt đơn, đang tối ưu cache Redis và kiểm thử tải.','PTIT TechFest 2026','in_progress',NULL,'https://github.com/hackmate-vn/campuseats-express',NULL,4,'[]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,7,'FloodWatch Mekong — Cảnh báo ngập & triều cường','floodwatch-mekong','Tổng hợp dữ liệu mực nước, lượng mưa và báo cáo cộng đồng theo thời gian thực cho ĐBSCL.','Sản phẩm đạt giải Nhì GreenTech Hackathon 2026. Hệ thống hiển thị bản đồ điểm ngập trực quan theo quận/huyện, gửi cảnh báo tuyến đường bị ngập sâu và gợi ý đường tránh an toàn.','GreenTech Hackathon 2026','completed',NULL,'https://github.com/hackmate-vn/floodwatch-mekong','https://floodwatch-mekong.vercel.app',4,'[]','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,1,'CVCraft — Tạo CV chuẩn ATS cho sinh viên IT','cvcraft-sinh-vien','Xây dựng CV song ngữ Việt – Anh và chấm điểm mức độ phù hợp với tin tuyển dụng thực tập.','Dự án hoàn thành tại WebDev Hackathon 2026. Sinh viên chỉ cần nhập thông tin dự án đồ án môn học, hệ thống tự định dạng CV chuẩn ATS xuất PDF và gợi ý kỹ năng còn thiếu theo vị trí thực tập mong muốn.','WebDev Hackathon 2026','completed',NULL,'https://github.com/hackmate-vn/cvcraft-sinh-vien','https://cvcraft-demo.hackmate.vn',3,'[]','2026-11-29 10:00:57','2026-11-29 10:00:57');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `skill_user`
--

LOCK TABLES `skill_user` WRITE;
/*!40000 ALTER TABLE `skill_user` DISABLE KEYS */;
INSERT INTO `skill_user` VALUES (1,2,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(1,7,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(1,11,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(1,14,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(1,25,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,10,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,18,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,19,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,20,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,3,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,11,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,14,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,17,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,24,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,2,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,7,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,9,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,10,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,4,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,21,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,22,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,23,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,5,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,13,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,25,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,26,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,15,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,17,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,24,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,25,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,6,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,18,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,25,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,26,'beginner','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,1,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,8,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,12,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,16,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,24,'beginner','2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,4,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,6,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,21,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,25,'beginner','2026-11-29 10:00:56','2026-11-29 10:00:56'),(11,2,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(11,12,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(11,15,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(11,26,'advanced','2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,1,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,7,'beginner','2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,10,'intermediate','2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,25,'beginner','2026-11-29 10:00:56','2026-11-29 10:00:56');
/*!40000 ALTER TABLE `skill_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `skills`
--

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` VALUES (1,'JavaScript','javascript','language','2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,'TypeScript','typescript','language','2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,'PHP','php','language','2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,'Python','python','language','2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,'Dart','dart','language','2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,'SQL','sql','language','2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,'React','react','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,'Vue','vue','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,'Next.js','nextjs','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,'Tailwind CSS','tailwind-css','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(11,'Laravel','laravel','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,'Node.js','nodejs','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(13,'Flutter','flutter','framework','2026-11-29 10:00:56','2026-11-29 10:00:56'),(14,'MySQL','mysql','database','2026-11-29 10:00:56','2026-11-29 10:00:56'),(15,'PostgreSQL','postgresql','database','2026-11-29 10:00:56','2026-11-29 10:00:56'),(16,'MongoDB','mongodb','database','2026-11-29 10:00:56','2026-11-29 10:00:56'),(17,'Redis','redis','database','2026-11-29 10:00:56','2026-11-29 10:00:56'),(18,'Figma','figma','design','2026-11-29 10:00:56','2026-11-29 10:00:56'),(19,'UI/UX Design','ui-ux-design','design','2026-11-29 10:00:56','2026-11-29 10:00:56'),(20,'Prototyping','prototyping','design','2026-11-29 10:00:56','2026-11-29 10:00:56'),(21,'OpenAI API','openai-api','ai_ml','2026-11-29 10:00:56','2026-11-29 10:00:56'),(22,'PyTorch','pytorch','ai_ml','2026-11-29 10:00:56','2026-11-29 10:00:56'),(23,'LangChain','langchain','ai_ml','2026-11-29 10:00:56','2026-11-29 10:00:56'),(24,'Docker','docker','tool','2026-11-29 10:00:56','2026-11-29 10:00:56'),(25,'Git','git','tool','2026-11-29 10:00:56','2026-11-29 10:00:56'),(26,'Postman','postman','tool','2026-11-29 10:00:56','2026-11-29 10:00:56');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Nguyễn Minh Khôi','demo@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Sinh viên năm 3 thích xây dựng sản phẩm web full-stack nhanh cho hackathon, từng tham gia UIT Hackathon và JunctionX.','ĐH Công nghệ Thông tin (UIT)','Kỹ thuật Phần mềm','fullstack','intermediate','https://github.com/minhkhoi-uit','https://minhkhoi.dev',1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(2,'Trần Thảo Linh','linh.tran@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Thiết kế giao diện sản phẩm số, tập trung vào trải nghiệm người dùng gọn gàng và wireframe nhanh trong 48 giờ.','ĐH Khoa học Tự nhiên TP.HCM','Công nghệ Thông tin','ui_ux','advanced','https://github.com/thaolinh-ui','https://behance.net/thaolinh-ui',1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(3,'Lê Quang Huy','huy.le@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Chuyên thiết kế RESTful API, tối ưu truy vấn MySQL và triển khai backend ổn định cho các đội thi.','ĐH Bách khoa TP.HCM','Khoa học Máy tính','backend','advanced','https://github.com/quanghuy-bk',NULL,1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(4,'Phạm Ngọc Ánh','anh.pham@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Frontend developer yêu thích React và Next.js, có kinh nghiệm dựng dashboard và landing page demo pitch.','ĐH FPT TP.HCM','Kỹ thuật Phần mềm','frontend','intermediate','https://github.com/ngocanh-fpt','https://ngocanh.vercel.app',1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(5,'Võ Hoàng Nam','nam.vo@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Nghiên cứu thị giác máy tính và tích hợp LLM/RAG vào ứng dụng giáo dục và y tế.','ĐH Công nghệ Thông tin (UIT)','Trí tuệ Nhân tạo','ai_ml','advanced','https://github.com/hoangnam-ai',NULL,1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(6,'Nguyễn Khánh Vy','vy.nguyen@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Phát triển ứng dụng di động đa nền tảng bằng Flutter, có thể kết nối camera OCR và thông báo nhanh.','Học viện Công nghệ Bưu chính Viễn thông (PTIT)','Công nghệ Đa phương tiện','mobile','intermediate','https://github.com/khanhvy-ptit',NULL,1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(7,'Bùi Anh Đức','duc.bui@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Phụ trách Docker, CI/CD và vận hành server demo để đội thi không gặp sự cố lúc thuyết trình.','ĐH Bách khoa Hà Nội','Kỹ thuật Máy tính','devops','advanced','https://github.com/anhduc-hust','https://anhduc.ops.vn',0,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(8,'Đỗ Thu Trang','trang.do@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Điều phối tiến độ đội thi, viết kịch bản demo và chuẩn bị slide pitch cho các vòng chung kết hackathon.','ĐH FPT Hà Nội','Hệ thống Thông tin','pm','intermediate',NULL,'https://thutrang.notion.site',1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(9,'Huỳnh Gia Khang','khang.huynh@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Fullstack Vue + Node.js, quen làm việc nhóm tốc độ cao và tích hợp bản đồ/API bên thứ ba.','ĐH Bách khoa TP.HCM','Kỹ thuật Phần mềm','fullstack','intermediate','https://github.com/giakhang-bk',NULL,1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(10,'Đặng Yến Nhi','nhi.dang@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Sinh viên năm 2 đam mê xử lý dữ liệu và tích hợp OpenAI API vào các bài toán thực tế.','ĐH Khoa học Tự nhiên TP.HCM','Khoa học Dữ liệu','ai_ml','beginner','https://github.com/yennhi-hcmus',NULL,1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(11,'Hoàng Anh Tú','tu.hoang@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Backend developer chuyên Node.js/TypeScript và PostgreSQL, thích viết API sạch và tài liệu Postman rõ ràng.','Học viện Công nghệ Bưu chính Viễn thông (PTIT)','An toàn Thông tin','backend','intermediate','https://github.com/anhtu-ptit',NULL,1,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56'),(12,'Trương Quốc Bảo','bao.truong@hackmate.vn','2026-11-29 10:00:56','$2y$12$HYDwELJ9msDxV/Mcy9eSoeYD7uzYlsIY0PXNKXVu7k7.3gAGL3a1.',NULL,'Sinh viên năm 2 đang học React và Tailwind CSS, mong muốn tham gia hackathon đầu tiên để tích lũy kinh nghiệm.','ĐH Công nghệ Thông tin (UIT)','Hệ thống Thông tin','frontend','beginner','https://github.com/quocbao-uit',NULL,0,NULL,'2026-11-29 10:00:56','2026-11-29 10:00:56');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30  0:01:26
