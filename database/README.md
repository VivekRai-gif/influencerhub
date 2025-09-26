# InfluenceHub Database Setup

This directory contains the database schema and sample data for the InfluenceHub platform.

## Files

- `schema.sql` - PostgreSQL database schema with all tables, indexes, and constraints
- `sample_data.sql` - Sample data for testing and development
- `migrations/` - Database migration files (to be created)

## Database Setup

### Prerequisites

1. PostgreSQL 12+ installed and running
2. Database user with CREATE privileges

### Quick Setup

1. Create the database:
```sql
CREATE DATABASE influencehub;
```

2. Connect to the database and run the schema:
```bash
psql -d influencehub -f schema.sql
```

3. Insert sample data (optional):
```bash
psql -d influencehub -f sample_data.sql
```

### Production Setup

For production deployment:

1. Use environment variables for database credentials
2. Enable SSL connections
3. Set up read replicas for better performance
4. Configure regular backups
5. Set up monitoring and alerting

## Schema Overview

### Core Tables

- **users** - Base user table for all user types
- **brands** - Brand-specific profile information
- **influencers** - Influencer-specific profile information
- **social_media_profiles** - Social media account details
- **portfolio_items** - Influencer portfolio content

### Campaign System

- **campaigns** - Campaign information and requirements
- **campaign_applications** - Influencer applications to campaigns
- **deliverables** - Content deliverables and their status
- **campaign_metrics** - Aggregated campaign performance data

### Analytics & Demographics

- **audience_demographics** - Influencer audience analysis
- **payments** - Payment transactions and status

## Indexes

The schema includes optimized indexes for:
- User lookups by email and role
- Influencer search by niche, location, followers, and engagement
- Campaign filtering and search
- Social media profile queries
- Performance analytics queries

## Security Features

- UUID primary keys for better security
- Password hashing (handled by application layer)
- Input validation through CHECK constraints
- Foreign key constraints for data integrity
- Audit trails with created_at/updated_at timestamps

## Performance Considerations

- GIN indexes for array columns (niche, objectives, etc.)
- Separate demographics table with JSONB for flexible audience data
- Indexed foreign keys for efficient joins
- Partitioning can be added for large datasets

## Migration Strategy

Future database changes should be handled through migration files:
- Version-controlled schema changes
- Rollback capabilities
- Data transformation scripts
- Environment-specific configurations