-- Sample data for InfluenceHub database
-- Run this after creating the schema

-- Insert sample admin user
INSERT INTO users (id, email, password_hash, name, role, is_email_verified) VALUES
('550e8400-e29b-41d4-a716-446655440000', 'admin@influencehub.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'Admin User', 'admin', TRUE);

-- Insert sample brand users
INSERT INTO users (id, email, password_hash, name, role, is_email_verified) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'contact@techcorp.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'John Smith', 'brand', TRUE),
('550e8400-e29b-41d4-a716-446655440002', 'marketing@fashionhouse.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'Sarah Johnson', 'brand', TRUE),
('550e8400-e29b-41d4-a716-446655440003', 'campaigns@foodbrand.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'Mike Wilson', 'brand', TRUE);

-- Insert sample influencer users
INSERT INTO users (id, email, password_hash, name, role, is_email_verified) VALUES
('550e8400-e29b-41d4-a716-446655440010', 'alex@example.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'Alex Chen', 'influencer', TRUE),
('550e8400-e29b-41d4-a716-446655440011', 'emma@example.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'Emma Rodriguez', 'influencer', TRUE),
('550e8400-e29b-41d4-a716-446655440012', 'david@example.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'David Kim', 'influencer', TRUE),
('550e8400-e29b-41d4-a716-446655440013', 'lisa@example.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewYj4K.YSSS0nMfq', 'Lisa Thompson', 'influencer', TRUE);

-- Insert brand profiles
INSERT INTO brands (id, company_name, industry, website, description, company_size) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'TechCorp', 'Technology', 'https://techcorp.com', 'Leading technology company specializing in AI and machine learning solutions.', 'large'),
('550e8400-e29b-41d4-a716-446655440002', 'Fashion House', 'Fashion', 'https://fashionhouse.com', 'Premium fashion brand offering sustainable and ethical clothing.', 'medium'),
('550e8400-e29b-41d4-a716-446655440003', 'Organic Foods Co', 'Food & Beverage', 'https://organicfoods.com', 'Organic and healthy food products for modern lifestyle.', 'small');

-- Insert influencer profiles
INSERT INTO influencers (id, bio, location, niche, languages, total_followers, avg_engagement_rate, rating, is_verified) VALUES
('550e8400-e29b-41d4-a716-446655440010', 'Tech enthusiast and gadget reviewer. Passionate about the latest innovations in AI and mobile technology.', 'San Francisco, CA', ARRAY['technology', 'gadgets', 'ai'], ARRAY['english', 'mandarin'], 125000, 4.2, 4.8, TRUE),
('550e8400-e29b-41d4-a716-446655440011', 'Fashion and lifestyle influencer. Sustainable fashion advocate and style consultant.', 'New York, NY', ARRAY['fashion', 'lifestyle', 'sustainability'], ARRAY['english', 'spanish'], 89000, 5.1, 4.6, TRUE),
('550e8400-e29b-41d4-a716-446655440012', 'Food blogger and chef. Specialized in healthy recipes and organic cooking.', 'Los Angeles, CA', ARRAY['food', 'cooking', 'health'], ARRAY['english', 'korean'], 67000, 3.8, 4.4, FALSE),
('550e8400-e29b-41d4-a716-446655440013', 'Travel and adventure enthusiast. Documenting unique destinations and cultural experiences.', 'Miami, FL', ARRAY['travel', 'adventure', 'photography'], ARRAY['english'], 156000, 4.5, 4.9, TRUE);

-- Insert social media profiles
INSERT INTO social_media_profiles (influencer_id, platform, username, url, followers_count, engagement_rate, is_verified) VALUES
('550e8400-e29b-41d4-a716-446655440010', 'instagram', 'alextech_reviews', 'https://instagram.com/alextech_reviews', 78000, 4.1, TRUE),
('550e8400-e29b-41d4-a716-446655440010', 'youtube', 'AlexTechChannel', 'https://youtube.com/c/AlexTechChannel', 47000, 4.3, TRUE),
('550e8400-e29b-41d4-a716-446655440011', 'instagram', 'emma_sustainable_style', 'https://instagram.com/emma_sustainable_style', 89000, 5.1, TRUE),
('550e8400-e29b-41d4-a716-446655440011', 'tiktok', '@emma_style_tips', 'https://tiktok.com/@emma_style_tips', 34000, 6.2, FALSE),
('550e8400-e29b-41d4-a716-446655440012', 'instagram', 'david_healthy_eats', 'https://instagram.com/david_healthy_eats', 45000, 3.9, FALSE),
('550e8400-e29b-41d4-a716-446655440012', 'youtube', 'HealthyEatsWithDavid', 'https://youtube.com/c/HealthyEatsWithDavid', 22000, 3.7, FALSE),
('550e8400-e29b-41d4-a716-446655440013', 'instagram', 'lisa_travels_world', 'https://instagram.com/lisa_travels_world', 124000, 4.6, TRUE),
('550e8400-e29b-41d4-a716-446655440013', 'youtube', 'LisaWorldAdventures', 'https://youtube.com/c/LisaWorldAdventures', 32000, 4.4, FALSE);

-- Insert sample campaigns
INSERT INTO campaigns (id, brand_id, title, description, objectives, total_budget, application_deadline, campaign_start_date, campaign_end_date, target_platforms, content_types, min_followers, min_engagement_rate, target_niche, status) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'AI Smartphone Launch Campaign', 'Promote our new AI-powered smartphone to tech-savvy audiences. Looking for authentic reviews and unboxing content.', ARRAY['brand_awareness', 'sales'], 15000.00, '2024-02-15 23:59:59', '2024-02-20 00:00:00', '2024-03-20 23:59:59', ARRAY['instagram', 'youtube'], ARRAY['post', 'video', 'story'], 50000, 3.0, ARRAY['technology', 'gadgets'], 'active'),

('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440002', 'Sustainable Fashion Collection', 'Launch our new eco-friendly fashion line. Seeking influencers who align with sustainability values.', ARRAY['brand_awareness', 'engagement'], 8000.00, '2024-02-10 23:59:59', '2024-02-15 00:00:00', '2024-03-15 23:59:59', ARRAY['instagram', 'tiktok'], ARRAY['post', 'reel', 'story'], 30000, 4.0, ARRAY['fashion', 'sustainability'], 'active'),

('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440003', 'Organic Meal Kit Promotion', 'Promote our new organic meal kits perfect for healthy cooking at home.', ARRAY['brand_awareness', 'lead_generation'], 5000.00, '2024-02-20 23:59:59', '2024-02-25 00:00:00', '2024-03-25 23:59:59', ARRAY['instagram', 'youtube'], ARRAY['post', 'video'], 25000, 3.5, ARRAY['food', 'health', 'cooking'], 'active');

-- Insert sample campaign applications
INSERT INTO campaign_applications (campaign_id, influencer_id, proposal, quoted_price, status) VALUES
('660e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440010', 'I would love to create an in-depth review video and Instagram posts about your AI smartphone. My audience is very engaged with tech content and I have experience with similar campaigns.', 2500.00, 'approved'),
('660e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440011', 'This campaign aligns perfectly with my values. I would create authentic content showcasing the sustainable fashion pieces in my daily outfits.', 1800.00, 'pending'),
('660e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440012', 'I can create cooking videos using your organic meal kits and share healthy recipe tips with my audience.', 1200.00, 'approved');

-- Insert sample portfolio items
INSERT INTO portfolio_items (influencer_id, title, description, media_url, media_type, views, likes, comments, shares, engagement_rate) VALUES
('550e8400-e29b-41d4-a716-446655440010', 'iPhone 15 Pro Review', 'Comprehensive review of the latest iPhone with focus on AI features', 'https://example.com/video/iphone-review.mp4', 'video', 125000, 8500, 450, 320, 7.4),
('550e8400-e29b-41d4-a716-446655440011', 'Sustainable Summer Wardrobe', 'Styling sustainable fashion pieces for summer', 'https://example.com/image/summer-style.jpg', 'image', 45000, 3200, 180, 95, 7.7),
('550e8400-e29b-41d4-a716-446655440012', 'Quick Healthy Breakfast Bowl', 'Easy and nutritious breakfast recipe using organic ingredients', 'https://example.com/video/breakfast-bowl.mp4', 'video', 32000, 2100, 150, 85, 7.3),
('550e8400-e29b-41d4-a716-446655440013', 'Bali Temple Adventure', 'Exploring ancient temples in Bali with cultural insights', 'https://example.com/image/bali-temple.jpg', 'image', 89000, 6700, 320, 210, 8.1);

-- Insert sample audience demographics (JSON data)
INSERT INTO audience_demographics (influencer_id, age_group_data, gender_distribution, top_countries, top_cities) VALUES
('550e8400-e29b-41d4-a716-446655440010', 
    '{"18-24": 25, "25-34": 45, "35-44": 20, "45-54": 8, "55+": 2}',
    '{"male": 68, "female": 30, "other": 2}',
    '{"USA": 45, "Canada": 12, "UK": 10, "Germany": 8, "Australia": 7}',
    '{"San Francisco": 15, "New York": 12, "Los Angeles": 10, "Toronto": 8, "London": 6}'
),
('550e8400-e29b-41d4-a716-446655440011',
    '{"18-24": 35, "25-34": 40, "35-44": 18, "45-54": 5, "55+": 2}',
    '{"male": 15, "female": 83, "other": 2}',
    '{"USA": 52, "UK": 15, "Canada": 10, "Australia": 8, "Germany": 5}',
    '{"New York": 18, "Los Angeles": 14, "London": 12, "Toronto": 9, "Sydney": 7}'
);