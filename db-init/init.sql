DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL,
    description VARCHAR(255) NOT NULL,
    image VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL
);

INSERT INTO products (name, price, description, image, category) VALUES
('Embroidered Festive Dupatta', 1599, 'Soft embroidered dupatta with rich borders for graceful festive styling.', 'images/dupatta.jpeg', 'Festive Wear'),
('Pearl Drop Statement Earrings', 1299, 'Elegant statement earrings with a delicate festive sparkle.', 'images/earrings.jpeg', 'Jewellery'),
('Shimmer Jutti Flats', 1499, 'Classic embellished juttis designed for comfort and celebration looks.', 'images/jutti.jpeg', 'Footwear'),
('Printed Pastel Kurti', 2199, 'A soft pastel kurti with delicate motifs for elevated everyday desi wear.', 'images/kurti.jpeg', 'Fashion'),
('Floral Maang Tikka', 999, 'A graceful maang tikka with floral detailing for festive elegance.', 'images/maangtikka.jpeg', 'Jewellery'),
('Embroidered Potli Bag', 1899, 'A handcrafted pastel potli bag with floral embroidery and pearl handle.', 'images/potli.jpeg', 'Accessories');