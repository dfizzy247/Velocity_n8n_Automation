-- Velocity Content Studios - Database Schema
-- PostgreSQL 12+
-- Created: January 8, 2026

-- ============================================================================
-- CLIENTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS clients (
    id SERIAL PRIMARY KEY,
    client_name VARCHAR(255) NOT NULL,
    client_email VARCHAR(255) NOT NULL UNIQUE,
    company_name VARCHAR(255) NOT NULL,
    client_phone VARCHAR(50),
    service_type VARCHAR(100),
    contract_value DECIMAL(10, 2),
    status VARCHAR(50) DEFAULT 'active',
    report_frequency VARCHAR(20) DEFAULT 'monthly',
    platforms JSONB,
    communication_preferences JSONB,
    account_manager VARCHAR(255),
    hubspot_contact_id VARCHAR(100),
    hubspot_company_id VARCHAR(100),
    ga_view_id VARCHAR(100),
    last_feedback_score DECIMAL(3, 2),
    last_nps INTEGER,
    satisfaction_trend VARCHAR(20),
    last_feedback_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_clients_status ON clients(status);
CREATE INDEX idx_clients_email ON clients(client_email);
CREATE INDEX idx_clients_company ON clients(company_name);

-- ============================================================================
-- CLIENT ONBOARDING LOG
-- ============================================================================
CREATE TABLE IF NOT EXISTS client_onboarding_log (
    id SERIAL PRIMARY KEY,
    client_name VARCHAR(255) NOT NULL,
    client_email VARCHAR(255) NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    service_type VARCHAR(100),
    contract_value DECIMAL(10, 2),
    onboarding_date TIMESTAMP NOT NULL,
    crm_contact_id VARCHAR(100),
    crm_company_id VARCHAR(100),
    project_id VARCHAR(100),
    folder_id VARCHAR(255),
    status VARCHAR(50) DEFAULT 'completed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_onboarding_date ON client_onboarding_log(onboarding_date);
CREATE INDEX idx_onboarding_status ON client_onboarding_log(status);

-- ============================================================================
-- CONTENT BRIEFS
-- ============================================================================
CREATE TABLE IF NOT EXISTS content_briefs (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    content_type VARCHAR(100) NOT NULL,
    platform VARCHAR(100) NOT NULL,
    brief_url TEXT,
    task_id VARCHAR(100),
    assignee_id VARCHAR(100),
    due_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'assigned'
);

CREATE INDEX idx_briefs_status ON content_briefs(status);
CREATE INDEX idx_briefs_assignee ON content_briefs(assignee_id);
CREATE INDEX idx_briefs_due_date ON content_briefs(due_date);

-- ============================================================================
-- PUBLISHED CONTENT
-- ============================================================================
CREATE TABLE IF NOT EXISTS published_content (
    id SERIAL PRIMARY KEY,
    task_id VARCHAR(100),
    content_title VARCHAR(500) NOT NULL,
    platform VARCHAR(100) NOT NULL,
    published_url TEXT,
    publish_date TIMESTAMP NOT NULL,
    content_type VARCHAR(100),
    category VARCHAR(100),
    tags JSONB,
    word_count INTEGER,
    status VARCHAR(50) DEFAULT 'published',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_published_platform ON published_content(platform);
CREATE INDEX idx_published_date ON published_content(publish_date);
CREATE INDEX idx_published_status ON published_content(status);

-- ============================================================================
-- DAILY ANALYTICS
-- ============================================================================
CREATE TABLE IF NOT EXISTS daily_analytics (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    website_data JSONB,
    social_data JSONB,
    email_data JSONB,
    kpis JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(client_id, date)
);

CREATE INDEX idx_analytics_client ON daily_analytics(client_id);
CREATE INDEX idx_analytics_date ON daily_analytics(date);
CREATE INDEX idx_analytics_client_date ON daily_analytics(client_id, date);

-- ============================================================================
-- CLIENT REPORTS
-- ============================================================================
CREATE TABLE IF NOT EXISTS client_reports (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    report_type VARCHAR(50) NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    report_url TEXT,
    pdf_url TEXT,
    sent_at TIMESTAMP NOT NULL,
    metrics JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_reports_client ON client_reports(client_id);
CREATE INDEX idx_reports_period ON client_reports(period_start, period_end);
CREATE INDEX idx_reports_type ON client_reports(report_type);

-- ============================================================================
-- CLIENT COMMUNICATIONS
-- ============================================================================
CREATE TABLE IF NOT EXISTS client_communications (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    update_type VARCHAR(100) NOT NULL,
    subject VARCHAR(500),
    message TEXT,
    sent_at TIMESTAMP NOT NULL,
    priority VARCHAR(20) DEFAULT 'normal',
    channel VARCHAR(50) DEFAULT 'email',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_comms_client ON client_communications(client_id);
CREATE INDEX idx_comms_type ON client_communications(update_type);
CREATE INDEX idx_comms_sent ON client_communications(sent_at);

-- ============================================================================
-- FEEDBACK REQUESTS
-- ============================================================================
CREATE TABLE IF NOT EXISTS feedback_requests (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    survey_id VARCHAR(255) NOT NULL,
    survey_url TEXT,
    sent_at TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'sent',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_feedback_req_client ON feedback_requests(client_id);
CREATE INDEX idx_feedback_req_status ON feedback_requests(status);

-- ============================================================================
-- FEEDBACK RESPONSES
-- ============================================================================
CREATE TABLE IF NOT EXISTS feedback_responses (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    survey_id VARCHAR(255) NOT NULL,
    response_id VARCHAR(255) NOT NULL,
    content_quality INTEGER,
    communication INTEGER,
    meeting_expectations BOOLEAN,
    working_well TEXT,
    improvements TEXT,
    suggestions TEXT,
    nps INTEGER,
    nps_category VARCHAR(20),
    overall_score DECIMAL(3, 2),
    sentiment VARCHAR(20),
    submitted_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_feedback_resp_client ON feedback_responses(client_id);
CREATE INDEX idx_feedback_resp_sentiment ON feedback_responses(sentiment);
CREATE INDEX idx_feedback_resp_nps ON feedback_responses(nps_category);

-- ============================================================================
-- ASSET LIBRARY
-- ============================================================================
CREATE TABLE IF NOT EXISTS asset_library (
    id SERIAL PRIMARY KEY,
    file_id VARCHAR(255) NOT NULL UNIQUE,
    file_name VARCHAR(500) NOT NULL,
    client_name VARCHAR(255),
    category VARCHAR(100),
    subcategory VARCHAR(100),
    file_type VARCHAR(100),
    file_size BIGINT,
    file_url TEXT,
    thumbnail_url TEXT,
    tags JSONB,
    last_accessed TIMESTAMP,
    organized_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_assets_client ON asset_library(client_name);
CREATE INDEX idx_assets_category ON asset_library(category);
CREATE INDEX idx_assets_file_id ON asset_library(file_id);

-- ============================================================================
-- WORKFLOW EXECUTIONS
-- ============================================================================
CREATE TABLE IF NOT EXISTS workflow_executions (
    id SERIAL PRIMARY KEY,
    workflow_name VARCHAR(255) NOT NULL,
    execution_id VARCHAR(255),
    status VARCHAR(50) NOT NULL,
    execution_time INTEGER,
    error_message TEXT,
    input_data JSONB,
    output_data JSONB,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_exec_workflow ON workflow_executions(workflow_name);
CREATE INDEX idx_exec_status ON workflow_executions(status);
CREATE INDEX idx_exec_time ON workflow_executions(executed_at);

-- ============================================================================
-- WORKFLOW ERRORS
-- ============================================================================
CREATE TABLE IF NOT EXISTS workflow_errors (
    id SERIAL PRIMARY KEY,
    workflow_name VARCHAR(255) NOT NULL,
    error_message TEXT,
    error_stack TEXT,
    timestamp TIMESTAMP NOT NULL,
    context JSONB,
    resolved BOOLEAN DEFAULT FALSE,
    resolved_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_errors_workflow ON workflow_errors(workflow_name);
CREATE INDEX idx_errors_resolved ON workflow_errors(resolved);
CREATE INDEX idx_errors_timestamp ON workflow_errors(timestamp);

-- ============================================================================
-- SYSTEM HEALTH LOG
-- ============================================================================
CREATE TABLE IF NOT EXISTS system_health_log (
    id SERIAL PRIMARY KEY,
    overall_health VARCHAR(50) NOT NULL,
    alert_level VARCHAR(50),
    critical_count INTEGER DEFAULT 0,
    high_count INTEGER DEFAULT 0,
    medium_count INTEGER DEFAULT 0,
    warning_count INTEGER DEFAULT 0,
    total_issues INTEGER DEFAULT 0,
    issues_detail JSONB,
    db_size_gb DECIMAL(10, 2),
    db_connections INTEGER,
    checked_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_health_status ON system_health_log(overall_health);
CREATE INDEX idx_health_checked ON system_health_log(checked_at);

-- ============================================================================
-- SCHEDULED POSTS (for social media scheduling)
-- ============================================================================
CREATE TABLE IF NOT EXISTS scheduled_posts (
    id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    platform VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    media_urls JSONB,
    hashtags JSONB,
    publish_time TIMESTAMP NOT NULL,
    campaign_id VARCHAR(100),
    status VARCHAR(50) DEFAULT 'scheduled',
    published_at TIMESTAMP,
    published_url TEXT,
    retry_count INTEGER DEFAULT 0,
    last_error TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_scheduled_platform ON scheduled_posts(platform);
CREATE INDEX idx_scheduled_time ON scheduled_posts(publish_time);
CREATE INDEX idx_scheduled_status ON scheduled_posts(status);

-- ============================================================================
-- SOCIAL ANALYTICS (for tracking post performance)
-- ============================================================================
CREATE TABLE IF NOT EXISTS social_analytics (
    id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES scheduled_posts(id) ON DELETE CASCADE,
    platform VARCHAR(100) NOT NULL,
    published_url TEXT,
    publish_time TIMESTAMP NOT NULL,
    impressions INTEGER DEFAULT 0,
    reach INTEGER DEFAULT 0,
    engagement INTEGER DEFAULT 0,
    likes INTEGER DEFAULT 0,
    shares INTEGER DEFAULT 0,
    comments INTEGER DEFAULT 0,
    clicks INTEGER DEFAULT 0,
    client_id INTEGER REFERENCES clients(id) ON DELETE CASCADE,
    campaign_id VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_social_analytics_post ON social_analytics(post_id);
CREATE INDEX idx_social_analytics_platform ON social_analytics(platform);
CREATE INDEX idx_social_analytics_client ON social_analytics(client_id);

-- ============================================================================
-- TRIGGERS FOR UPDATED_AT
-- ============================================================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply trigger to clients table
CREATE TRIGGER update_clients_updated_at
    BEFORE UPDATE ON clients
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- SAMPLE DATA (Optional - for testing)
-- ============================================================================

-- Insert sample client
INSERT INTO clients (
    client_name, 
    client_email, 
    company_name, 
    service_type, 
    contract_value, 
    status, 
    report_frequency,
    platforms
) VALUES (
    'John Doe',
    'john@example.com',
    'Example Corp',
    'Content Marketing',
    5000.00,
    'active',
    'monthly',
    '["WordPress", "LinkedIn", "Facebook"]'::jsonb
) ON CONFLICT (client_email) DO NOTHING;

-- ============================================================================
-- VIEWS (Optional - for easier querying)
-- ============================================================================

-- View for client performance summary
CREATE OR REPLACE VIEW client_performance_summary AS
SELECT 
    c.id,
    c.company_name,
    c.client_name,
    c.status,
    COUNT(DISTINCT pc.id) as total_content_published,
    COUNT(DISTINCT cb.id) as total_briefs_created,
    AVG(fr.overall_score) as avg_satisfaction_score,
    MAX(da.date) as last_analytics_date
FROM clients c
LEFT JOIN published_content pc ON pc.task_id IN (
    SELECT task_id FROM content_briefs WHERE assignee_id = c.id::text
)
LEFT JOIN content_briefs cb ON cb.assignee_id = c.id::text
LEFT JOIN feedback_responses fr ON fr.client_id = c.id
LEFT JOIN daily_analytics da ON da.client_id = c.id
GROUP BY c.id, c.company_name, c.client_name, c.status;

-- View for workflow health summary
CREATE OR REPLACE VIEW workflow_health_summary AS
SELECT 
    workflow_name,
    COUNT(*) as total_executions,
    SUM(CASE WHEN status = 'success' THEN 1 ELSE 0 END) as successful_executions,
    SUM(CASE WHEN status = 'error' THEN 1 ELSE 0 END) as failed_executions,
    ROUND(AVG(execution_time), 2) as avg_execution_time_ms,
    MAX(executed_at) as last_execution
FROM workflow_executions
WHERE executed_at > CURRENT_TIMESTAMP - INTERVAL '7 days'
GROUP BY workflow_name
ORDER BY failed_executions DESC;

-- ============================================================================
-- GRANTS (Adjust based on your user setup)
-- ============================================================================

-- Grant permissions to n8n user
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO n8n;
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO n8n;

-- ============================================================================
-- MAINTENANCE QUERIES
-- ============================================================================

-- Clean up old workflow executions (older than 90 days)
-- DELETE FROM workflow_executions WHERE executed_at < CURRENT_TIMESTAMP - INTERVAL '90 days';

-- Clean up old health logs (older than 30 days)
-- DELETE FROM system_health_log WHERE checked_at < CURRENT_TIMESTAMP - INTERVAL '30 days';

-- Vacuum and analyze for performance
-- VACUUM ANALYZE;

-- ============================================================================
-- END OF SCHEMA
-- ============================================================================
