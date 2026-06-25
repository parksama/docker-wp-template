#!/bin/bash

# Create directory structure
mkdir -p letsencrypt/live/your-domain.com

# Generate private key
openssl genrsa -out letsencrypt/live/your-domain.com/privkey.pem 2048

# Create a config file for certificate generation
cat > /tmp/ssl.cnf << EOF
[req]
default_bits = 2048
prompt = no
default_md = sha256
distinguished_name = dn

[dn]
C = US
ST = State
L = City
O = Organization
CN = your-domain.com
EOF

# Generate self-signed certificate (valid for 365 days)
openssl req -new -x509 -key letsencrypt/live/your-domain.com/privkey.pem -out letsencrypt/live/your-domain.com/cert.pem -days 365 -config /tmp/ssl.cnf

# Create fullchain.pem (for self-signed, it's the same as cert.pem)
cp letsencrypt/live/your-domain.com/cert.pem letsencrypt/live/your-domain.com/fullchain.pem

echo "Self-signed SSL certificate generated successfully in letsencrypt/live/your-domain.com/"
echo "Files created:"
echo "  - privkey.pem (private key)"
echo "  - cert.pem (certificate)"
echo "  - fullchain.pem (full certificate chain)"
