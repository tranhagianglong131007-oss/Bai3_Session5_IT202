CREATE DATABASE bai_3;
USE bai_3;


/*
     kiểm tra trạng status nếu là available thì tiếp tục kiểm tra trust_score và phải lớn hơn 80 
    sau đểu nếu mà thỏa mãn điều kiện sẽ đi sắp xếp quãng đường là ngắn nhất và điểm số cao nhất nếu 2 quãng đường bằng nhau 
*/
CREATE TABLE Drivers (
	drive_id INT PRIMARY KEY AUTO_INCREMENT ,
    drive_name VARCHAR(100) NOT NULL,
	status ENUM('AVAILABLE', 'BUSY', 'BLOCKED') NOT NULL,
    trust_score INT CHECK (trust_score 	BETWEEN 0 AND 100),
	distance_km DECIMAL(5,2) CHECK (distance_km >= 0)
);

INSERT INTO Drivers (drive_name, status, trust_score, distance_km) VALUES
('Nguyễn Văn A', 'AVAILABLE', 90, 1.2),
('Trần Văn B', 'AVAILABLE', 85, 2.0),
('Lê Văn C', 'AVAILABLE', 95, 1.2),   -- cùng khoảng cách với A nhưng điểm cao hơn
('Phạm Văn D', 'BUSY', 88, 0.8),      -- bị loại do không AVAILABLE
('Hoàng Văn E', 'BLOCKED', 92, 1.5);  -- bị loại do bị khóa

SELECT *
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY distance_km ASC,
         trust_score DESC;