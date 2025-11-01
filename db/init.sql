-- Create table with specified columns
CREATE TABLE IF NOT EXISTS email_journal_db (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    total_score INTEGER,
    category VARCHAR(100),
    narrative_flow INTEGER,
    research_and_investigation INTEGER,
    verification_and_validation INTEGER,
    conclusion INTEGER,
    total_audio DECIMAL(10,2),
    speech_duration DECIMAL(10,2),
    speech_percentage DECIMAL(5,2),
    ai_comment TEXT,
    file_path VARCHAR(500),
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_name ON email_journal_db(name);
CREATE INDEX idx_category ON email_journal_db(category);
CREATE INDEX idx_date_created ON email_journal_db(date_created);
CREATE INDEX idx_total_score ON email_journal_db(total_score);