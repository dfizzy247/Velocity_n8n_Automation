# Velocity Content Studios - n8n Automation Suite

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![n8n](https://img.shields.io/badge/n8n-1.0%2B-orange)
![License](https://img.shields.io/badge/license-MIT-green)

Complete automation solution for content marketing agencies built with n8n workflow automation.

## 🚀 Overview

This repository contains production-ready n8n workflows that automate the entire content marketing lifecycle for Velocity Content Studios, from client onboarding through content creation, publishing, analytics, and reporting.

### What's Included

- **3 Production Workflows** - Ready-to-import JSON templates
- **Database Schema** - PostgreSQL schema with all required tables
- **Workflow Screenshots** - Visual reference of automation configurations
- **Complete Documentation** - Setup instructions and configuration details

## 📋 Features

### 1. Client Onboarding Automation
- Automatic CRM contact/company creation (HubSpot)
- Google Drive folder structure generation
- Welcome email automation
- Project management setup (ClickUp)
- Team notifications (Slack)

### 2. Content Brief Generation
- Triggered by content calendar updates
- Platform-specific brief templates (Blog, Social, Video)
- Automatic team assignment
- Task creation and notifications
- Brief document generation

### 3. Multi-Platform Publishing
- WordPress blog publishing
- Social media posting (LinkedIn, Facebook, Twitter)
- Content formatting and optimization
- Publishing status tracking
- Team notifications

### 4. Analytics & Reporting
- Automated data aggregation from multiple sources
- Monthly client report generation
- Performance metrics calculation
- Email delivery to clients
- Report archival and tracking

### 5. System Health Monitoring
- Workflow execution monitoring
- Database health checks
- Error rate analysis
- Automated alerts (Slack)
- Health status logging

## 📸 Workflow Screenshots

Below are screenshots of the automation workflows in n8n. These demonstrate the workflow structure and node configurations in a local testing environment.

> **Note**: These screenshots show local testing configurations without production credentials or authentication. They are provided for reference and demonstration purposes only.

### Client Onboarding Automation
![Client Onboarding Automation](Client%20Onboarding%20Automation.png)

The client onboarding workflow automates the entire new client setup process, from CRM integration to project initialization.

### Performance Analytics & Client Reporting
![Performance Analytics & Client Reporting](Performance%20Analytics%20%26%20Client%20Reporting.png)

The analytics workflow aggregates data from multiple sources and generates comprehensive monthly reports for clients.

### System Health Monitoring & Alerts
![System Health Monitoring & Alerts](System%20Health%20Monitoring%20%26%20Alerts.png)

The health monitoring workflow continuously checks system status and sends automated alerts when issues are detected.

## 🎯 Quick Start

### Prerequisites

- n8n instance (self-hosted or cloud)
- PostgreSQL database
- Google Workspace account
- HubSpot, ClickUp, Slack accounts
- Social media platform access

### Installation (5 Minutes)

```bash
# 1. Clone or download this repository
git clone https://github.com/dfizzy247/Velocity_n8n_Automation.git
cd Velocity_n8n_Automation

# 2. Set up database
psql -U your_user -d postgres -c "CREATE DATABASE velocity_automation;"
psql -U your_user -d velocity_automation -f database_schema.sql

# 3. Import workflows to n8n
# - Open n8n UI
# - Go to Workflows > Import from File
# - Import each JSON file from /workflows directory

# 4. Configure credentials
# - Follow CREDENTIALS_SETUP_GUIDE.md
# - Set up all required API connections

# 5. Update workflow configuration
# - Replace placeholder IDs (folder IDs, user IDs, etc.)
# - See IMPLEMENTATION_GUIDE.md for details

# 6. Test workflows
# - Run test executions
# - Verify all integrations working

# 7. Activate workflows
# - Enable all workflow triggers
# - Monitor first executions
```

## 📁 Repository Structure

```
Velocity_n8n_Automation/
├── workflows/
│   ├── 1_client_onboarding_workflow.json
│   ├── 4_analytics_reporting_workflow.json
│   └── 5_system_health_monitoring_workflow.json
├── database_schema.sql
├── Client Onboarding Automation.png
├── Performance Analytics & Client Reporting.png
├── System Health Monitoring & Alerts.png
└── README.md
```

## 🔧 Configuration

### Required Services

| Service | Purpose | Required Plan |
|---------|---------|---------------|
| n8n | Workflow automation | Self-hosted or Cloud |
| PostgreSQL | Data storage | 12+ |
| Google Workspace | Docs, Drive, Sheets, Gmail | Business Standard+ |
| HubSpot | CRM | Free or higher |
| ClickUp | Project management | Unlimited+ |
| Slack | Team communication | Free or higher |
| WordPress | Content publishing | Self-hosted or Business+ |
| Social Media | Content distribution | Business accounts |

### Environment Variables

```bash
# n8n Configuration
N8N_HOST=your-domain.com
N8N_PORT=5678
N8N_PROTOCOL=https
WEBHOOK_URL=https://your-domain.com/

# Database
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=localhost
DB_POSTGRESDB_PORT=5432
DB_POSTGRESDB_DATABASE=velocity_automation
DB_POSTGRESDB_USER=n8n
DB_POSTGRESDB_PASSWORD=your_password

# Timezone
GENERIC_TIMEZONE=America/New_York
```

## 📖 Documentation

### Core Documentation

- **[Database Schema](database_schema.sql)** - Database structure and setup
- **Workflow JSON Templates** - Ready-to-import n8n workflows in `/workflows` directory
- **Screenshots** - Visual reference of workflow configurations

## 🔐 Security

### Best Practices

- ✅ All credentials stored in n8n's encrypted credential system
- ✅ OAuth 2.0 authentication for all supported services
- ✅ Webhook authentication enabled
- ✅ Database connections over SSL
- ✅ Regular credential rotation recommended
- ✅ Audit logging enabled

### Credential Management

Never commit credentials to version control. Use:
- n8n's credential system for API keys
- Environment variables for configuration
- Secure password managers for backup

## 🧪 Testing

### Test Each Workflow

```bash
# 1. Client Onboarding
curl -X POST https://your-n8n.com/webhook/new-client-onboarding \
  -H "Content-Type: application/json" \
  -d '{"clientName":"Test","clientEmail":"test@test.com","companyName":"Test Co","serviceType":"Content"}'

# 2. Content Brief Generation
# Add row to Google Sheets content calendar

# 3. Publishing
# Change ClickUp task status to "Approved - Ready to Publish"

# 4. Analytics & Reporting
# Manually trigger or wait for monthly schedule

# 5. System Health
# Wait 15 minutes for first automated check
```

### Validation Checklist

- [ ] All workflows imported successfully
- [ ] All credentials configured and tested
- [ ] Database schema created
- [ ] Webhook URLs accessible
- [ ] Test executions successful
- [ ] Error handling verified
- [ ] Notifications working (Slack, Email)
- [ ] Database logging confirmed

## 📊 Monitoring

### Key Metrics to Track

- **Workflow Success Rate** - Target: >95%
- **Average Execution Time** - Monitor for performance
- **Error Rate** - Alert on >5% failure rate
- **API Rate Limits** - Stay under 80% usage
- **Database Size** - Monitor growth

### Health Checks

The System Health Monitoring workflow runs every 15 minutes and checks:
- Workflow execution status
- Database connections
- API rate limits
- Error rates
- System performance

## 🐛 Troubleshooting

### Common Issues

**Workflow not triggering**
- Check webhook URL is correct
- Verify workflow is active
- Check n8n logs

**Credential errors**
- Re-authenticate OAuth connections
- Verify API keys haven't expired
- Check permission scopes

**Database connection issues**
- Verify database is running
- Check connection credentials
- Confirm network access

## 🔄 Updates & Maintenance

### Regular Maintenance

**Daily:**
- Monitor system health alerts
- Review failed executions

**Weekly:**
- Check workflow performance
- Review error logs
- Backup workflows

**Monthly:**
- Update credentials if needed
- Review and optimize workflows
- Check for n8n updates

### Backup Strategy

```bash
# Export all workflows
# In n8n UI: Settings > Import/Export > Export all workflows

# Backup database
docker exec postgres pg_dump -U n8n velocity_automation > backup.sql

# Store backups securely offsite
```

## 🤝 Contributing

This is a proprietary automation suite for Velocity Content Studios. For internal modifications:

1. Test changes in development environment
2. Document all modifications
3. Update relevant documentation
4. Test thoroughly before production deployment

## 📝 Changelog

### Version 1.0.0 (January 2026)
- Initial release
- 5 core workflows
- Complete documentation
- Database schema
- Implementation guides

## 📄 License

Proprietary - Velocity Content Studios  
All rights reserved.

## 🆘 Support

### Internal Support
- **Documentation**: See guides in this repository
- **Technical Issues**: Contact IT team
- **Workflow Questions**: See automation plan docs

### External Resources
- **n8n Documentation**: https://docs.n8n.io
- **n8n Community**: https://community.n8n.io
- **API Documentation**: See individual service docs

## 🎓 Learning Resources

### n8n Resources
- [n8n Documentation](https://docs.n8n.io)
- [n8n Workflow Templates](https://n8n.io/workflows)
- [n8n YouTube Channel](https://www.youtube.com/c/n8n-io)

### Integration Documentation
- [Google APIs](https://developers.google.com)
- [HubSpot API](https://developers.hubspot.com)
- [ClickUp API](https://docs.clickup.com/en/articles/1367130)
- [Slack API](https://api.slack.com)
- [WordPress REST API](https://developer.wordpress.org/rest-api/)

## 🏆 Acknowledgments

Built with:
- [n8n](https://n8n.io) - Workflow automation platform
- [PostgreSQL](https://www.postgresql.org) - Database
- [Docker](https://www.docker.com) - Containerization

---

**Version**: 1.0.0  
**Last Updated**: January 8, 2026  
**Maintained By**: Velocity Content Studios

For questions or support, contact the automation team.
