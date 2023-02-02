/*
SQLyog Community v13.1.6 (64 bit)
MySQL - 10.4.27-MariaDB : Database - startup_support
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`startup_support` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `startup_support`;

/*Table structure for table `chat` */

DROP TABLE IF EXISTS `chat`;

CREATE TABLE `chat` (
  `chat_id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) DEFAULT NULL,
  `reciever_id` int(11) DEFAULT NULL,
  `chat` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`chat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `chat` */

/*Table structure for table `collab_acheivement` */

DROP TABLE IF EXISTS `collab_acheivement`;

CREATE TABLE `collab_acheivement` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `organization_id` int(11) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `post` varchar(500) DEFAULT NULL,
  `type` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `collab_acheivement` */

insert  into `collab_acheivement`(`id`,`organization_id`,`title`,`post`,`type`) values 
(1,1,'nbhj','static/video/7a869c1e-a954-42e8-8003-0e3fcb712e5e.mp4','video'),
(2,2,'Our new team are hired','static/image/b96b3d42-f36e-4874-b62d-baafea2c7eb8p','photo'),
(3,1,'adfsghj','static/image/b96b3d42-f36e-4874-b62d-baafea2c7eb8p','photo'),
(4,1,'zzzzzzzzzzzz','static/video/7a869c1e-a954-42e8-8003-0e3fcb712e5e.mp4','video'),
(5,1,'xxxxxxxxxxxxxxxxxx','static/image/f662ef47-8c28-4b1d-9ba2-7e2070d62153Screenshot (12).png','photo'),
(6,2,'Abc','static/image/68a77ee6-c199-4225-955c-04c6a4e0cb65Screenshot (4).png','photo');

/*Table structure for table `dm` */

DROP TABLE IF EXISTS `dm`;

CREATE TABLE `dm` (
  `feedback_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `feedback` varchar(50) DEFAULT NULL,
  `organization_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`feedback_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `dm` */

insert  into `dm`(`feedback_id`,`user_id`,`feedback`,`organization_id`) values 
(1,1,'jxjchzgxv',1),
(2,2,'qwerty',1),
(3,2,'qwerty',1),
(4,2,'qwerty',1),
(5,2,'qwerty',1),
(6,2,'qwerty',1),
(7,2,'qwerty',1),
(8,2,'qwerty',1),
(9,2,'qwerty',1),
(10,2,'qwerty',1),
(11,2,'qwerty',1),
(12,2,'qwerty',1),
(13,2,'qwerty',1),
(14,3,'hello',1),
(15,1,'hai',1),
(16,3,'hi',1),
(17,3,'hi',3),
(18,3,'hlooo',3),
(19,3,'adffg',3),
(20,3,'adffg',3),
(21,3,'qeerfgdfh',3),
(22,3,'qqerrtyuu',3),
(23,4,'qwetttyu',3);

/*Table structure for table `feedback` */

DROP TABLE IF EXISTS `feedback`;

CREATE TABLE `feedback` (
  `feedback_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `feedback` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`feedback_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `feedback` */

insert  into `feedback`(`feedback_id`,`user_id`,`feedback`) values 
(1,1,'jxjchzgxv'),
(2,2,'qwerty'),
(3,2,'qwerty'),
(4,2,'qwerty'),
(5,2,'qwerty'),
(6,2,'qwerty'),
(7,2,'qwerty'),
(8,2,'qwerty'),
(9,2,'qwerty'),
(10,2,'qwerty'),
(11,2,'qwerty'),
(12,2,'qwerty'),
(13,2,'qwerty'),
(14,3,'hello'),
(15,1,'hmvcjnk'),
(16,3,'qwerty uiop'),
(17,3,'asdfgg'),
(18,3,'asdf');

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `login_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `user_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`login_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `login` */

insert  into `login`(`login_id`,`user_name`,`password`,`user_type`) values 
(1,'admin','admin','admin'),
(2,'or','or','organization'),
(3,'uu','uu','user'),
(4,'fuffhc','cduccfh','user'),
(6,'staff','staff','user'),
(7,'anu','anu@123','user'),
(9,'aaanjali103@gmail.com','123','organization'),
(10,'a','a','user');

/*Table structure for table `notification` */

DROP TABLE IF EXISTS `notification`;

CREATE TABLE `notification` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `organization_id` int(11) DEFAULT NULL,
  `notification` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`notification_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `notification` */

insert  into `notification`(`notification_id`,`organization_id`,`notification`) values 
(1,1,'kjbhjbjnj'),
(2,1,'dasfsgh'),
(3,1,'qwertyui'),
(4,2,'QWERTY');

/*Table structure for table `organization` */

DROP TABLE IF EXISTS `organization`;

CREATE TABLE `organization` (
  `organization_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `organization_name` varchar(50) DEFAULT NULL,
  `established_on` varchar(50) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`organization_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `organization` */

insert  into `organization`(`organization_id`,`login_id`,`organization_name`,`established_on`,`address`,`contact`,`email`) values 
(1,2,'jgbhjlhj','2022','tgky,hj','589546259','mebinmathew006@gmail.com'),
(2,8,'Florida','2001-09-21','Irinjalakuda\r\nNear Private Bus stand ','2885611','mebinmathew006@gmail.com'),
(3,9,'Qwerty','2023-03-21','Thrissur \r\nNear KSRTC Bus stand','8086468858','aaanjali103@gmail.com');

/*Table structure for table `post` */

DROP TABLE IF EXISTS `post`;

CREATE TABLE `post` (
  `post_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `img_video` varchar(1000) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `content` varchar(100) DEFAULT NULL,
  `type` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `post` */

insert  into `post`(`post_id`,`user_id`,`img_video`,`title`,`content`,`type`) values 
(1,1,'static/979b8730-30dc-4b48-9a1b-b2b282fbed15.mp4','kighihhi','cucuuvib','Video'),
(2,1,'static/5b8463fd-6fc0-446a-929d-3482a8c3f610.mp4','kighihhi','cucuuvib','Video'),
(3,1,'static/0c88739d-e9df-417e-b6ed-ad8fe5922a26.jpeg','j bhc','chcgiho','Photo'),
(4,1,'static/45d34b15-9e22-40c3-9a9d-b364779d12cc.mp4','gpjccjvi','cjcjcvjv','Video'),
(5,3,'static/cfecedc8-8b9b-49c4-9a16-096ac2d3ce52.jpeg','Uni essential package','Specially refered for beginners\n','Photo'),
(6,2,'static/336ced5f-af06-403f-8909-c53795fa2435.mp4','jvvbb','jcccvn','Video'),
(7,3,'static/f3ecad6f-98d0-4e0e-adc4-282f6ca134cc.jpeg','qwee','qweert','Photo'),
(8,3,'static/0ee071cb-965b-49fa-b81d-1c50893a6687.mp4','addf','addghh','Video'),
(9,3,'static/e29bfccb-a9b0-4b68-bf83-a0e16b11ce7c.jpeg','trial','qwerty','Photo'),
(10,3,'static/194327cb-0edd-4fe4-b75c-57ff53c3a67f.mp4','gift','video','Video');

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `qualification` varchar(50) DEFAULT NULL,
  `designation` varchar(50) DEFAULT NULL,
  `skills` varchar(50) DEFAULT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `user` */

insert  into `user`(`user_id`,`login_id`,`first_name`,`last_name`,`phone`,`email`,`qualification`,`designation`,`skills`,`profile_image`) values 
(1,3,'Abcd','vbcdz','9876543211','zhgfdgvb@xhgf.hfg','gfhsff','sgfzhgd','FHagdfh','fdhg'),
(2,6,'bkgf','hbfhk','0987654326','jcjcjv@gghj.com','khvvn','jcvjvjvkv','ufufuchc','static/e9a0a6f2-7bdf-464f-a437-0a32e33a5a4dabc.jpg'),
(3,7,'Anu','A','8089040020','aaanjali103@gmail.com','BA','Student','Good communication skill','static/2b482d18-6f57-4003-92ab-9e35c9c10d31abc.jpg'),
(4,10,'A','A','9495668858','aaa@gmail.com','BA','student','Listener','static/381e8cae-b589-4e5c-9a1e-502910a095cbabc.jpg');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
