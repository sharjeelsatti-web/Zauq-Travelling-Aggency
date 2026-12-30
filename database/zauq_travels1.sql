CREATE DATABASE IF NOT EXISTS zauq_travels_new
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE zauq_travels_new;

CREATE TABLE IF NOT EXISTS admins (
  admin_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(60) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS packages (
  package_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(120) NOT NULL,
  destination VARCHAR(120) NOT NULL,
  description TEXT NOT NULL,
  duration VARCHAR(50) NOT NULL,
  price DECIMAL(12,2) NOT NULL,
  image_url VARCHAR(500) NOT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL,
  phone VARCHAR(30) NOT NULL,
  package_id INT NOT NULL,
  travel_date DATE NOT NULL,
  persons TINYINT UNSIGNED NOT NULL,
  notes TEXT NULL,
  status ENUM('New','Contacted','Confirmed','Cancelled') NOT NULL DEFAULT 'New',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_booking_package FOREIGN KEY (package_id) REFERENCES packages(package_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS messages (
  message_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL,
  subject VARCHAR(180) NOT NULL,
  message TEXT NOT NULL,
  status ENUM('New','Read','Replied') NOT NULL DEFAULT 'New',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO packages (title,destination,description,duration,price,image_url) VALUES
('Skardu Explorer','Skardu','Discover Shangrila Lake, mighty mountains and the calm beauty of Skardu.','5 Days / 4 Nights',38500,'https://images.unsplash.com/photo-1595815771614-ade9d3f3b4f4?auto=format&fit=crop&w=1200&q=85'),
('Hunza Heritage Escape','Hunza Valley','Explore Karimabad, Altit Fort, Attabad Lake and panoramic mountain views.','4 Days / 3 Nights',29500,'https://images.unsplash.com/photo-1566837497312-7be4a3b9c6b5?auto=format&fit=crop&w=1200&q=85'),
('Naltar Lakes Adventure','Naltar Valley','A scenic escape to alpine lakes, pine forests and colourful landscapes.','3 Days / 2 Nights',22500,'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=85'),
('Neelum Valley Retreat','Neelum Valley','Enjoy riverside views, green valleys and peaceful mountain villages.','4 Days / 3 Nights',26000,'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=1200&q=85'),
('Swat Nature Tour','Swat Valley','Experience Malam Jabba, rivers, forests and the culture of Swat.','3 Days / 2 Nights',19500,'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1200&q=85'),
('Kaghan & Saif-ul-Malook','Kaghan Valley','Visit the famous lake and enjoy the alpine scenery of Kaghan.','3 Days / 2 Nights',21500,'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1200&q=85'),
('Kumrat Forest Journey','Kumrat Valley','Walk through cedar forests and enjoy riverside mountain scenery.','4 Days / 3 Nights',27500,'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=1200&q=85'),
('Murree Weekend','Murree','A relaxed hill-station break with scenic viewpoints and local markets.','2 Days / 1 Night',12500,'https://images.unsplash.com/photo-1511497584788-876760111969?auto=format&fit=crop&w=1200&q=85')
ON DUPLICATE KEY UPDATE description=VALUES(description),duration=VALUES(duration),price=VALUES(price),image_url=VALUES(image_url);
