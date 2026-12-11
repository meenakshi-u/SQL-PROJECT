CREATE TABLE Posts (post_id INT PRIMARY KEY,
post_content VARCHAR(500),
post_date TIMESTAMP)

INSERT INTO Posts (post_id, post_content, post_date)
VALUES(1, 'Lorem ipsum dolor sit amet', '2023-08-25 10:00:00'),
(2, 'Exploring the beauty of nature', '2023-08-26 15:30:00'),
(3, 'Unveiling the latest tech trends', '2023-08-27 12:00:00'),
(4, 'Journey into the world of literature', '2023-08-28 09:45:00'),
(5, 'Capturing the essence of city life', '2023-08-29 16:20:00')

SELECT * FROM public.posts

--USERREACTIONS
CREATE TABLE UserReactions (reaction_id INT PRIMARY KEY,
user_id INT,
post_id INT REFERENCES Posts(post_id),
reaction_type VARCHAR(20),
reaction_date TIMESTAMP)

INSERT INTO UserReactions(reaction_id, user_id, post_id, reaction_type, reaction_date)
VALUES(1, 101, 1, 'like', '2023-08-25 10:15:00'),
(2, 102, 1, 'comment', '2023-08-25 11:30:00'),
(3, 103, 1, 'share', '2023-08-26 12:45:00'),
(4, 101, 2, 'like', '2023-08-26 15:45:00'),
(5, 102, 2, 'comment', '2023-08-27 09:20:00'),
(6, 104, 2, 'like', '2023-08-27 10:00:00'),
(7, 105, 3, 'comment', '2023-08-27 14:30:00'),
(8, 101, 3, 'like', '2023-08-28 08:15:00'),
(9, 103, 4, 'like', '2023-08-28 10:30:00'),
(10, 105, 4, 'share', '2023-08-29 11:15:00'),
(11, 104, 5, 'like', '2023-08-29 16:30:00'),
(12, 101, 5, 'comment', '2023-08-30 09:45:00')

SELECT * FROM public.userreactions


--Retrieve the comprehensive count of likes, comments, and shares garnered by a specific post identified by its unique post ID

SELECT p.post_id,p.post_content,COUNT(*) FILTER (WHERE ur.reaction_type = 'like') AS num_likes,COUNT(*) FILTER (WHERE ur.reaction_type = 'comment') AS num_comments,
COUNT(*) FILTER (WHERE ur.reaction_type = 'share') AS num_shares
FROM Posts p
LEFT JOIN UserReactions ur
ON p.post_id = ur.post_id
WHERE p.post_id = 2
GROUP BY p.post_id, p.post_content


SELECT p.post_id,p.post_content,COUNT(*) FILTER (WHERE ur.reaction_type = 'like') AS num_likes,COUNT(*) FILTER (WHERE ur.reaction_type = 'comment') AS num_comments,COUNT(*) FILTER (WHERE ur.reaction_type = 'share') AS num_shares
FROM Posts p
LEFT JOIN UserReactions ur
ON p.post_id = ur.post_id
WHERE p.post_id = 2
GROUP BY p.post_id, p.post_content

--Calculate the mean number of reactions, encompassing likes, comments, and shares per distinct user within a designated

SELECT reaction_date::DATE AS reaction_day, COUNT(DISTINCT user_id) AS distinct_users,
COUNT(*) AS total_reactions,ROUND(COUNT(*)::NUMERIC / COUNT(DISTINCT user_id),4) 
AS avg_reactions_per_user
FROM UserReactions
GROUP BY reaction_date::DATE
ORDER BY reaction_day 

--Identify the three most engaging posts, measured by the aggregate sum of reactions, within the preceding week
SELECT p.post_id,p.post_content,COUNT(ur.reaction_id) AS total_reactions
FROM Posts p
JOIN UserReactions ur
ON p.post_id = ur.post_id
WHERE ur.reaction_date >= DATE '2023-08-23'
AND ur.reaction_date < DATE '2023-08-31'
GROUP BY p.post_id, p.post_content
ORDER BY total_reactions DESC, p.post_id ASC
LIMIT 3


