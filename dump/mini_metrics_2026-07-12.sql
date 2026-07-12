# ************************************************************
# Sequel Ace SQL dump
# Version 20067
#
# https://sequel-ace.com/
# https://github.com/Sequel-Ace/Sequel-Ace
#
# Host: localhost (MySQL 9.0.1)
# Database: mini_metrics
# Generation Time: 2026-07-12 18:31:12 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE='NO_AUTO_VALUE_ON_ZERO', SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# Dump of table page_views
# ------------------------------------------------------------

DROP TABLE IF EXISTS `page_views`;

CREATE TABLE `page_views` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uri` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `browser` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `page_views` WRITE;
/*!40000 ALTER TABLE `page_views` DISABLE KEYS */;

INSERT INTO `page_views` (`id`, `uri`, `session`, `source`, `country`, `browser`, `device`, `created_at`, `updated_at`)
VALUES
	(1,'/','Ou1aaywT8CxbC5BLyzQjMJfXkULFzW2gwLWCSCy0',NULL,'United States','Chrome','desktop','2026-07-12 17:19:18','2026-07-12 17:19:18'),
	(2,'/','kR7mNpQ2vXbT9wLzHfJd3sYcE8gAuVnK1oPiRt5Q','https://www.google.com/','Saudi Arabia','Chrome','mobile','2026-07-01 08:12:44','2026-07-01 08:12:44'),
	(3,'/pricing','kR7mNpQ2vXbT9wLzHfJd3sYcE8gAuVnK1oPiRt5Q',NULL,'Saudi Arabia','Chrome','mobile','2026-07-01 08:14:02','2026-07-01 08:14:02'),
	(4,'/contact','kR7mNpQ2vXbT9wLzHfJd3sYcE8gAuVnK1oPiRt5Q',NULL,'Saudi Arabia','Chrome','mobile','2026-07-01 08:17:31','2026-07-01 08:17:31'),
	(5,'/','aZ4xCvB6nM8kJhG2fDsA1qWeRtYuIoP7lKjHgFd3','https://www.bing.com/','United Kingdom','Firefox','desktop','2026-07-01 11:03:57','2026-07-01 11:03:57'),
	(6,'/features','aZ4xCvB6nM8kJhG2fDsA1qWeRtYuIoP7lKjHgFd3',NULL,'United Kingdom','Firefox','desktop','2026-07-01 11:05:20','2026-07-01 11:05:20'),
	(7,'/blog','Ty6HbNm3QwErTyUiOpAsDfGhJkLzXcVbNm9QwEr2','https://t.co/','Germany','Safari','tablet','2026-07-01 15:41:09','2026-07-01 15:41:09'),
	(8,'/blog/getting-started-with-laravel','Ty6HbNm3QwErTyUiOpAsDfGhJkLzXcVbNm9QwEr2',NULL,'Germany','Safari','tablet','2026-07-01 15:43:55','2026-07-01 15:43:55'),
	(9,'/','pL9oK8iJ7uH6yG5tF4rD3eS2wA1qZxCvBnM0kJh5',NULL,'India','Chrome','mobile','2026-07-02 06:22:13','2026-07-02 06:22:13'),
	(10,'/docs','pL9oK8iJ7uH6yG5tF4rD3eS2wA1qZxCvBnM0kJh5',NULL,'India','Chrome','mobile','2026-07-02 06:25:48','2026-07-02 06:25:48'),
	(11,'/docs/installation','pL9oK8iJ7uH6yG5tF4rD3eS2wA1qZxCvBnM0kJh5',NULL,'India','Chrome','mobile','2026-07-02 06:29:02','2026-07-02 06:29:02'),
	(12,'/','Xn2Vb5Cz8Mq1Wr4Ty7Ui0Op3As6Df9Gh2Jk5Ll8T','https://news.ycombinator.com/','United States','Firefox','desktop','2026-07-02 13:55:30','2026-07-02 13:55:30'),
	(13,'/pricing','Xn2Vb5Cz8Mq1Wr4Ty7Ui0Op3As6Df9Gh2Jk5Ll8T',NULL,'United States','Firefox','desktop','2026-07-02 13:58:11','2026-07-02 13:58:11'),
	(14,'/register','Xn2Vb5Cz8Mq1Wr4Ty7Ui0Op3As6Df9Gh2Jk5Ll8T',NULL,'United States','Firefox','desktop','2026-07-02 14:02:47','2026-07-02 14:02:47'),
	(15,'/','9dF3gH6jK0lZ2xC5vB8nM1qW4eR7tY0uI3oP6aS9','https://www.facebook.com/','Egypt','Samsung Internet','mobile','2026-07-03 09:14:26','2026-07-03 09:14:26'),
	(16,'/about','9dF3gH6jK0lZ2xC5vB8nM1qW4eR7tY0uI3oP6aS9',NULL,'Egypt','Samsung Internet','mobile','2026-07-03 09:16:58','2026-07-03 09:16:58'),
	(17,'/','Qw1Er2Ty3Ui4Op5As6Df7Gh8Jk9Lz0Xc1Vb2Nm3P','https://www.google.com/','Canada','Edge','desktop','2026-07-03 17:38:04','2026-07-03 17:38:04'),
	(18,'/blog/top-10-seo-tips','Qw1Er2Ty3Ui4Op5As6Df7Gh8Jk9Lz0Xc1Vb2Nm3P',NULL,'Canada','Edge','desktop','2026-07-03 17:41:19','2026-07-03 17:41:19'),
	(19,'/blog','Qw1Er2Ty3Ui4Op5As6Df7Gh8Jk9Lz0Xc1Vb2Nm3P',NULL,'Canada','Edge','desktop','2026-07-03 17:46:33','2026-07-03 17:46:33'),
	(20,'/','mN8bV6cX4zL2kJ0hG9fD7sA5qW3eR1tY8uI6oP4a',NULL,'France','Safari','desktop','2026-07-04 10:07:52','2026-07-04 10:07:52'),
	(21,'/features','mN8bV6cX4zL2kJ0hG9fD7sA5qW3eR1tY8uI6oP4a',NULL,'France','Safari','desktop','2026-07-04 10:09:40','2026-07-04 10:09:40'),
	(22,'/pricing','mN8bV6cX4zL2kJ0hG9fD7sA5qW3eR1tY8uI6oP4a',NULL,'France','Safari','desktop','2026-07-04 10:12:25','2026-07-04 10:12:25'),
	(23,'/','Hj4Kl7Zx0Cv3Bn6Mq9Wr2Ty5Ui8Op1As4Df7Gh0J','https://duckduckgo.com/','Netherlands','Firefox','mobile','2026-07-04 19:31:07','2026-07-04 19:31:07'),
	(24,'/login','Hj4Kl7Zx0Cv3Bn6Mq9Wr2Ty5Ui8Op1As4Df7Gh0J',NULL,'Netherlands','Firefox','mobile','2026-07-04 19:33:12','2026-07-04 19:33:12'),
	(25,'/dashboard','Hj4Kl7Zx0Cv3Bn6Mq9Wr2Ty5Ui8Op1As4Df7Gh0J',NULL,'Netherlands','Firefox','mobile','2026-07-04 19:34:03','2026-07-04 19:34:03'),
	(26,'/','3sD6fG9hJ2kL5zX8cV1bN4mQ7wE0rT3yU6iO9pA2','https://www.google.com/','Brazil','Chrome','desktop','2026-07-05 12:20:41','2026-07-05 12:20:41'),
	(27,'/products/analytics','3sD6fG9hJ2kL5zX8cV1bN4mQ7wE0rT3yU6iO9pA2',NULL,'Brazil','Chrome','desktop','2026-07-05 12:24:16','2026-07-05 12:24:16'),
	(28,'/','Vb7Nm0Qw3Er6Ty9Ui2Op5As8Df1Gh4Jk7Lz0Xc3V',NULL,'Japan','Safari','mobile','2026-07-05 21:48:59','2026-07-05 21:48:59'),
	(29,'/about','Vb7Nm0Qw3Er6Ty9Ui2Op5As8Df1Gh4Jk7Lz0Xc3V',NULL,'Japan','Safari','mobile','2026-07-05 21:50:22','2026-07-05 21:50:22'),
	(30,'/','uY5tR8eW1qA4zS7xD0cF3vG6bH9nJ2mK5lP8oI1u','https://www.linkedin.com/','United States','Chrome','desktop','2026-07-06 08:44:17','2026-07-06 08:44:17'),
	(31,'/features','uY5tR8eW1qA4zS7xD0cF3vG6bH9nJ2mK5lP8oI1u',NULL,'United States','Chrome','desktop','2026-07-06 08:47:03','2026-07-06 08:47:03'),
	(32,'/pricing','uY5tR8eW1qA4zS7xD0cF3vG6bH9nJ2mK5lP8oI1u',NULL,'United States','Chrome','desktop','2026-07-06 08:52:36','2026-07-06 08:52:36'),
	(33,'/register','uY5tR8eW1qA4zS7xD0cF3vG6bH9nJ2mK5lP8oI1u',NULL,'United States','Chrome','desktop','2026-07-06 08:55:48','2026-07-06 08:55:48'),
	(34,'/','Ll3Kk6Jj9Hh2Gg5Ff8Dd1Ss4Aa7Zz0Xx3Cc6Vv9B','https://www.google.com/','United Arab Emirates','Chrome','mobile','2026-07-06 16:09:25','2026-07-06 16:09:25'),
	(35,'/contact','Ll3Kk6Jj9Hh2Gg5Ff8Dd1Ss4Aa7Zz0Xx3Cc6Vv9B',NULL,'United Arab Emirates','Chrome','mobile','2026-07-06 16:12:40','2026-07-06 16:12:40'),
	(36,'/blog','7gH0jK3lZ6xC9vB2nM5qW8eR1tY4uI7oP0aS3dF6','https://t.co/','Australia','Firefox','desktop','2026-07-07 07:55:11','2026-07-07 07:55:11'),
	(37,'/blog/getting-started-with-laravel','7gH0jK3lZ6xC9vB2nM5qW8eR1tY4uI7oP0aS3dF6',NULL,'Australia','Firefox','desktop','2026-07-07 07:58:47','2026-07-07 07:58:47'),
	(38,'/docs','7gH0jK3lZ6xC9vB2nM5qW8eR1tY4uI7oP0aS3dF6',NULL,'Australia','Firefox','desktop','2026-07-07 08:04:29','2026-07-07 08:04:29'),
	(39,'/','Rt2Yu5Io8Pa1Sd4Fg7Hj0Kl3Zx6Cv9Bn2Mq5Wr8T',NULL,'Saudi Arabia','Safari','tablet','2026-07-07 14:26:53','2026-07-07 14:26:53'),
	(40,'/pricing','Rt2Yu5Io8Pa1Sd4Fg7Hj0Kl3Zx6Cv9Bn2Mq5Wr8T',NULL,'Saudi Arabia','Safari','tablet','2026-07-07 14:29:31','2026-07-07 14:29:31'),
	(41,'/','cV1bN4mQ7wE0rT3yU6iO9pA2sD5fG8hJ1kL4zX7c','https://www.bing.com/','United Kingdom','Edge','desktop','2026-07-08 09:38:44','2026-07-08 09:38:44'),
	(42,'/features','cV1bN4mQ7wE0rT3yU6iO9pA2sD5fG8hJ1kL4zX7c',NULL,'United Kingdom','Edge','desktop','2026-07-08 09:41:12','2026-07-08 09:41:12'),
	(43,'/','Ii9Oo2Pp5Aa8Ss1Dd4Ff7Gg0Hh3Jj6Kk9Ll2Zz5X','https://www.google.com/','India','Chrome','mobile','2026-07-08 18:03:27','2026-07-08 18:03:27'),
	(44,'/blog/top-10-seo-tips','Ii9Oo2Pp5Aa8Ss1Dd4Ff7Gg0Hh3Jj6Kk9Ll2Zz5X',NULL,'India','Chrome','mobile','2026-07-08 18:07:55','2026-07-08 18:07:55'),
	(45,'/','4eR7tY0uI3oP6aS9dF2gH5jK8lZ1xC4vB7nM0qW3',NULL,'Germany','Opera','desktop','2026-07-09 11:12:36','2026-07-09 11:12:36'),
	(46,'/docs','4eR7tY0uI3oP6aS9dF2gH5jK8lZ1xC4vB7nM0qW3',NULL,'Germany','Opera','desktop','2026-07-09 11:15:04','2026-07-09 11:15:04'),
	(47,'/docs/installation','4eR7tY0uI3oP6aS9dF2gH5jK8lZ1xC4vB7nM0qW3',NULL,'Germany','Opera','desktop','2026-07-09 11:19:48','2026-07-09 11:19:48'),
	(48,'/','Zx8Cv1Bn4Mq7Wr0Ty3Ui6Op9As2Df5Gh8Jk1Lz4X','https://www.facebook.com/','Egypt','Chrome','mobile','2026-07-09 20:41:59','2026-07-09 20:41:59'),
	(49,'/about','Zx8Cv1Bn4Mq7Wr0Ty3Ui6Op9As2Df5Gh8Jk1Lz4X',NULL,'Egypt','Chrome','mobile','2026-07-09 20:44:23','2026-07-09 20:44:23'),
	(50,'/','Bn5Mq8Wr1Ty4Ui7Op0As3Df6Gh9Jk2Lz5Xc8Vb1N','https://www.google.com/','United States','Chrome','desktop','2026-07-10 09:02:15','2026-07-10 09:02:15'),
	(51,'/features','Bn5Mq8Wr1Ty4Ui7Op0As3Df6Gh9Jk2Lz5Xc8Vb1N',NULL,'United States','Chrome','desktop','2026-07-10 09:05:41','2026-07-10 09:05:41'),
	(52,'/pricing','Bn5Mq8Wr1Ty4Ui7Op0As3Df6Gh9Jk2Lz5Xc8Vb1N',NULL,'United States','Chrome','desktop','2026-07-10 09:11:09','2026-07-10 09:11:09'),
	(53,'/','0aS3dF6gH9jK2lZ5xC8vB1nM4qW7eR0tY3uI6oP9',NULL,'Canada','Safari','mobile','2026-07-10 15:37:52','2026-07-10 15:37:52'),
	(54,'/contact','0aS3dF6gH9jK2lZ5xC8vB1nM4qW7eR0tY3uI6oP9',NULL,'Canada','Safari','mobile','2026-07-10 15:40:18','2026-07-10 15:40:18'),
	(55,'/','Ww4Ee7Rr0Tt3Yy6Uu9Ii2Oo5Pp8Aa1Ss4Dd7Ff0G','https://news.ycombinator.com/','France','Firefox','desktop','2026-07-11 10:19:33','2026-07-11 10:19:33'),
	(56,'/blog','Ww4Ee7Rr0Tt3Yy6Uu9Ii2Oo5Pp8Aa1Ss4Dd7Ff0G',NULL,'France','Firefox','desktop','2026-07-11 10:23:07','2026-07-11 10:23:07'),
	(57,'/blog/getting-started-with-laravel','Ww4Ee7Rr0Tt3Yy6Uu9Ii2Oo5Pp8Aa1Ss4Dd7Ff0G',NULL,'France','Firefox','desktop','2026-07-11 10:28:44','2026-07-11 10:28:44'),
	(58,'/','6oP9aS2dF5gH8jK1lZ4xC7vB0nM3qW6eR9tY2uI5','https://www.google.com/','Saudi Arabia','Chrome','mobile','2026-07-11 19:05:26','2026-07-11 19:05:26'),
	(59,'/pricing','6oP9aS2dF5gH8jK1lZ4xC7vB0nM3qW6eR9tY2uI5',NULL,'Saudi Arabia','Chrome','mobile','2026-07-11 19:08:51','2026-07-11 19:08:51'),
	(60,'/register','6oP9aS2dF5gH8jK1lZ4xC7vB0nM3qW6eR9tY2uI5',NULL,'Saudi Arabia','Chrome','mobile','2026-07-11 19:13:02','2026-07-11 19:13:02'),
	(61,'/','Nm1Qw4Er7Ty0Ui3Op6As9Df2Gh5Jk8Lz1Xc4Vb7N','https://www.linkedin.com/','United Kingdom','Edge','tablet','2026-07-12 08:47:14','2026-07-12 08:47:14'),
	(62,'/products/analytics','Nm1Qw4Er7Ty0Ui3Op6As9Df2Gh5Jk8Lz1Xc4Vb7N',NULL,'United Kingdom','Edge','tablet','2026-07-12 08:51:39','2026-07-12 08:51:39'),
	(63,'/','5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5aS8dF1gH4',NULL,'India','Samsung Internet','mobile','2026-07-12 12:33:58','2026-07-12 12:33:58'),
	(64,'/docs','5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5aS8dF1gH4',NULL,'India','Samsung Internet','mobile','2026-07-12 12:36:20','2026-07-12 12:36:20'),
	(65,'/login','5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5aS8dF1gH4',NULL,'India','Samsung Internet','mobile','2026-07-12 12:40:07','2026-07-12 12:40:07'),
	(66,'/','Ab3Cd6Ef9Gh2Ij5Kl8Mn1Op4Qr7St0Uv3Wx6Yz9A','https://www.google.com/','United States','Chrome','desktop','2026-06-01 07:41:52','2026-06-01 07:41:52'),
	(67,'/features','Ab3Cd6Ef9Gh2Ij5Kl8Mn1Op4Qr7St0Uv3Wx6Yz9A',NULL,'United States','Chrome','desktop','2026-06-01 07:44:19','2026-06-01 07:44:19'),
	(68,'/pricing','Ab3Cd6Ef9Gh2Ij5Kl8Mn1Op4Qr7St0Uv3Wx6Yz9A',NULL,'United States','Chrome','desktop','2026-06-01 07:49:03','2026-06-01 07:49:03'),
	(69,'/','Zy8Xw5Vu2Ts9Rq6Po3Nm0Lk7Ji4Hg1Fe8Dc5Ba2Z',NULL,'Saudi Arabia','Safari','mobile','2026-06-02 09:15:36','2026-06-02 09:15:36'),
	(70,'/about','Zy8Xw5Vu2Ts9Rq6Po3Nm0Lk7Ji4Hg1Fe8Dc5Ba2Z',NULL,'Saudi Arabia','Safari','mobile','2026-06-02 09:18:07','2026-06-02 09:18:07'),
	(71,'/blog','1qA2wS3eD4rF5tG6yH7uJ8iK9oL0pZ1xC2vB3nM4','https://t.co/','United Kingdom','Firefox','desktop','2026-06-02 16:22:48','2026-06-02 16:22:48'),
	(72,'/blog/top-10-seo-tips','1qA2wS3eD4rF5tG6yH7uJ8iK9oL0pZ1xC2vB3nM4',NULL,'United Kingdom','Firefox','desktop','2026-06-02 16:26:31','2026-06-02 16:26:31'),
	(73,'/contact','1qA2wS3eD4rF5tG6yH7uJ8iK9oL0pZ1xC2vB3nM4',NULL,'United Kingdom','Firefox','desktop','2026-06-02 16:31:15','2026-06-02 16:31:15'),
	(74,'/','Mk9Nj8Bh7Vg6Cf5Xd4Zs3Aq2Wp1Eo0Ri9Tu8Yv7M','https://www.bing.com/','Germany','Edge','desktop','2026-06-03 10:58:12','2026-06-03 10:58:12'),
	(75,'/docs','Mk9Nj8Bh7Vg6Cf5Xd4Zs3Aq2Wp1Eo0Ri9Tu8Yv7M',NULL,'Germany','Edge','desktop','2026-06-03 11:01:44','2026-06-03 11:01:44'),
	(76,'/','5tY8uI1oP4aS7dF0gH3jK6lZ9xC2vB5nM8qW1eR4','https://www.facebook.com/','Egypt','Samsung Internet','mobile','2026-06-04 08:33:27','2026-06-04 08:33:27'),
	(77,'/pricing','5tY8uI1oP4aS7dF0gH3jK6lZ9xC2vB5nM8qW1eR4',NULL,'Egypt','Samsung Internet','mobile','2026-06-04 08:36:55','2026-06-04 08:36:55'),
	(78,'/register','5tY8uI1oP4aS7dF0gH3jK6lZ9xC2vB5nM8qW1eR4',NULL,'Egypt','Samsung Internet','mobile','2026-06-04 08:41:20','2026-06-04 08:41:20'),
	(79,'/','Pq2Rs5Tu8Vw1Xy4Za7Bc0De3Fg6Hi9Jk2Lm5No8P',NULL,'India','Chrome','mobile','2026-06-05 06:47:09','2026-06-05 06:47:09'),
	(80,'/docs/installation','Pq2Rs5Tu8Vw1Xy4Za7Bc0De3Fg6Hi9Jk2Lm5No8P',NULL,'India','Chrome','mobile','2026-06-05 06:52:41','2026-06-05 06:52:41'),
	(81,'/','7wE0rT3yU6iO9pA2sD5fG8hJ1kL4zX7cV0bN3mQ6','https://news.ycombinator.com/','United States','Firefox','desktop','2026-06-06 14:12:38','2026-06-06 14:12:38'),
	(82,'/features','7wE0rT3yU6iO9pA2sD5fG8hJ1kL4zX7cV0bN3mQ6',NULL,'United States','Firefox','desktop','2026-06-06 14:15:02','2026-06-06 14:15:02'),
	(83,'/products/analytics','7wE0rT3yU6iO9pA2sD5fG8hJ1kL4zX7cV0bN3mQ6',NULL,'United States','Firefox','desktop','2026-06-06 14:20:47','2026-06-06 14:20:47'),
	(84,'/','Ge4Hf7Ig0Jh3Ki6Lj9Mk2Nl5Om8Pn1Qo4Rp7Sq0G','https://www.google.com/','Canada','Chrome','tablet','2026-06-07 19:04:51','2026-06-07 19:04:51'),
	(85,'/blog','Ge4Hf7Ig0Jh3Ki6Lj9Mk2Nl5Om8Pn1Qo4Rp7Sq0G',NULL,'Canada','Chrome','tablet','2026-06-07 19:07:33','2026-06-07 19:07:33'),
	(86,'/','2xC5vB8nM1qW4eR7tY0uI3oP6aS9dF2gH5jK8lZ1',NULL,'France','Safari','desktop','2026-06-08 11:29:14','2026-06-08 11:29:14'),
	(87,'/login','2xC5vB8nM1qW4eR7tY0uI3oP6aS9dF2gH5jK8lZ1',NULL,'France','Safari','desktop','2026-06-08 11:31:02','2026-06-08 11:31:02'),
	(88,'/dashboard','2xC5vB8nM1qW4eR7tY0uI3oP6aS9dF2gH5jK8lZ1',NULL,'France','Safari','desktop','2026-06-08 11:32:26','2026-06-08 11:32:26'),
	(89,'/','Uv6Wx9Yz2Ab5Cd8Ef1Gh4Ij7Kl0Mn3Op6Qr9St2U','https://duckduckgo.com/','Netherlands','Firefox','desktop','2026-06-09 13:46:57','2026-06-09 13:46:57'),
	(90,'/pricing','Uv6Wx9Yz2Ab5Cd8Ef1Gh4Ij7Kl0Mn3Op6Qr9St2U',NULL,'Netherlands','Firefox','desktop','2026-06-09 13:50:23','2026-06-09 13:50:23'),
	(91,'/','0oI3uY6tR9eW2qA5zS8xD1cF4vG7bH0nJ3mK6lP9','https://www.google.com/','Saudi Arabia','Chrome','mobile','2026-06-10 08:05:44','2026-06-10 08:05:44'),
	(92,'/features','0oI3uY6tR9eW2qA5zS8xD1cF4vG7bH0nJ3mK6lP9',NULL,'Saudi Arabia','Chrome','mobile','2026-06-10 08:09:18','2026-06-10 08:09:18'),
	(93,'/contact','0oI3uY6tR9eW2qA5zS8xD1cF4vG7bH0nJ3mK6lP9',NULL,'Saudi Arabia','Chrome','mobile','2026-06-10 08:14:39','2026-06-10 08:14:39'),
	(94,'/','Df8Gh1Jk4Lz7Xc0Vb3Nm6Qw9Er2Ty5Ui8Op1As4D',NULL,'Japan','Safari','mobile','2026-06-11 21:17:05','2026-06-11 21:17:05'),
	(95,'/about','Df8Gh1Jk4Lz7Xc0Vb3Nm6Qw9Er2Ty5Ui8Op1As4D',NULL,'Japan','Safari','mobile','2026-06-11 21:19:48','2026-06-11 21:19:48'),
	(96,'/blog','3nM6qW9eR2tY5uI8oP1aS4dF7gH0jK3lZ6xC9vB2','https://www.linkedin.com/','Brazil','Chrome','desktop','2026-06-12 15:38:22','2026-06-12 15:38:22'),
	(97,'/blog/getting-started-with-laravel','3nM6qW9eR2tY5uI8oP1aS4dF7gH0jK3lZ6xC9vB2',NULL,'Brazil','Chrome','desktop','2026-06-12 15:42:56','2026-06-12 15:42:56'),
	(98,'/docs','3nM6qW9eR2tY5uI8oP1aS4dF7gH0jK3lZ6xC9vB2',NULL,'Brazil','Chrome','desktop','2026-06-12 15:48:11','2026-06-12 15:48:11'),
	(99,'/','Kl5Mn8Op1Qr4St7Uv0Wx3Yz6Ab9Cd2Ef5Gh8Ij1K','https://t.co/','Australia','Edge','desktop','2026-06-13 09:53:40','2026-06-13 09:53:40'),
	(100,'/pricing','Kl5Mn8Op1Qr4St7Uv0Wx3Yz6Ab9Cd2Ef5Gh8Ij1K',NULL,'Australia','Edge','desktop','2026-06-13 09:57:14','2026-06-13 09:57:14'),
	(101,'/','8hJ1kL4zX7cV0bN3mQ6wE9rT2yU5iO8pA1sD4fG7','https://www.google.com/','United Arab Emirates','Chrome','mobile','2026-06-15 07:26:33','2026-06-15 07:26:33'),
	(102,'/features','8hJ1kL4zX7cV0bN3mQ6wE9rT2yU5iO8pA1sD4fG7',NULL,'United Arab Emirates','Chrome','mobile','2026-06-15 07:29:07','2026-06-15 07:29:07'),
	(103,'/register','8hJ1kL4zX7cV0bN3mQ6wE9rT2yU5iO8pA1sD4fG7',NULL,'United Arab Emirates','Chrome','mobile','2026-06-15 07:35:52','2026-06-15 07:35:52'),
	(104,'/','Ws3Ed6Rf9Tg2Yh5Uj8Ik1Ol4Pz7Ax0Sc3Dv6Fb9W',NULL,'Germany','Opera','desktop','2026-06-16 12:41:19','2026-06-16 12:41:19'),
	(105,'/docs/installation','Ws3Ed6Rf9Tg2Yh5Uj8Ik1Ol4Pz7Ax0Sc3Dv6Fb9W',NULL,'Germany','Opera','desktop','2026-06-16 12:45:03','2026-06-16 12:45:03'),
	(106,'/','6aS9dF2gH5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5','https://www.bing.com/','United Kingdom','Edge','tablet','2026-06-17 17:12:48','2026-06-17 17:12:48'),
	(107,'/products/analytics','6aS9dF2gH5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5',NULL,'United Kingdom','Edge','tablet','2026-06-17 17:16:25','2026-06-17 17:16:25'),
	(108,'/pricing','6aS9dF2gH5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5',NULL,'United Kingdom','Edge','tablet','2026-06-17 17:21:09','2026-06-17 17:21:09'),
	(109,'/','Ny1Mx4Lw7Kv0Ju3It6Hs9Gr2Fq5Ep8Do1Cn4Bm7N','https://www.facebook.com/','Egypt','Chrome','mobile','2026-06-18 20:35:16','2026-06-18 20:35:16'),
	(110,'/blog/top-10-seo-tips','Ny1Mx4Lw7Kv0Ju3It6Hs9Gr2Fq5Ep8Do1Cn4Bm7N',NULL,'Egypt','Chrome','mobile','2026-06-18 20:39:44','2026-06-18 20:39:44'),
	(111,'/','4vB7nM0qW3eR6tY9uI2oP5aS8dF1gH4jK7lZ0xC3','https://www.google.com/','India','Chrome','mobile','2026-06-19 06:58:27','2026-06-19 06:58:27'),
	(112,'/docs','4vB7nM0qW3eR6tY9uI2oP5aS8dF1gH4jK7lZ0xC3',NULL,'India','Chrome','mobile','2026-06-19 07:02:51','2026-06-19 07:02:51'),
	(113,'/login','4vB7nM0qW3eR6tY9uI2oP5aS8dF1gH4jK7lZ0xC3',NULL,'India','Chrome','mobile','2026-06-19 07:08:36','2026-06-19 07:08:36'),
	(114,'/','Tg7Yh0Uj3Ik6Ol9Pz2Ax5Sc8Dv1Fb4Gn7Hm0Jk3T',NULL,'Canada','Safari','desktop','2026-06-20 10:24:59','2026-06-20 10:24:59'),
	(115,'/about','Tg7Yh0Uj3Ik6Ol9Pz2Ax5Sc8Dv1Fb4Gn7Hm0Jk3T',NULL,'Canada','Safari','desktop','2026-06-20 10:27:32','2026-06-20 10:27:32'),
	(116,'/','9zS2xD5cF8vG1bH4nJ7mK0lP3oI6uY9tR2eW5qA8','https://news.ycombinator.com/','United States','Firefox','desktop','2026-06-22 13:09:47','2026-06-22 13:09:47'),
	(117,'/features','9zS2xD5cF8vG1bH4nJ7mK0lP3oI6uY9tR2eW5qA8',NULL,'United States','Firefox','desktop','2026-06-22 13:12:21','2026-06-22 13:12:21'),
	(118,'/pricing','9zS2xD5cF8vG1bH4nJ7mK0lP3oI6uY9tR2eW5qA8',NULL,'United States','Firefox','desktop','2026-06-22 13:18:05','2026-06-22 13:18:05'),
	(119,'/','Vb2Nm5Qw8Er1Ty4Ui7Op0As3Df6Gh9Jk2Lz5Xc8V','https://www.google.com/','Saudi Arabia','Safari','tablet','2026-06-23 18:44:12','2026-06-23 18:44:12'),
	(120,'/contact','Vb2Nm5Qw8Er1Ty4Ui7Op0As3Df6Gh9Jk2Lz5Xc8V',NULL,'Saudi Arabia','Safari','tablet','2026-06-23 18:47:38','2026-06-23 18:47:38'),
	(121,'/blog','1cF4vG7bH0nJ3mK6lP9oI2uY5tR8eW1qA4zS7xD0','https://t.co/','France','Firefox','desktop','2026-06-24 11:35:56','2026-06-24 11:35:56'),
	(122,'/blog/getting-started-with-laravel','1cF4vG7bH0nJ3mK6lP9oI2uY5tR8eW1qA4zS7xD0',NULL,'France','Firefox','desktop','2026-06-24 11:40:29','2026-06-24 11:40:29'),
	(123,'/features','1cF4vG7bH0nJ3mK6lP9oI2uY5tR8eW1qA4zS7xD0',NULL,'France','Firefox','desktop','2026-06-24 11:46:14','2026-06-24 11:46:14'),
	(124,'/','Er6Ty9Ui2Op5As8Df1Gh4Jk7Lz0Xc3Vb6Nm9Qw2E',NULL,'Netherlands','Chrome','desktop','2026-06-25 09:21:43','2026-06-25 09:21:43'),
	(125,'/docs','Er6Ty9Ui2Op5As8Df1Gh4Jk7Lz0Xc3Vb6Nm9Qw2E',NULL,'Netherlands','Chrome','desktop','2026-06-25 09:25:17','2026-06-25 09:25:17'),
	(126,'/','5dF8gH1jK4lZ7xC0vB3nM6qW9eR2tY5uI8oP1aS4','https://www.linkedin.com/','Japan','Chrome','desktop','2026-06-26 14:52:30','2026-06-26 14:52:30'),
	(127,'/pricing','5dF8gH1jK4lZ7xC0vB3nM6qW9eR2tY5uI8oP1aS4',NULL,'Japan','Chrome','desktop','2026-06-26 14:56:08','2026-06-26 14:56:08'),
	(128,'/register','5dF8gH1jK4lZ7xC0vB3nM6qW9eR2tY5uI8oP1aS4',NULL,'Japan','Chrome','desktop','2026-06-26 15:01:44','2026-06-26 15:01:44'),
	(129,'/','Io4Pa7Sd0Fg3Hj6Kl9Zx2Cv5Bn8Mq1Wr4Ty7Ui0I','https://www.google.com/','Brazil','Samsung Internet','mobile','2026-06-27 16:18:55','2026-06-27 16:18:55'),
	(130,'/blog','Io4Pa7Sd0Fg3Hj6Kl9Zx2Cv5Bn8Mq1Wr4Ty7Ui0I',NULL,'Brazil','Samsung Internet','mobile','2026-06-27 16:22:31','2026-06-27 16:22:31'),
	(131,'/','2gH5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5aS8dF1','https://duckduckgo.com/','Australia','Firefox','mobile','2026-06-29 08:37:20','2026-06-29 08:37:20'),
	(132,'/features','2gH5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5aS8dF1',NULL,'Australia','Firefox','mobile','2026-06-29 08:40:04','2026-06-29 08:40:04'),
	(133,'/products/analytics','2gH5jK8lZ1xC4vB7nM0qW3eR6tY9uI2oP5aS8dF1',NULL,'Australia','Firefox','mobile','2026-06-29 08:45:39','2026-06-29 08:45:39'),
	(134,'/','Xc9Vb2Nm5Qw8Er1Ty4Ui7Op0As3Df6Gh9Jk2Lz5X','https://www.google.com/','United States','Chrome','desktop','2026-06-30 12:03:26','2026-06-30 12:03:26'),
	(135,'/pricing','Xc9Vb2Nm5Qw8Er1Ty4Ui7Op0As3Df6Gh9Jk2Lz5X',NULL,'United States','Chrome','desktop','2026-06-30 12:07:49','2026-06-30 12:07:49'),
	(136,'/dashboard','Xc9Vb2Nm5Qw8Er1Ty4Ui7Op0As3Df6Gh9Jk2Lz5X',NULL,'United States','Chrome','desktop','2026-06-30 12:14:02','2026-06-30 12:14:02');

/*!40000 ALTER TABLE `page_views` ENABLE KEYS */;
UNLOCK TABLES;



/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
