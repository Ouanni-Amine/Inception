# User documentation
## Services

| Service       | Purpose                                              | Access                          |
|---------------|------------------------------------------------------|---------------------------------|
| **NGINX**     | Web server and reverse proxy                         | `https://<domain_name>.42.fr`         |
| **WordPress** | Content Management System	                           | `https://<domain_name>.42.fr`         |
| **MariaDB**   | Database storing all WordPress data                  | internal only                   |
| **Redis**     | Cache that speeds up WordPress                       | internal only                   |
| **Adminer**   | Web tool to inspect/manage the database              | `https://<domain_name>.42.fr/adminer/`|
| **Netdata**   | Live monitoring of the system and containers         | `https://<domain_name>.42.fr/netdata/`|
| **Portfolio** | Static personal portfolio site                       | `https://<domain_name>.42.fr/portfolio/`|
| **FTP**       | File access to the WordPress files                   | filezilla                         |

## Starting the Project
Build and start all services:
```bash
make
```
or
```bash
make up
```
## Stopping the Project
Stop all running containers:
```bash
make stop
```

Stop the project and remove containers, images, networks, and volumes:
```bash
make clean
```

## Administration panel

###  WordPress administration panel

Visit:
`https://<domain_name>.42.fr/wp-admin`

Log in with the WordPress administrator credentials.

###  Adminer administration panel

Visit:
`https://<domain_name>.42.fr/adminer/`

Use the MariaDB credentials, with server MariaDb.

## Credentials

All application credentials are stored in the .env file located in the srcs/ directory.

**NB:** .env not committed to Git.

This file contains values such as:

- MariaDB usernames, passwords and database name
- WordPress administrator credentials and configuration
- FTP username and password
- Domain name

Update the .env file before deploying the project.
Then rebuild with make re so the services pick up the new values:
```bash
make re
```

## Checking Service Status

1. List running containers and their status:

```bash
make status
```
All containers should show Up. MariaDB should additionally show
(healthy) once its healthcheck passes.

2. View logs for a specific service

```bash
docker logs <container name>
```

### Verifying the Infrastructure

- Visit the WordPress website and ensure it loads over HTTPS.
- Log in to the WordPress administration dashboard.
- Open Adminer and verify that the MariaDB database is accessible.
- Open the Netdata dashboard and verify that monitoring data is displayed.
- Use FileZilla to verify that the FTP server accepts connections.
- run `redis-cli FLUSHALL` then refresh a wordpress page then check `redis-cli DBSIZE` must show a number more than 0