-- =====================================
-- FESTIVE CAMPAIGN ANALYSIS PROJECT
-- USING SQL ONLY
-- =====================================

-- Drop table if exists (avoid duplicate data)
DROP TABLE IF EXISTS festive_campaigns;

-- Create table
CREATE TABLE festive_campaigns (
    campaign_name TEXT,
    platform TEXT,
    ad_spend INTEGER,
    sales INTEGER,
    customers INTEGER
);

-- Insert campaign data
INSERT INTO festive_campaigns VALUES
('Diwali', 'Instagram', 50000, 200000, 320),
('Diwali', 'Facebook', 40000, 180000, 290),
('Christmas', 'Instagram', 45000, 210000, 340),
('Christmas', 'Google', 60000, 260000, 380),
('NewYear', 'Facebook', 30000, 150000, 220),
('NewYear', 'Google', 35000, 170000, 260);

-- View all records
SELECT * FROM festive_campaigns;

-- Total sales per campaign
SELECT
    campaign_name,
    SUM(sales) AS total_sales
FROM festive_campaigns
GROUP BY campaign_name;

-- Total ad spend per campaign
SELECT
    campaign_name,
    SUM(ad_spend) AS total_ad_spend
FROM festive_campaigns
GROUP BY campaign_name;

-- ROI calculation
SELECT
    campaign_name,
    platform,
    ROUND((sales - ad_spend) * 100.0 / ad_spend, 2) AS ROI_percentage
FROM festive_campaigns;

-- Average customers per campaign
SELECT
    campaign_name,
    ROUND(AVG(customers), 0) AS avg_customers
FROM festive_campaigns
GROUP BY campaign_name;

-- Best performing campaign (by sales)
SELECT
    campaign_name,
    SUM(sales) AS total_sales
FROM festive_campaigns
GROUP BY campaign_name
ORDER BY total_sales DESC
LIMIT 1;

-- Best platform by ROI
SELECT
    platform,
    ROUND(AVG((sales - ad_spend) * 100.0 / ad_spend), 2) AS avg_roi
FROM festive_campaigns
GROUP BY platform
ORDER BY avg_roi DESC;
