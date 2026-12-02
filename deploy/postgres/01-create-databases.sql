-- Create payments role with login capability
CREATE ROLE payments WITH LOGIN PASSWORD 'payments';

-- Grant permissions to payments role on the payments database
CREATE DATABASE wallet;
CREATE DATABASE auth;
CREATE DATABASE transfer;

-- Grant all privileges on the payments database to the payments role
GRANT ALL PRIVILEGES ON DATABASE payments TO payments;
ALTER ROLE payments CREATEDB;