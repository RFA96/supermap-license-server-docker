# SuperMap License Server - Docker

A containerized deployment solution for SuperMap BS License Server 3.1.6 running on Ubuntu 22.04.

---

## Table of Contents

- [1. Overview](#1-overview)
  - [1.1 About This Project](#11-about-this-project)
  - [1.2 Key Features](#12-key-features)
- [2. Prerequisites](#2-prerequisites)
  - [2.1 System Requirements](#21-system-requirements)
  - [2.2 Software Requirements](#22-software-requirements)
  - [2.3 Verifying Docker Installation](#23-verifying-docker-installation)
- [3. Installation](#3-installation)
  - [3.1 Quick Start](#31-quick-start)
  - [3.2 Fresh Installation](#32-fresh-installation)
    - [3.2.1 Prepare the Project Directory](#321-prepare-the-project-directory)
    - [3.2.2 Verify Required Files](#322-verify-required-files)
    - [3.2.3 Build the Docker Image](#323-build-the-docker-image)
    - [3.2.4 Start the Container](#324-start-the-container)
    - [3.2.5 Verify Installation](#325-verify-installation)
  - [3.3 Rebuilding from Scratch](#33-rebuilding-from-scratch)
    - [3.3.1 Step-by-Step Rebuild](#331-step-by-step-rebuild)
    - [3.3.2 One-Liner Complete Rebuild](#332-one-liner-complete-rebuild)
- [4. Configuration](#4-configuration)
  - [4.1 Environment Variables](#41-environment-variables)
  - [4.2 Resource Limits](#42-resource-limits)
  - [4.3 Port Configuration](#43-port-configuration)
  - [4.4 Health Check Configuration](#44-health-check-configuration)
- [5. Container Management](#5-container-management)
  - [5.1 Basic Operations](#51-basic-operations)
  - [5.2 Viewing Logs](#52-viewing-logs)
  - [5.3 Accessing Container Shell](#53-accessing-container-shell)
  - [5.4 Service Management Inside Container](#54-service-management-inside-container)
  - [5.5 Monitoring Resources](#55-monitoring-resources)
- [6. Troubleshooting](#6-troubleshooting)
  - [6.1 Container Won't Start](#61-container-wont-start)
  - [6.2 License Server Not Responding](#62-license-server-not-responding)
  - [6.3 Permission Issues](#63-permission-issues)
  - [6.4 Cleaning Up Docker Resources](#64-cleaning-up-docker-resources)
- [7. Project Structure](#7-project-structure)
  - [7.1 Directory Layout](#71-directory-layout)
  - [7.2 Container Internal Structure](#72-container-internal-structure)
- [8. Network Information](#8-network-information)
- [9. License](#9-license)

---

## 1. Overview

### 1.1 About This Project

This project provides a Docker-based deployment for SuperMap BS License Server version 3.1.6. The containerized approach ensures consistent deployment across different environments and simplifies the installation process.

The license server runs inside a Docker container based on Ubuntu 22.04 LTS, exposing the service on port `9183` for client connections.

### 1.2 Key Features

- **Base Image**: Ubuntu 22.04 LTS (Long Term Support)
- **Service Port**: 9183 (TCP)
- **Auto-restart**: Container automatically restarts on failure
- **Resource Management**: Configurable CPU and memory limits
- **Timezone Support**: Pre-configured for Asia/Jakarta timezone
- **Lightweight**: Minimal dependencies installed

---

## 2. Prerequisites

### 2.1 System Requirements

| Resource | Minimum | Recommended |
|----------|---------|-------------|
| CPU | 1 core | 2 cores |
| RAM | 1 GB | 2 GB |
| Disk Space | 500 MB | 1 GB |
| Network | Port 9183 available | Port 9183 available |

### 2.2 Software Requirements

The following software must be installed on the host machine:

| Software | Minimum Version | Purpose |
|----------|-----------------|---------|
| Docker Engine | 20.10+ | Container runtime |
| Docker Compose | 2.0+ | Container orchestration |

Additionally, ensure you have the SuperMap License Server package:
- `supermap-bslicense-server-3.1.6-linux-x64.tar.gz`

### 2.3 Verifying Docker Installation

Run the following commands to verify your Docker installation:

```bash
# Check Docker version
sudo docker --version

# Check Docker Compose version
sudo docker compose version

# Ensure Docker daemon is running
sudo docker info

# Test Docker with hello-world (optional)
sudo docker run hello-world
```

**Expected output example:**
```
Docker version 24.0.7, build afdd53b
Docker Compose version v2.23.0
```

---

## 3. Installation

### 3.1 Quick Start

For experienced Docker users, here is the quick setup:

```bash
# Navigate to project directory
cd supermap-license-server-docker

# Build and start the container
sudo docker compose up -d

# Verify the container is running
sudo docker ps
```

### 3.2 Fresh Installation

Follow these detailed steps for a complete fresh installation.

#### 3.2.1 Prepare the Project Directory

Create and navigate to the project directory:

```bash
# Create project directory
mkdir -p supermap-license-server-docker

# Navigate to the directory
cd supermap-license-server-docker
```

#### 3.2.2 Verify Required Files

Ensure the following files are present in the directory:

| File | Description |
|------|-------------|
| `Dockerfile` | Docker image build instructions |
| `docker-compose.yml` | Docker Compose configuration |
| `supermap-bslicense-server-3.1.6-linux-x64.tar.gz` | License server package |

Verify with:

```bash
# List all files
ls -la

# Expected output should show all three files
```

#### 3.2.3 Build the Docker Image

Build the Docker image with detailed output:

```bash
# Build the image (no cache for fresh build)
sudo docker compose build --no-cache
```

**Note:** The build process may take several minutes depending on your internet connection speed.

#### 3.2.4 Start the Container

Start the container in detached mode:

```bash
# Start the container
sudo docker compose up -d
```

**Expected output:**
```
[+] Running 1/1
 ✔ Container supermap-license-server  Started
```

#### 3.2.5 Verify Installation

Confirm the installation was successful:

```bash
# Check container status
sudo docker ps

# View startup logs
sudo docker logs supermap-license-server

# Verify the port is listening
sudo docker exec supermap-license-server netstat -tlnp | grep 9183
```

**Expected `sudo docker ps` output:**
```
CONTAINER ID   IMAGE                                        STATUS         PORTS
xxxxxxxxxxxx   supermap-license-server-docker-license-server   Up X minutes   0.0.0.0:9183->9183/tcp
```

### 3.3 Rebuilding from Scratch

Use these commands when you need to completely rebuild the container from scratch.

#### 3.3.1 Step-by-Step Rebuild

Follow these steps in order:

**Step 1:** Stop and remove the existing container
```bash
sudo docker compose down
```

**Step 2:** Remove the existing Docker image
```bash
sudo docker rmi supermap-license-server-docker-license-server
```

**Step 3:** Remove dangling images (optional but recommended)
```bash
sudo docker image prune -f
```

**Step 4:** Rebuild the image without cache
```bash
sudo docker compose build --no-cache
```

**Step 5:** Start the new container
```bash
sudo docker compose up -d
```

**Step 6:** Verify the container is running
```bash
sudo docker ps
```

**Step 7:** Check logs for any errors
```bash
sudo docker logs -f supermap-license-server
```

#### 3.3.2 One-Liner Complete Rebuild

Execute all rebuild steps in a single command:

```bash
sudo docker compose down && \
sudo docker rmi supermap-license-server-docker-license-server 2>/dev/null; \
sudo docker image prune -f && \
sudo docker compose build --no-cache && \
sudo docker compose up -d && \
sudo docker logs -f supermap-license-server
```

**Note:** Press `Ctrl+C` to exit the log view after verifying the server started successfully.

---

## 4. Configuration

### 4.1 Environment Variables

The following environment variables can be configured in `docker-compose.yml`:

| Variable | Default Value | Description |
|----------|---------------|-------------|
| `TZ` | `Asia/Jakarta` | Container timezone |

**Example modification:**

```yaml
environment:
  - TZ=Asia/Singapore
```

### 4.2 Resource Limits

Default resource limits are configured in `docker-compose.yml`:

| Resource | Default Limit | Description |
|----------|---------------|-------------|
| CPU | 2 cores | Maximum CPU allocation |
| Memory | 2 GB | Maximum RAM allocation |

**To modify resource limits:**

```yaml
deploy:
  resources:
    limits:
      cpus: '4.0'      # Increase to 4 CPU cores
      memory: 4G       # Increase to 4 GB RAM
```

### 4.3 Port Configuration

The default exposed port is `9183`. To change the host port:

**Syntax:** `HOST_PORT:CONTAINER_PORT`

```yaml
ports:
  - "8080:9183"    # Access via port 8080 on host
```

**Multiple port binding example:**

```yaml
ports:
  - "9183:9183"           # Default
  - "127.0.0.1:9183:9183" # Localhost only
```

### 4.4 Health Check Configuration

Add a health check to monitor container health automatically:

```yaml
services:
  license-server:
    # ... existing configuration ...
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:9183"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 40s
```

| Parameter | Value | Description |
|-----------|-------|-------------|
| `interval` | 30s | Time between health checks |
| `timeout` | 10s | Maximum time for health check response |
| `retries` | 3 | Number of failures before unhealthy status |
| `start_period` | 40s | Grace period for container startup |

---

## 5. Container Management

### 5.1 Basic Operations

| Operation | Command |
|-----------|---------|
| Start container | `sudo docker compose up -d` |
| Stop container | `sudo docker compose down` |
| Restart container | `sudo docker compose restart` |
| Pause container | `sudo docker compose pause` |
| Unpause container | `sudo docker compose unpause` |

### 5.2 Viewing Logs

```bash
# View real-time logs (follow mode)
sudo docker logs -f supermap-license-server

# View last 100 lines
sudo docker logs --tail 100 supermap-license-server

# View logs with timestamps
sudo docker logs -t supermap-license-server

# View logs since specific time
sudo docker logs --since 1h supermap-license-server
```

### 5.3 Accessing Container Shell

```bash
# Access interactive bash shell
sudo docker exec -it supermap-license-server /bin/bash

# Execute single command
sudo docker exec supermap-license-server ls -la /opt/supermap

# Execute command as specific user
sudo docker exec -u root -it supermap-license-server /bin/bash
```

### 5.4 Service Management Inside Container

Once inside the container shell:

```bash
# Navigate to bin directory
cd /opt/supermap/bin

# Stop the license server
./shutdown.sh

# Start the license server
./startup.sh

# Check running processes
ps aux | grep -i supermap

# Check Java processes
ps aux | grep java
```

### 5.5 Monitoring Resources

```bash
# Real-time resource monitoring
sudo docker stats supermap-license-server

# Single snapshot of resources
sudo docker stats supermap-license-server --no-stream

# Detailed container inspection
sudo docker inspect supermap-license-server

# View container processes
sudo docker top supermap-license-server
```

---

## 6. Troubleshooting

### 6.1 Container Won't Start

**Symptom:** Container exits immediately after starting.

**Diagnostic steps:**

```bash
# Check container logs for error messages
sudo docker logs supermap-license-server

# Check if port 9183 is already in use on host
sudo lsof -i :9183

# On Linux, alternative port check
sudo netstat -tlnp | grep 9183

# Verify Docker has sufficient resources
sudo docker system df
```

**Common solutions:**

| Issue | Solution |
|-------|----------|
| Port already in use | Stop the conflicting service or change port |
| Insufficient memory | Increase Docker memory limit |
| Image corrupted | Rebuild image with `--no-cache` |

### 6.2 License Server Not Responding

**Symptom:** Container is running but license server is not accessible.

**Diagnostic steps:**

```bash
# Access the container
sudo docker exec -it supermap-license-server /bin/bash

# Check if Java process is running
ps aux | grep java

# Check if port is listening inside container
netstat -tlnp | grep 9183

# Test local connectivity
curl -v http://localhost:9183
```

**Manual service restart:**

```bash
# Inside container
cd /opt/supermap/bin
./shutdown.sh
./startup.sh
```

### 6.3 Permission Issues

**Symptom:** Scripts fail to execute due to permission denied.

**Solution:**

```bash
# Fix permissions from host
sudo docker exec supermap-license-server chmod +x /opt/supermap/bin/startup.sh
sudo docker exec supermap-license-server chmod +x /opt/supermap/bin/shutdown.sh

# Or inside container
chmod +x /opt/supermap/bin/*.sh
```

### 6.4 Cleaning Up Docker Resources

When disk space is running low or you need a fresh start:

```bash
# Remove all stopped containers
sudo docker container prune

# Remove unused images
sudo docker image prune

# Remove unused images (including tagged)
sudo docker image prune -a

# Remove unused volumes
sudo docker volume prune

# Remove all unused resources (comprehensive cleanup)
sudo docker system prune -a

# Show disk usage by Docker
sudo docker system df -v
```

---

## 7. Project Structure

### 7.1 Directory Layout

```
supermap-license-server-docker/
├── Dockerfile                                      # Docker image definition
├── docker-compose.yml                              # Docker Compose configuration
├── supermap-bslicense-server-3.1.6-linux-x64.tar.gz   # License server package
├── .gitignore                                      # Git ignore rules
└── README.md                                       # This documentation
```

### 7.2 Container Internal Structure

After the image is built, the container internal structure:

```
/opt/supermap/
├── bin/
│   ├── startup.sh          # Service startup script
│   ├── shutdown.sh         # Service shutdown script
│   └── ...                 # Other executable files
├── lib/
│   └── ...                 # Library files (JAR, etc.)
├── conf/                   # Configuration files (if any)
└── logs/                   # Log files (if any)
```

---

## 8. Network Information

| Property | Value |
|----------|-------|
| Container Name | `supermap-license-server` |
| Hostname | `license-server` |
| Exposed Port | `9183` |
| Protocol | TCP |
| Network Mode | Bridge (default) |

**Connecting from other containers:**

```bash
# Use container name as hostname
curl http://supermap-license-server:9183

# Or use the hostname
curl http://license-server:9183
```

**Connecting from host machine:**

```bash
curl http://localhost:9183
```

---

## 9. License

This Docker configuration is provided as-is for deployment purposes.

**Important:** SuperMap License Server is proprietary software owned by **SuperMap Software Co., Ltd.** Ensure you have obtained the appropriate license to use the SuperMap software before deployment.

---

**Document Information:**

| Property | Value |
|----------|-------|
| Created by | SuperMap Indonesia Representative Team |
| Last Updated | February 2025 |
| Version | 1.0 |
