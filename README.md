# Nginx Monitoring Stack

My GitLab CI/CD training project. It builds the image, pushes it to the registry, and deploys it to my machine—all fully automated.

# Structure
1. Website: Simple Nginx with a custom configuration and HTML page.
2. Metrics Collection: cAdvisor collects container resource consumption data.
3. Storage: Prometheus fetches data from cAdvisor.
4. Visualization: Grafana with a pre-built dashboard (ID 14282).

# Technical Challenges
When running a project on Ubuntu with kernel 6.14.0, I encountered a problem with cAdvisor,
which couldn't see container names due to cgroup v2—Grafana only showed long IDs (like system.slice/docker-...).
**How I solved it:**
1. Forwarded docker.sock and set its permissions to 666.
2. Made some changes to the dashboard JSON config.
3. Added the command: key to docker-compose.yml.
4. Added various volumes so cadvisor could access containers by name.

# How to Run
1. Ensure Docker and Docker Compose are installed.
2. Clone the repository
3. Start the stack

# CI/CD Pipeline
The project uses two types of GitLab Runners:
1. Docker Executor (tag: docker) 
2. Shell Executor (tag: myshrun)

## Screenshots of the Project

### Dashboard (Grafana)
![Dashboard](./Screenshots/dashboard.png)

### CI/CD Pipeline
![Pipeline](./Screenshots/pipeline.png)

### Prometheus Targets
![Prometheus](./Screenshots/prometheus.png)

### Website Status
![Website](./Screenshots/website.png)