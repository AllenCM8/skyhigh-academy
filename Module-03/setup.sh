#!/bin/bash

# SkyHigh Academy — Server Setup Script
# Module 3 Lab
# Description: Creates sample config files, generates a log entry, and validates setup.

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
PROJECT_DIR="$HOME/skyhigh-project"
LOG_FILE="$PROJECT_DIR/logs/setup.log"

log() {
    echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"
}

log "Starting setup script..."

# Create nginx config file
cat > "$PROJECT_DIR/configs/nginx/site.conf" << 'NGINX'
server {
    listen 80;
    server_name localhost;

    location / {
        root /var/www/html;
        index index.html;
    }

    error_log /var/log/nginx/error.log;
    access_log /var/log/nginx/access.log;
}
NGINX
log "Created nginx site config."

# Create app config file
cat > "$PROJECT_DIR/configs/app/settings.conf" << 'APPCONF'
APP_ENV=development
APP_PORT=3000
DATABASE_HOST=localhost
DATABASE_PORT=5432
LOG_LEVEL=info
APPCONF
log "Created app settings config."

# Create sample data files
for i in {1..3}; do
    echo "sample data record $i" > "$PROJECT_DIR/data/raw/record-${i}.txt"
done
log "Created 3 sample data files."

# Count files created
FILE_COUNT=$(find "$PROJECT_DIR" -type f | wc -l)
log "Total files in project directory: $FILE_COUNT"

# Summary
log "Setup complete. All tasks finished successfully."
echo ""
echo "=== SETUP SUMMARY ==="
echo "Timestamp : $TIMESTAMP"
echo "Log file  : $LOG_FILE"
echo "Files created: $FILE_COUNT"
echo "===================="
