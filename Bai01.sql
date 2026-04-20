-- Bài 01
CREATE DATABASE `BAI01`;
USE `BAI01`;

-- Thêm dữ liệu để test
CREATE TABLE `Restaurants`(
	`Restaurant_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Restaurant_Name` VARCHAR(150) NOT NULL,
    `Address` VARCHAR(100) NOT NULL,
    `Rating` DECIMAL(2, 1) 
);

INSERT INTO `Restaurants` (`Restaurant_Name`, `Address`, `Rating`)
VALUES
	('Khách sạn 01', 'Quận 1', 4.5),
    ('Khách sạn 02', 'Quận 3', 3.4),
    ('Khách sạn 03', 'Quận 1', 3.5),
    ('Khách sạn 04', 'Quận 3', 2.0),
    ('Khách sạn 01', 'Quận 1', 2.6);
    
    -
-- TEST
SELECT `Restaurant_Name`, `Address`, `Rating`
FROM `Restaurants`
-- WHERE (`Address` = 'Quận 1' OR `Address` = 'Quận 3') AND `Rating` > 4.0;
-- Hoặc 
WHERE `Address` IN ('Quận 1', 'Quận 3') AND `Rating` > 4.0;
--  Lý do: Phần logic
-- Vì Hệ thống khoogn phân biệt được đâu là phần phải thực hiện trước nên chỉ thực hiện logic từ trái
-- sang phải là : (DKIEN 01 OR DKIEN 02 (DKIEN 03 AND DKIEN 04))

-- Cách giải quyết Đặt dấu ngoặc để biết khi cái nào thực hiện trước HOẶC có thể dùng IN để có thể check cả hai cho dễ 
    