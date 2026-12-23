
# Setting up GitLab CE & Jenkins

## Prerequisites
- Prepare the directories for persistence
    ```
    mkdir -p ~/gitlab/{config,logs,data} && mkdir -p ~/jenkins/home
    ```
- Generate a key pair before running the docker-compose
    ```
    mkdir -p ~/jenkins/.ssh && ssh-keygen -t ed25519 -C "jenkins@local" -f ~/jenkins/.ssh/id_ed25519 -N ""
    ```

## Starting the services
Run the following docker compose command:
```
docker compose up -d
```

## Starting a bash terminal in a container
```
docker compose exec jenkins bash
docker compose exec gitlab bash
```

## Stopping the services
```
docker compose down
```

## Interfaces
- GitLab UI: http://localhost:8000/
- Jenkins UI: http://localhost:8080/jenkins/
- Git access from local machine: ssh://git@localhost:2222/<namespace>/blinky.git
- Git access from inside Jenkins: ssh://git@gitlab.local/<namespace>/blinky.git
