create database amazon_project_db;
use amazon_project_db;
show tables;
select*from updated_amazon_prime_users;

-- 1 Count the Total Number of Users
-- This query helps determine how many users are present in the system.

-- SQL Query:
SELECT COUNT(*) AS Total_Users
FROM updated_amazon_prime_users;


-- Objective 1: Understand the most used devices by users

-- Knowing what devices users primarily use can help 
-- Amazon optimize their website or app to enhance the user experience.

SELECT `Devices Used`, COUNT(*) AS `Number of Users`
FROM `updated_amazon_prime_users`
GROUP BY `Devices Used`
ORDER BY `Number of Users` DESC;


-- Business Logic:
-- Insight: This query will give Amazon insights into the types of devices 
-- users are accessing the platform on. If most users are on mobile, it might 
-- prioritize mobile app improvements or advertisements.






-- Objective 2: Analyze payment behavior

-- This will analyze which subscription plans tend to have more renewals, and what kind of payment behavior (e.g., monthly or yearly) is more popular.
SELECT `Subscription Plan`, `Renewal Status`, COUNT(*) AS `Number of Renewals`
FROM `updated_amazon_prime_users`
GROUP BY `Subscription Plan`, `Renewal Status`
ORDER BY `Number of Renewals` DESC;
-- Business Logic:
-- Insight: By analyzing renewals, Amazon can see which 
-- subscription plans have a higher renewal rate and adjust pricing or
-- marketing efforts accordingly to retain more users.







-- Objective 3: Analyze customer support interactions and satisfaction

-- By looking at Feedback/Ratings and Customer Support Interactions, Amazon can gauge how customer support is affecting user satisfaction.
SELECT `User ID`, `Feedback/Ratings`, 
COUNT(`Customer Support Interactions`) AS `Support Interactions`
FROM `updated_amazon_prime_users`
WHERE `Feedback/Ratings` < 3
GROUP BY `User ID`, `Feedback/Ratings`;

-- Business Logic:
-- Insight: This analysis highlights users who have given low 
-- ratings and frequently interacted with customer support.
--  Amazon could identify patterns in the support experience and find ways to improve it.


-- Objective 4: Find users with the highest purchase frequency
-- Identifying users who make the most purchases could lead to targeted marketing efforts to increase revenue from top customers.

-- SQL Query:
SELECT `User ID`, COUNT(`Purchase History`) AS `Total Purchases`
FROM `updated_amazon_prime_users`
GROUP BY `User ID`
ORDER BY `Total Purchases` DESC
LIMIT 10;
-- Business Logic:
-- Insight: The top 10 users who make the most purchases could be prime targets for loyalty programs, promotions, or exclusive offers.




-- Objective 5: Determine the average user lifetime
-- By calculating the average time between the Membership Start Date and Membership End Date, Amazon can estimate how long users generally stay subscribed.
SELECT AVG(DATEDIFF(`Membership End Date`, `Membership Start Date`)) AS `Average Lifetime (Days)`
FROM `updated_amazon_prime_users`
WHERE `Membership End Date` IS NOT NULL;
-- Business Logic:
-- Insight: The result will show the average lifetime of users, helping Amazon plan retention strategies or develop features to prolong user subscriptions.

desc updated_amazon_prime_users;

-- Objective 6 : Identify users who are at risk of canceling 
-- their subscription

-- Users who have infrequent usage or poor engagement 
-- metrics may be more likely to churn. 
-- This can help Amazon reach out to them with special offers.
SELECT `User ID`, `Username`, `Usage Frequency`, `Engagement Metrics`
FROM `updated_amazon_prime_users`
WHERE `Usage Frequency` < 2 AND `Engagement Metrics` < 3;

-- Business Logic:
-- Insight: Users with low usage and engagement may 
-- be at risk of canceling their subscription. 
-- Amazon could target these users with personalized emails
--  or offers to increase engagement.



-- Example: Project - User Engagement and Retention Analysis
-- Objective 7: Find the most popular subscription plan
-- This analysis will help Amazon identify which subscription
--  plan is most commonly chosen by users.



SELECT `Subscription Plan`, COUNT(*) AS `Number of Users`
FROM `updated_amazon_prime_users`
GROUP BY `Subscription Plan`
ORDER BY `Number of Users` DESC;




-- Business Logic:
-- Insight: The result will show the most popular subscription plan, which can help Amazon improve their offerings or tailor marketing strategies towards the most popular plans.


-- Example 8: Identify users who have never made a purchase
-- This query can help Amazon identify users who have signed up but have not made any purchases. These users may need special offers or incentives to engage more with the platform.

SELECT `User ID`, `Username`
FROM `updated_amazon_prime_users`
WHERE `Purchase History` IS NULL OR `Purchase History` = '';
-- Business Logic:
-- Insight: This helps Amazon identify inactive users who have not made any purchases. They could be targeted with introductory offers or personalized recommendations to encourage their first purchase.



-- Example 9: Find the most common feedback ratings
-- This query helps Amazon analyze the distribution of 
-- user feedback to identify common ratings (positive or negative). 
-- This can help the company understand user satisfaction levels.



SELECT `Feedback/Ratings`, COUNT(*) AS `Number of Users`
FROM `updated_amazon_prime_users`
GROUP BY `Feedback/Ratings`
ORDER BY `Number of Users` DESC;


-- Business Logic:
-- Insight: By analyzing feedback ratings, Amazon can assess overall customer satisfaction. If most feedback is negative, they can focus on improving the user experience or addressing common complaints.



-- Example 10 : Find users with expired memberships
-- This query helps Amazon identify users whose
-- membership has ended but they have not renewed it yet. 
-- This can help target these users with renewal reminders or special offers.

-- SQL Query:
SELECT `User ID`, `Username`, `Membership End Date`
FROM `updated_amazon_prime_users`
WHERE `Renewal Status` != 'Renewed';
-- Business Logic:
-- Insight: Users whose memberships have expired and 
-- who have not renewed can be targeted with re-engagement 
-- offers or incentives to renew their subscriptions.



-- Example 9: Analyze feedback patterns based on location
-- This analysis shows if there are any location-based 
-- patterns in user feedback, which can help Amazon 
-- improve region-specific services or resolve localized issues.


-- SQL Query:
SELECT `Location`, `Feedback/Ratings`, COUNT(*) AS `Number of Users`
FROM `updated_amazon_prime_users`
GROUP BY `Location`, `Feedback/Ratings`
ORDER BY `Number of Users` DESC;
-- Business Logic:
-- Insight: Regional differences in feedback can point 
-- to localized service issues or satisfaction levels. 
-- Amazon could use this data to launch targeted improvements 
-- or marketing campaigns in specific regions.



