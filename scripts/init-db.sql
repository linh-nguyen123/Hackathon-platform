-- Bootstrap database cho HackMate (khớp .env: DB_DATABASE/DB_USERNAME/DB_PASSWORD)
CREATE DATABASE IF NOT EXISTS hackmate
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'hackmate'@'localhost' IDENTIFIED BY 'hackmate123';
CREATE USER IF NOT EXISTS 'hackmate'@'127.0.0.1' IDENTIFIED BY 'hackmate123';

GRANT ALL PRIVILEGES ON hackmate.* TO 'hackmate'@'localhost';
GRANT ALL PRIVILEGES ON hackmate.* TO 'hackmate'@'127.0.0.1';

FLUSH PRIVILEGES;
