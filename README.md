# Hello World Node.js App - Containerization, NGINX, and AWS Load Balancer

## Part 1: Docker Containerization

### Build and Run Locally

1. Build the Docker image:
   ```sh
   docker build -t yusuf147/hello-world-node-app .
   ```
2. Run the container:
   ```sh
   docker run -p 80:80 yusuf147/hello-world-node-app
   ```
3. Visit [http://localhost/](http://localhost/) to see "Hello, World!"

### Push to Docker Hub
1. Log in to Docker Hub:
   ```sh
   docker login
   ```
2. Push the image:
   ```sh
   docker push yusuf147/hello-world-node-app
   ```

---

## Part 2: NGINX as a Reverse Proxy

### Run with Docker Compose
1. Edit `docker-compose.yml` and `nginx.conf` as needed (add more app containers for load balancing).
2. Start all services:
   ```sh
   docker-compose up --build
   ```
3. Visit [http://localhost/](http://localhost/) to test NGINX reverse proxy.

---

## Part 3: AWS Load Balancer Configuration

### EC2 Setup
1. Launch 2+ EC2 instances (Amazon Linux 2 or Ubuntu).
2. Install Docker:
   - **Amazon Linux 2:**
     ```sh
     sudo yum update -y
     sudo amazon-linux-extras install docker
     sudo service docker start
     sudo usermod -a -G docker ec2-user
     # Log out and back in for group change
     ```
   - **Ubuntu:**
     ```sh
     sudo apt update
     sudo apt install docker.io -y
     sudo systemctl start docker
     sudo usermod -aG docker ubuntu
     ```
3. On each EC2, run:
   ```sh
   docker login
   docker pull yusuf147/hello-world-node-app
   docker run -d -p 80:80 yusuf147/hello-world-node-app
   ```

### ALB Setup
1. Go to AWS EC2 > Load Balancers > Create Application Load Balancer.
2. Listener: HTTP (port 80)
3. Register your EC2 instances in the target group.
4. Set health check path to `/`.
5. Test by visiting the ALB DNS name.

---

## Bonus: CI/CD Pipeline (GitHub Actions)

1. Add `.github/workflows/docker-deploy.yml` (see project for example).
2. Set GitHub secrets for Docker Hub and EC2 SSH.
3. On push to `main`, the pipeline will build, push, and deploy the Docker image.

---

## External Requirements
- Docker Hub account
- AWS account (EC2, ALB)
- GitHub account
- Docker Desktop, Git, AWS CLI (optional)

---

## Screenshots & Documentation
- Add screenshots of Docker Hub, AWS ALB, EC2, and GitHub Actions.
- Document any issues and solutions.
- Record a video tutorial narrating each step.

---

## Contact
For any issues, contact: your-email@example.com
