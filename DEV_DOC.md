# Developer documentation

## Environment Setup

### Prerequisites

Before building the project, ensure the following are installed on the virtual machine:
- Docker and Docker Compose installed
- GNU Make
- A web browser
- FileZilla (for testing the FTP service)
- A valid .env file containing the required environment variables

### Configuration

1. Copy the project folder to the VM and place the `.env` file inside the `srcs/` directory.

2. Install Docker on the VM (if it is not already installed):

```bash
wget -qO- https://get.docker.com/ | sh
```

3. Verify that Docker is installed correctly:

```bash
docker --version
```

4. Add your user to the `docker` group:

```bash
sudo usermod -aG docker <username>
```

Log out and log back in (or reboot) for the group changes to take effect.

5. Map your domain to `localhost` by adding the following entry to `/etc/hosts`:

```bash
echo "127.0.0.1 <login>.42.fr" | sudo tee -a /etc/hosts
```

6. Verify that the following directories exist:

```text
/home/<login>/data/
├── MariaDB/
└── WordPress/
```

These directories are used as persistent Docker volumes for the MariaDB database and WordPress data.

## Building and Launching

The project is managed through the provided Makefile.

| Command | Description |
| :------ | :---------- |
| `make` or `make up` | Build the Docker images and start all containers. |
| `make down` | Stop and remove all containers. |
| `make stop` | Stop all running containers. |
| `make start` | Start existing containers. |
| `make status` | Display the status of all containers. |
| `make clean` | Remove containers, images, networks, and Docker volumes. |
| `make fclean` | Run `clean`, remove the persistent data directories, and prune the Docker build cache. |
| `make re` | Rebuild the entire infrastructure from scratch. |

### Docker Compose Commands

The following commands can also be used directly:

- docker compose -f ./srcs/docker-compose.yml up -d --build
- docker compose -f ./srcs/docker-compose.yml down
- docker compose -f ./srcs/docker-compose.yml ps
- docker compose -f ./srcs/docker-compose.yml logs
- docker compose -f ./srcs/docker-compose.yml logs `<service>`
- docker compose -f ./srcs/docker-compose.yml exec `<service>` sh

## Managing Containers and Volumes

Display running containers:
```bash
docker ps
```
Inspect Docker volumes:
```bash
docker volume ls
```
Inspect networks:
```bash
docker network ls
```
Inspect a specific container:
```bash
docker inspect <container_name>
```
View container logs:
```bash
docker logs <container_name>
```
Open a shell inside a container
```bash
docker exec -it <container_name> sh
```


## Persistent Data

Container filesystems are disposable. All persistent state lives outside
the containers:

- WordPress files → $HOME/data/WordPress on the host
- MariaDB database → $HOME/data/MariaDB on the host

Because the data is stored outside the containers, it persists after containers are stopped, removed, or rebuilt. The data is deleted only when running:
```bash
make fclean
```
which removes both persistent directories from the host.