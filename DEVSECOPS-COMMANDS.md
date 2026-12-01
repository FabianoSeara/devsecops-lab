# 🔐 DevSecOps Commands

My personal cheat sheet of the commands used in the DevSecOps lab.

---

# 🐧 1. Linux / Terminal

## `pwd`

Shows the current directory.

```bash
pwd
```

## `ls`

Lists files and folders.

```bash
ls
```

## `ls -la`

Lists files, including hidden ones, with details.

```bash
ls -la
```

## `cd`

Enters a folder.

```bash
cd devsecops-lab
```

## `cd ..`

Goes back one folder.

```bash
cd ..
```

## `mkdir`

Creates a folder.

```bash
mkdir folder-name
```

## `touch`

Creates an empty file.

```bash
touch file.txt
```

## `cat`

Shows the contents of a file.

```bash
cat README.md
```

## `nano`

Opens a file for editing.

```bash
nano README.md
```

## `echo`

Writes text to the terminal or to a file.

```bash
echo "My DevSecOps lab"
```

## `grep`

Searches for text inside files.

```bash
grep "SAST" README.md
```

## `chmod`

Changes the permissions of a file or folder.

```bash
chmod 600 file.txt
```

## `ps`

Shows running processes.

```bash
ps
```

## `sleep`

Makes the terminal wait for a given amount of time.

```bash
sleep 5
```

## `kill`

Terminates a process.

```bash
kill PID
```

---

# 🌿 2. Git

## `git init`

Initializes a Git repository.

```bash
git init
```

## `git status`

Shows the current state of the repository.

```bash
git status
```

## `git add`

Stages files for the next commit.

```bash
git add file.txt
```

## `git add .`

Stages all changes.

```bash
git add .
```

## `git commit`

Creates a commit with the staged changes.

```bash
git commit -m "My change"
```

## `git log --oneline`

Shows a compact commit history.

```bash
git log --oneline
```

## `git branch`

Lists existing branches.

```bash
git branch
```

## `git switch -c`

Creates a new branch and switches to it.

```bash
git switch -c security
```

## `git switch`

Switches branches.

```bash
git switch main
```

## `git branch -m`

Renames the current branch.

```bash
git branch -m main
```

## `git push`

Sends commits to GitHub.

```bash
git push origin main
```

## `git pull`

Downloads changes from GitHub.

```bash
git pull origin main
```

## `git clone`

Clones an existing repository.

```bash
git clone REPOSITORY_URL
```

---

# 🔄 3. GitHub Actions

The lab workflow lives in:

```text
.github/workflows/ci.yml
```

### Running the pipeline

The pipeline runs automatically when we do:

```bash
git push origin main
```

### Checking the pipeline

On GitHub:

```text
Actions → CI
```

---

# 🕵️ 4. Gitleaks

Scans the code for possible exposed secrets.

```bash
gitleaks detect
```

Scan including the full Git history:

```bash
gitleaks detect --source . --log-opts="--all"
```

---

# 🔎 5. Semgrep / SAST

Checks the code for vulnerabilities.

```bash
semgrep --version
```

Run an automatic scan:

```bash
semgrep --config=auto .
```

Expected result when no issues are found:

```text
Findings: 0
```

---

# 📌 Key rule

Before committing:

```bash
git status
```

Then:

```bash
git add .
```

Then:

```bash
git commit -m "Description of the change"
```

And finally:

```bash
git push origin main
```

---

# 🐳 6. Docker

## `docker --version`

Shows the installed Docker version.

```bash
docker --version
```

## `sudo systemctl status docker`

Checks whether the Docker service is running.

```bash
sudo systemctl status docker
```

## `sudo usermod -aG docker $USER`

Adds the user to the docker group.

```bash
sudo usermod -aG docker $USER
```

## `groups`

Shows the groups the user belongs to.

```bash
groups
```

## `docker run hello-world`

Downloads the `hello-world` image and creates a container to test Docker.

```bash
docker run hello-world
```

## `docker build`

Builds a Docker image using the Dockerfile in the current directory.

```bash
docker build -t devsecops-lab .
```

## `docker run`

Creates and runs a container from an image.

```bash
docker run devsecops-lab
```

## `docker images`

Shows the Docker images available on the machine.

```bash
docker images
```

## `docker ps`

Shows running containers.

```bash
docker ps
```

## `docker ps -a`

Shows all containers, including stopped ones.

```bash
docker ps -a
```

## `docker run -it`

Creates an interactive container and opens a terminal inside it.

```bash
docker run -it ubuntu:24.04 bash
```

## `whoami`

Shows the current user inside the container.

```bash
whoami
```

## `hostname`

Shows the container's name or ID.

```bash
hostname
```

## `pwd`

Shows the current directory.

```bash
pwd
```

## `ls`

Lists files and directories.

```bash
ls
```

## `cat /etc/os-release`

Shows information about the container's operating system.

```bash
cat /etc/os-release
```

## `exit`

Exits the container.

```bash
exit
```

## `docker run --name`

Creates a container with a user-defined name.

```bash
docker run -it --name lab-ubuntu ubuntu:24.04 bash
```

## `docker start`

Starts a container that was already created.

```bash
docker start lab-ubuntu
```

## `docker exec`

Opens a terminal inside a container that is already running.

```bash
docker exec -it lab-ubuntu bash
```

## `docker stop`

Stops a running container.

```bash
docker stop lab-ubuntu
```

## `docker rm`

Removes a container.

```bash
docker rm NAME_OR_ID
```

## `docker rmi`

Removes a Docker image.

```bash
docker rmi NAME_OR_ID
```

## `docker build -t devsecops-lab .`

Builds a Docker image using the Dockerfile in the current directory.

```bash
docker build -t devsecops-lab .
```

## `docker run devsecops-lab`

Creates and runs a container from the devsecops-lab image.

```bash
docker run devsecops-lab
```

## `.dockerignore`

Defines files and folders that should not be sent to the Docker build context.

Example:

```text
.venv
.git
.github
```

## `docker history`

Shows the history and layers of a Docker image.

```bash
docker history devsecops-lab
```

### Docker cache

When a Dockerfile step hasn't changed, Docker can reuse the layer it already built.
During the lab, the build output showed:

```text
Using cache
```

This avoids unnecessary rebuilds and makes builds faster and more efficient.

---

# 🐍 7. Python + Docker

### Create the Python app

```bash
nano app.py
```

Run the app directly on Linux:

```bash
python3 app.py
```

### Dockerfile with Python

```dockerfile
FROM ubuntu:24.04

RUN apt-get update && apt-get install -y python3

COPY app.py /app.py

CMD ["python3", "/app.py"]
```

### Build the image

```bash
docker build -t devsecops-python .
```

### Run the container

```bash
docker run devsecops-python
```

### Flow

```text
Python
  ↓
Dockerfile
  ↓
docker build
  ↓
Image
  ↓
docker run
  ↓
Container
  ↓
Python application
```

### ⚠️ Important difference

`docker rm` → removes a **CONTAINER**.

`docker rmi` → removes an **IMAGE**.

### 🧠 Docker concepts

**Image** → template used to create containers.

**Container** → instance created from an image.

**`docker run`** → creates and starts a new container.

**`docker start`** → starts an existing container.

**`docker exec`** → runs commands inside a container that is already running.

**`docker stop`** → stops a container.

**`docker rm`** → removes a stopped container.

**`docker rmi`** → removes an image.

**`Exited (0)`** → the container finished normally, without errors.

### Basic Docker lifecycle

```text
Image
  ↓
docker run
  ↓
Container
  ↓
docker exec
  ↓
docker stop
  ↓
docker rm
```

## `docker image inspect`

Shows detailed information about a Docker image.

```bash
docker image inspect devsecops-lab
```

Main fields observed:

- **Architecture** → the image's architecture.
- **Os** → operating system.
- **RepoTags** → image name and tag.
- **Cmd** → command run when the container starts.
- **Parent** → image used as the base.
- **Layers** → layers that make up the image.
- **Size** → image size.

### Docker Scout recommendations

Checks whether there is a newer version or an alternative base image that could reduce vulnerabilities.
In our lab, Scout reported that `ubuntu:24.04` was up to date and that there were no recommended alternative tags.

---

# 🛡️ 8. DAST / OWASP ZAP

## Concept

DAST (Dynamic Application Security Testing) analyzes an application while it is running.

In the lab, we used OWASP ZAP to run a dynamic analysis of the Flask application running inside a Docker container.

## Check the OWASP ZAP version

```bash
docker run --rm ghcr.io/zaproxy/zaproxy:stable zap.sh -version
```
