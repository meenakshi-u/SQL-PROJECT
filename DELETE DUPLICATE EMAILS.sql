CREATE TABLE Emails ( id INT PRIMARY KEY,
NAME VARCHAR(300),
email VARCHAR(450),
phone VARCHAR(100) ) 

INSERT INTO Emails (id, NAME, email, phone)
VALUES (1, 'Rahul', 'rahul@example.com', '9839473902'),
(2, 'Rohit', 'rohit@example.com', '9883782971'),
(3, 'Suresh', 'rahul@example.com', '7654321098'),
(4, 'Manish', 'manish@example.com', '8927394619'),
(5, 'Amit', 'amit@example.com', '9399303840'),
(6, 'Rahul', 'rahul@example.com', '9737466147')

SELECT * FROM public.emails

--DUPLICATE
SELECT email,count( * ) AS DUPLICATE_COUNT
FROM public.emails
GROUP BY email
HAVING count( * ) > 1

--DELETE DUPLICATE
DELETE FROM public.emails
WHERE id IN (SELECT id
FROM (SELECT id,ROW_NUMBER() OVER(PARTITION BY email ORDER BY id) AS rn
FROM public.emails) AS duplicate_records
WHERE rn > 1)

SELECT * FROM public.emails
