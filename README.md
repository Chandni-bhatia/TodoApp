# Todo App — Docker Assignment 1

A simple Spring Boot + MongoDB Todo web app, containerized with Docker and orchestrated using Docker Compose.

> **Submission for Docker Assignment 1.** Hands-on evidence for every task (install verification, container lifecycle, logs/inspect, Compose multi-service stack, Docker Hub push/pull) is captured in **`docker_assignment1_learning_evidences.pdf`** at the repo root.

## Tech Stack

- **Backend:** Spring Boot 3.5 (Java 21), Spring Data MongoDB
- **Frontend:** Vanilla HTML / CSS / JS (bundled inside the jar)
- **Database:** MongoDB (with Mongo Express UI)
- **Container:** Multi-stage `Dockerfile` + `docker-compose.yaml`

## Project Structure

```
TodoApp/
├── Dockerfile                                # Multi-stage build: Maven → JRE runtime
├── docker-compose.yaml                       # mongo + mongo-express + todoapp services
├── MyTodo.postman_collection.json            # Postman collection for API testing
├── pom.xml, mvnw, mvnw.cmd                   # Maven build files
├── src/main/                                 # Java source + static UI
└── docker_assignment1_learning_evidences.pdf # Learning notes & screenshots
```

## Quick Start

```bash
docker build -t todoapp .
docker compose up -d
```

- App UI: http://localhost:8080
- Mongo Express UI: http://localhost:8081 (browse `todo_db` → `todos`)

Stop:
```bash
docker compose down
```

## Assignment 1 Tasks Covered

Each task is demonstrated with terminal outputs / screenshots in the evidence PDF.

| Task | Command / Evidence |
|---|---|
| Install & verify Docker | `docker --version`, `docker info` |
| Pull & run an image | `docker pull mongo`, `docker run -d mongo` |
| Container lifecycle | `docker ps`, `docker stop`, `docker start`, `docker rm` |
| Inspect & logs | `docker inspect <container>`, `docker logs -f <container>` |
| Exec into a container | `docker exec -it mongodb mongosh` |
| Build a custom image | `docker build -t todoapp .` |
| Multi-service Compose | `docker compose up -d` (mongo + mongo-express + todoapp) |
| Push to Docker Hub | `docker tag`, `docker push <user>/todoapp:1.0` |
| Pull from Docker Hub | `docker pull <user>/todoapp:1.0` |

## API Testing

Import **`MyTodo.postman_collection.json`** into Postman to exercise every endpoint.

## Configuration

Inside Compose, the app uses `SPRING_DATA_MONGODB_URI`. For local runs without Docker, override:

| Variable     | Default     |
| ------------ | ----------- |
| `MONGO_HOST` | `localhost` |
| `MONGO_PORT` | `27017`     |
| `MONGO_DB`   | `todo_db`   |

## REST API (base `/api/todos`)

| Method | Path                        | Description       |
| ------ | --------------------------- | ----------------- |
| GET    | `/api/todos`                | List              |
| POST   | `/api/todos`                | Create            |
| PUT    | `/api/todos/{id}`           | Update            |
| PATCH  | `/api/todos/{id}/toggle`    | Toggle completed  |
| DELETE | `/api/todos/{id}`           | Delete            |

## Verify the Stack

```bash
docker compose ps            # all three services running
docker compose logs -f todoapp
docker exec -it mongodb mongosh -u admin -p password --authenticationDatabase admin
```

## Requirements

- Docker 20.10+
- Docker Compose v2 (or 1.29+)
- Java 17+ (only if running outside Docker)
