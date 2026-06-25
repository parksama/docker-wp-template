# WordPress Docker Template

A complete Docker Compose setup for WordPress with MariaDB, Redis, phpMyAdmin, Nginx, and SSL support.

## Services

- **MariaDB 11** - Database server
- **Redis** - Caching layer
- **WordPress (PHP 8.5-FPM)** - Application server
- **phpMyAdmin** - Database management interface
- **Nginx** - Web server with SSL support
- **Certbot** - Let's Encrypt SSL certificate management

## Prerequisites

- Docker
- Docker Compose
- OpenSSL (for self-signed SSL generation)

## Quick Start

### 1. Initial Setup

Run the setup script to create necessary user and group:

```bash
bash setup.sh
```

### 2. SSL Configuration

#### Option A: Self-Signed SSL (for development)

Generate a self-signed SSL certificate:

```bash
bash generate_self_signed_ssl.sh
```

This creates certificates in `letsencrypt/live/your-domain.com/`

#### Option B: Let's Encrypt SSL (for production)

1. Update `get_ssl.sh` with your domain and email
2. Ensure your domain points to this server
3. Run:

```bash
bash get_ssl.sh
```

### 3. Start the Services

```bash
bash engine.sh start
```

Or using Docker Compose directly:

```bash
docker compose up -d
```

## Management

### Start Services

```bash
bash engine.sh start
```

### Stop Services

```bash
bash engine.sh stop
```

### Restart Services

```bash
bash engine.sh restart
```

## Access Points

- **WordPress**: `http://localhost` or `https://localhost`
- **phpMyAdmin**: `http://localhost/pma` or `https://localhost/pma`

## Database Credentials

Default credentials (update in `compose.yml`):

- **Root Password**: `mySecretRoot`
- **Database**: `mainwp`
- **User**: `mainwp`
- **Password**: `myMainPW`

## Configuration Files

- `compose.yml` - Docker Compose service definitions
- `nginx/default.conf` - Nginx main configuration
- `nginx/wp.conf` - WordPress-specific Nginx rules
- `php/custom.ini` - PHP custom configuration
- `pma/config.inc.php` - phpMyAdmin configuration

## Directory Structure

```
.
├── certbot/           # Let's Encrypt webroot
├── html/              # WordPress files
├── letsencrypt/       # SSL certificates
├── mariadb/           # Database data
├── nginx/             # Nginx configurations
├── php/               # PHP configurations
└── pma/               # phpMyAdmin configuration
```

## SSL Certificate Renewal

For Let's Encrypt certificates, set up a cron job to run renewal:

```bash
docker compose run --rm certbot renew
docker compose restart nginx
```

## Troubleshooting

### Check Container Logs

```bash
docker compose logs -f [service_name]
```

### Access Container Shell

```bash
docker compose exec [service_name] sh
```

### Reset Everything

```bash
bash engine.sh stop
docker compose down -v
rm -rf mariadb letsencrypt
```

## Security Notes

- Change default passwords in `compose.yml`
- Update `pma/config.inc.php` blowfish secret
- Use Let's Encrypt SSL for production
- Restrict phpMyAdmin access in production
- Keep Docker and images updated

## License

This template is provided as-is for WordPress development and deployment.
