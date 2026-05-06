#!/bin/bash
# This script runs automatically when the server starts!

# Update packages
yum update -y

# Install Apache web server
yum install -y httpd

# Start Apache
systemctl start httpd

# Make Apache start automatically on boot
systemctl enable httpd

# Get the instance ID from AWS metadata
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

# Create a simple webpage showing the instance ID
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>TechCorp Web Server</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin-top: 50px; }
        .box { border: 2px solid #333; padding: 30px; display: inline-block; border-radius: 10px; }
        h1 { color: #2c3e50; }
        .id { color: #e74c3c; font-size: 24px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="box">
        <h1>Welcome to TechCorp!</h1>
        <p>This page is served by instance:</p>
        <p class="id">INSTANCE_ID_PLACEHOLDER</p>
        <p>Server is running successfully!</p>
    </div>
</body>
</html>
EOF

# Replace placeholder with actual instance ID
sed -i "s/INSTANCE_ID_PLACEHOLDER/$INSTANCE_ID/g" /var/www/html/index.html

# Set proper permissions
chmod 644 /var/www/html/index.html