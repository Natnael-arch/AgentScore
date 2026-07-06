-- Migration to add passport_id column to track the unique Kite Passport ID
ALTER TABLE agents ADD COLUMN passport_id VARCHAR(255);
