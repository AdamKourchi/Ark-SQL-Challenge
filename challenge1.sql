CREATE DATABASE bookstore;

USE bookstore;

CREATE TABLE
    authors (
        author_id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(100) NOT NULL,
        country VARCHAR(50)
    );

CREATE TABLE
    books (
        book_id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(150) NOT NULL,
        published_year INT,
        author_id INT,
        FOREIGN KEY (author_id) REFERENCES authors (author_id)
    );

DROP TABLE books;

CREATE TABLE
    books (
        book_id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(150) NOT NULL,
        published_year INT,
        author_id INT,
        FOREIGN KEY (author_id) REFERENCES authors (author_id)
    );

DROP DATABASE bookstore;

CREATE DATABASE bookstore;

USE bookstore;

CREATE TABLE
    authors (
        author_id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(100) NOT NULL,
        country VARCHAR(50)
    );

CREATE TABLE
    books (
        book_id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(150) NOT NULL,
        published_year INT,
        author_id INT,
        FOREIGN KEY (author_id) REFERENCES authors (author_id)
    );