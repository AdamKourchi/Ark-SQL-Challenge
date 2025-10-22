--Insert authors
INSERT INTO
    authors (name, country)
VALUES
    ('J.K. Rowling', 'UK'),
    ('George R.R. Martin', 'USA'),
    ('Haruki Murakami', 'Japan');

--Insert books
INSERT INTO
    books (title, published_year, author_id)
VALUES
    (
        'Harry Potter and the Philosopher''s Stone',
        1997,
        1
    ),
    ('A Game of Thrones', 1996, 2),
    ('Kafka on the Shore', 2002, 3),
    ('Norwegian Wood', 1987, 3);

--Show all authors
SELECT
    *
FROM
    authors;

--Show all books
SELECT
    *
FROM
    books;

--Show only titles of books published after 1990
SELECT
    title
FROM
    books
WHERE
    published_year > 1990;

--Show all books written by "Haruki Murakami"
SELECT
    *
FROM
    books
    JOIN authors ON books.author_id = authors.author_id
WHERE
    authors.name = 'Haruki Murakami';

--Change "Norwegian Wood"’s published year to 1989
UPDATE books
SET
    published_year = 1989
WHERE
    title = 'Norwegian Wood';

--Update J.K. Rowling’s country to "United Kingdom"
UPDATE authors
SET
    country = 'United Kingdom'
WHERE
    name = 'J.K. Rowling';

--Delete "Kafka on the Shore"
DELETE FROM books
WHERE
    title = 'Kafka on the Shore';

--Delete George R.R. Martin’s books 
DELETE FROM books
WHERE
    author_id = (
        SELECT
            author_id
        FROM
            authors
        WHERE
            name = 'George R.R. Martin'
    );

--Delete George R.R. Martin from authors
DELETE FROM authors
WHERE
    name = 'George R.R. Martin';