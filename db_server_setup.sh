#!/bin/bash
# This script sets up PostgreSQL on the database server

# Update packages
yum update -y

# Install PostgreSQL
amazon-linux-extras install postgresql13 -y
yum install -y postgresql-server postgresql-contrib

# Initialize the database
postgresql-setup initdb

# Start and enable PostgreSQL
systemctl start postgresql
systemctl enable postgresql

# Create a database and user for the web app
sudo -u postgres psql -c "CREATE DATABASE techcorp_db;"
sudo -u postgres psql -c "CREATE USER techcorp_user WITH PASSWORD 'SecurePassword123!';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE techcorp_db TO techcorp_user;"

# Allow connections from the VPC (10.0.0.0/16)
# Modify pg_hba.conf to allow password authentication from VPC
echo "host    all             all             10.0.0.0/16             md5" >> /var/lib/pgsql/data/pg_hba.conf

# Listen on all interfaces
sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/g" /var/lib/pgsql/data/postgresql.conf

# Restart PostgreSQL to apply changes
systemctl restart postgresql

# Create a flag file to show setup is complete
echo "PostgreSQL setup complete!" > /home/ec2-user/db_setup_complete.txt