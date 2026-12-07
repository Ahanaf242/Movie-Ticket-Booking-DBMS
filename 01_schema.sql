CREATE DATABASE movie_ticket_lab;
USE movie_ticket_lab;

CREATE TABLE movie (
    movie_id INT PRIMARY KEY,
    title VARCHAR(80) NOT NULL,
    genre VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(60) NOT NULL,
    email VARCHAR(90) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE screening (
    show_id INT PRIMARY KEY,
    movie_id INT NOT NULL,
    starts_at DATETIME NOT NULL UNIQUE,
    price DECIMAL(7,2) NOT NULL CHECK (price > 0),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
) ENGINE=InnoDB;

CREATE TABLE ticket (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    show_id INT NOT NULL,
    customer_id INT NOT NULL,
    seat_no INT NOT NULL CHECK (seat_no BETWEEN 1 AND 10),
    booked_at DATETIME NOT NULL,
    UNIQUE (show_id, seat_no),
    FOREIGN KEY (show_id) REFERENCES screening(show_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
) ENGINE=InnoDB;
