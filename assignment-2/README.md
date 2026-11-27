# Assignment 2: Dockerize a Small App with a Basic CI Check

## Overview
This directory contains a containerized Python Flask application (`app.py`) with:
- `Dockerfile` (using `python:3.12-slim` and a non-root `appuser` for security)
- `.dockerignore` (excluding unnecessary files from the Docker build context)
- GitHub Actions CI workflow at `../.github/workflows/build.yml` that builds the image on every push, starts the container, and verifies the `/health` endpoint.

---

## Running Locally with Docker

### 1. Build the Docker Image
```bash
docker build -t myapp .
```

### 2. Run the Container
```bash
docker run -d --name myapp -p 5000:5000 myapp
```

### 3. Verify the `/health` Endpoint
```bash
curl localhost:5000/health
```

**Expected Output:**
```json
{"status":"ok"}
```

To test the root endpoint:
```bash
curl localhost:5000/
```
```text
Hello from DevOps!
```

To stop and remove the container:
```bash
docker stop myapp && docker rm myapp
```

---

## Task 4: Teammate's Broken Dockerfile & Run Command — Bugs and Fixes

The teammate provided the following configuration:

```dockerfile
FORM python:3.12-slim
WORKDIR /app
COPY . .
RUN pip install -r requirement.txt
CMD ["python", "app.py"]
```

Run command:
```bash
docker run -p 5000:8080 myapp
```

### Problems Found and Fixes

| # | Problem | Why It Fails | Fix |
|---|---------|--------------|-----|
| 1 | `FORM python:3.12-slim` | `FORM` is a typo and not a valid Dockerfile instruction; Docker build fails with an unknown instruction error. | Change `FORM` to `FROM`: `FROM python:3.12-slim` |
| 2 | `RUN pip install -r requirement.txt` | Typo in filename (`requirement.txt` instead of `requirements.txt`). `pip` fails with `Could not open requirements file: [Errno 2] No such file or directory`. | Change to `RUN pip install --no-cache-dir -r requirements.txt` |
| 3 | `docker run -p 5000:8080 myapp` | `app.py` listens on port `5000` (`app.run(host="0.0.0.0", port=5000)`), not `8080`. Forwarding host port `5000` to container port `8080` means requests to `localhost:5000` never reach Flask. | Map host port `5000` to container port `5000`: `docker run -p 5000:5000 myapp` (and add `EXPOSE 5000` in the `Dockerfile` for documentation). |

---

## Bonus Features Implemented
- **`.dockerignore`**: Excludes `__pycache__/`, `.git/`, `.github/`, virtual environments, and markdown files from the build context.
- **Non-root user**: Creates `appuser` in the `Dockerfile` and switches to `USER appuser` before running `app.py`.
- **CI Health Check**: `.github/workflows/build.yml` runs the built container and calls `curl -fsS http://localhost:5000/health` to verify the application responds properly on every push.
