-- Query to clean and normalize the fact_engagement table
SELECT 
    EngagementID,                         -- Unique engagement record
    ContentID,                            -- Content identifier
    CampaignID,                           -- Campaign identifier
    ProductID,                            -- Product identifier

    -- Fix typo "Socialmedia", then make content type consistent (UPPER)
    UPPER(REPLACE(ContentType, 'Socialmedia', 'Social Media')) AS ContentType,

    Views,                                -- Already a separate column
    Clicks,                               -- Already a separate column
    Likes,                                -- Number of likes

    -- Convert EngagementDate to date and format as dd.MM.yyyy (returns text)
    FORMAT(CAST(EngagementDate AS DATE), 'dd.MM.yyyy') AS EngagementDate

FROM 
    fact_engagement
WHERE 
    UPPER(ContentType) <> 'NEWSLETTER';   -- Exclude newsletters (case-insensitive)
