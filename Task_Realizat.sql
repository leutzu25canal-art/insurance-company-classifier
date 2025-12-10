USE insurance_classification;

DROP TABLE insurance_taxonomy;
CREATE TABLE companies 
( id INT AUTO_INCREMENT PRIMARY KEY,
  label TEXT 
  );
  
LOAD DATA LOCAL INFILE 'C:/Users/Leo/Desktop/da/company_list.csv'
INTO TABLE companies
LINES TERMINATED BY '\n'
(label);
  
CREATE TABLE insurance_taxonomy
( id INT AUTO_INCREMENT PRIMARY KEY,
  description TEXT,
  business_tags TEXT,
  sector VARCHAR(255),
  category VARCHAR(255),
  niche VARCHAR(255)
  );
  
LOAD DATA LOCAL INFILE 'C:/Users/Leo/Desktop/da/insurance_taxonomy.csv'
INTO TABLE insurance_taxonomy
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(description, business_tags, sector, category, niche);


USE insurance_classification;
SELECT * FROM companies;
SELECT * FROM insurance_taxonomy;


ALTER TABLE companies
ADD COLUMN insurance_label VARCHAR(255);
CREATE TABLE company_label_matches (
    company_label VARCHAR(255),
    matched_label VARCHAR(255)
);

SELECT c.label AS company, t.business_tags AS insurance_label
FROM companies c
JOIN insurance_taxonomy t
WHERE t.business_tags LIKE CONCAT('%', SUBSTRING_INDEX(c.label, ' ', 1), '%');








