--      Join Authors and Books
-- Display each book’s title along with its author’s name and country.
SELECT
    books.title,
    authors.name,
    authors.country
FROM
    books
    JOIN authors ON books.author_id = authors.author_id;

--     Count Books per Author
-- Show how many books each author has written.
SELECT
    authors.name,
    COUNT(books.title)
FROM
    authors
    JOIN books ON authors.author_id = books.author_id
GROUP BY
    authors.name;

--     Find Authors with Multiple Books
-- Display only authors who have written more than 1 book.
SELECT
    authors.name,
    COUNT(books.title)
FROM
    authors
    JOIN books ON authors.author_id = books.author_id
GROUP BY
    authors.name
HAVING
    COUNT(books.title) > 1;

--     Find the Oldest Book
-- Display the title and year of the oldest published book.
SELECT
    books.title,
    books.published_year
FROM
    books
WHERE
    books.published_year = (
        SELECT
            MIN(books.published_year)
        FROM
            books
    );

--     Average Publication Year
-- Calculate the average publication year of all books.

SELECT
    AVG(books.published_year)
FROM
    books;

--     Group by Country
-- Show how many authors there are per country.

SELECT
    authors.country,
    COUNT(authors.name) AS "Number of Authors"
FROM
    authors
GROUP BY
    authors.country;