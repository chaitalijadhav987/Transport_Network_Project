
CREATE TABLE admin (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(200),
  password VARCHAR(255)
);


CREATE TABLE driver (
  driver_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  phone VARCHAR(15) NOT NULL UNIQUE,
  City VARCHAR(200),
  status VARCHAR(20) DEFAULT 'Enabled'
);

CREATE TABLE registercustomer (
  Customer_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  Customer_name VARCHAR(200) NOT NULL,
  Customer_email VARCHAR(200) NOT NULL UNIQUE,
  Customer_password VARCHAR(200) NOT NULL UNIQUE,
  Customer_phone VARCHAR(200) NOT NULL UNIQUE,
  status VARCHAR(20) DEFAULT 'Enabled'
);

CREATE TABLE vehicle (
  vehicle_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  driver_id INT,
  vehicle_name VARCHAR(100),
  vehicle_number VARCHAR(50),
  capacity_kg INT,
  rate_per_km DOUBLE,
  availability VARCHAR(20),
  FOREIGN KEY (driver_id) REFERENCES driver(driver_id)
);

CREATE TABLE booking (
  booking_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  Customer_id INT,
  vehicle_id INT,
  goods_type VARCHAR(100),
  weight DOUBLE,
  distance DOUBLE,
  total_amount DOUBLE,
  status VARCHAR(30),
  pickup_location TEXT,
  destination TEXT,
  booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  delivered_date TIMESTAMP NULL,
  FOREIGN KEY (Customer_id) REFERENCES registercustomer(Customer_id),
  FOREIGN KEY (vehicle_id) REFERENCES vehicle(vehicle_id)
);


INSERT INTO admin VALUES
(1, 'goodstransportnetwork@gmail.com', 'gtn7706@');