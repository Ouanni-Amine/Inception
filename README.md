*This project has been created as part of the 42 curriculum by aouanni*

## Description

Inception is a Docker based infrastructure project that aims to deploy a multi container web application following a microservices architecture. It includes services such as NGINX, WordPress, MariaDB, FTP, Redis, Adminer, Netdata, and a static website, each running in its own dedicated container built from scratch using custom `Dockerfiles` based on the penultimate stable version of `Alpine` Linux. The project ensures data persistence through Docker volumes, secure internal communication via a dedicated Docker network, and is fully orchestrated using a single `docker-compose.yml file`.

### Project Structure

```
.
├── DEV_DOC.md
├── Makefile
├── README.md
├── srcs
│   ├── docker-compose.yml
│   └── requirements
│       ├── bonus
│       │   ├── adminer
│       │   │   ├── Dockerfile
│       │   │   └── tools
│       │   │       └── script.sh
│       │   ├── ftp
│       │   │   ├── conf
│       │   │   │   └── ftp-custom.conf
│       │   │   ├── Dockerfile
│       │   │   └── tools
│       │   │       └── script.sh
│       │   ├── netdata
│       │   │   ├── conf
│       │   │   │   └── netdata.conf
│       │   │   ├── Dockerfile
│       │   │   └── tools
│       │   │       └── script.sh
│       │   ├── portfolio
│       │   │   ├── conf
│       │   │   │   ├── code
│       │   │   │   │   ├── assets
│       │   │   │   │   │   ├── profile.jpg
│       │   │   │   │   │   └── resume.pdf
│       │   │   │   │   ├── css
│       │   │   │   │   │   └── style.css
│       │   │   │   │   ├── index.html
│       │   │   │   │   └── js
│       │   │   │   │       └── app.js
│       │   │   │   └── default.conf
│       │   │   └── Dockerfile
│       │   └── redis
│       │       ├── conf
│       │       │   └── redis-custom.conf
│       │       └── Dockerfile
│       ├── mariadb
│       │   ├── conf
│       │   │   └── mariadb-server.cnf
│       │   ├── Dockerfile
│       │   └── tools
│       │       └── script.sh
│       ├── nginx
│       │   ├── conf
│       │   │   └── default.conf
│       │   ├── Dockerfile
│       │   └── tools
│       │       └── script.sh
│       └── wordpress
│           ├── conf
│           │   └── wp-config.php
│           ├── Dockerfile
│           └── tools
│               └── script.sh
└── USER_DOC.md
```

## Instructions

### Prerequisites

Before setting up the project, ensure you have the following:

- A Linux virtual machine
- Git
- An SSH server configured on the VM (for remote development with VS Code)
- The VS Code Remote - SSH extension

### Setup

1. Clone the repository on your host machine:

```bash
git clone <repository_url> <folder_path>
cd <folder_path>
```

2. Connect remotely to the virtual machine using the **VS Code Remote - SSH** extension.

## Resources

https://ebooks.karbust.me/Technology/Docker%20Deep%20Dive%20-%20Nigel%20Poulton.pdf

https://docs.docker.com/

https://alpinelinux.org/releases/

https://hub.docker.com/_/debian?xk=ShowRecommendedBadge&xt=Disabled

https://docs.docker.com/reference/compose-file/

https://nginx.org/en/docs/beginners_guide.html

https://wiki.alpinelinux.org/wiki/Nginx

https://www.ibm.com/docs/en/api-connect/software/10.0.x_cd?

https://make.wordpress.org/cli/handbook/how-to/how-to-install/

https://make.wordpress.org/cli/handbook/guides/

https://developer.wordpress.org/apis/wp-config-php/

https://make.wordpress.org/cli/handbook/guides/installing/

https://developer.wordpress.org/advanced-administration/before-install/howto-install/

https://developer.wordpress.org/advanced-administration/wordpress/wp-config/

https://blog.o2switch.fr/configurer-wp-config-php-wordpress/

https://fr.wordpress.org/themes/

https://servebolt.com/help/wordpress/configuring-wordpress-with-redis-from-the-command-line/

https://wp-staging.com/docs/the-wordpress-database-structure/

https://artbees.net/blog/configuring-wordpress-in-wpconfig-php-file/

https://api.wordpress.org/secret-key/1.1/salt/

https://wiki.alpinelinux.org/wiki/MariaDB

https://docs.docker.com/reference/compose-file/version-and-name/

https://www.fastcomet.com/kb/how-to-setup-wordpress-caching-with-redis-on-centos-6-and-cpanel

### AI Usage

The project was entirely implemented and maintained by me. All
configuration files were written and verified manually.

AI tools were used only as development assistants for:
- Assisting with troubleshooting service configuration
- Explaining Docker, Docker Compose and services concepts

All information provided by AI was verified using human written sources and official documentation to avoid AI hallucinations or false information.

## Project description

Docker packages applications into lightweight, isolated containers that are portable, efficient, and consistent across different environments.
The project is composed of:
- Custom Dockerfiles for each service
- A single docker-compose.yml file to orchestrate the infrastructure
- Shell scripts and configuration files for service initialization and setup
- Environment variables managed through a .env file
- A Makefile to build, deploy, and manage the Docker Compose infrastructure

Each service runs in its own isolated container following the one service per container principle. NGINX is the only public entry point, and MariaDB and WordPress data are persisted using Docker volumes.

### Virtual Machines vs Docker

| VM | Docker |
|---|---|
| VM virtualizes an entire OS with its own kernel via a hypervisor | Docker containers share the host kernel and isolate only the process and filesystem |
| Heavy and slow boot times | Lightweight and fast to start |
| Best for full OS isolation | Best for microservices and application deployment |

### Secrets vs Environment Variables

| Secrets | ENV variables |
|---|---|
| Mounted as files in memory never exposed in the environment | Available as environment variables and can be viewed using docker inspect |
| Safer choice for passwords and keys | Better choice fro Non sensitive config|

### Docker Network vs Host Network

| Docker Network | Host Network |
|---|---|
| Isolates container communication | Shares the host's network stack |
| Supports communication using container names with automatic DNS | No DNS name resulation |

### Docker Volumes vs Bind Mounts

| Docker Volumes | Bind Mounts |
|---|---|
| Managed by Docker | Managed by the host filesystem |
| Created automatically by Docker if omitted | Must already exist on the host machine |