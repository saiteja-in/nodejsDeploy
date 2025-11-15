# Node.js Backend Service with Docker & Kubernetes

A complete Node.js backend service with MongoDB, containerized with Docker, orchestrated with Kubernetes, and automated CI/CD using GitHub Actions.

## 🚀 Features

- **RESTful API** with Express.js
- **CRUD Operations** for User management
- **MongoDB** database integration
- **Docker** containerization
- **Kubernetes** orchestration
- **GitHub Actions** CI/CD pipeline
- Health check endpoints
- Error handling and validation

## 📋 Prerequisites

- Node.js 18+ 
- Docker and Docker Compose
- Kubernetes cluster (Minikube, Kind, or cloud provider)
- kubectl configured
- MongoDB (or use the provided Docker Compose setup)

## 🏗️ Project Structure

```
nodeDeploy/
├── index.js                 # Main application file
├── package.json             # Node.js dependencies
├── Dockerfile              # Docker image configuration
├── docker-compose.yml      # Local development setup
├── .dockerignore          # Docker ignore file
├── .gitignore             # Git ignore file
├── k8s/                   # Kubernetes manifests
│   ├── namespace.yaml
│   ├── configmap.yaml
│   ├── mongodb-deployment.yaml
│   └── app-deployment.yaml
├── .github/
│   └── workflows/
│       └── ci-cd.yml      # CI/CD pipeline
└── README.md
```

## 🚀 Quick Start

### Local Development

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd nodeDeploy
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   Create a `.env` file:
   ```env
   PORT=3000
   MONGODB_URI=mongodb://localhost:27017/nodedeploy
   ```

4. **Start MongoDB** (if not using Docker Compose)
   ```bash
   # Using Docker
   docker run -d -p 27017:27017 --name mongodb mongo:7.0
   ```

5. **Run the application**
   ```bash
   npm start
   ```

   The server will start on `http://localhost:3000`

### Using Docker Compose

1. **Build and start all services**
   ```bash
   docker-compose up -d
   ```

2. **View logs**
   ```bash
   docker-compose logs -f
   ```

3. **Stop services**
   ```bash
   docker-compose down
   ```

## 📡 API Endpoints

### Health Check
- **GET** `/health` - Check service health

### User Operations

- **POST** `/api/users` - Create a new user
  ```json
  {
    "name": "John Doe",
    "email": "john@example.com",
    "age": 30
  }
  ```

- **GET** `/api/users` - Get all users

- **GET** `/api/users/:id` - Get user by ID

- **PUT** `/api/users/:id` - Update user
  ```json
  {
    "name": "Jane Doe",
    "email": "jane@example.com",
    "age": 25
  }
  ```

- **DELETE** `/api/users/:id` - Delete user

## 🐳 Docker

### Build Docker Image

```bash
docker build -t nodejs-app:latest .
```

### Run Docker Container

```bash
docker run -d -p 3000:3000 \
  -e MONGODB_URI=mongodb://host.docker.internal:27017/nodedeploy \
  --name nodejs-app \
  nodejs-app:latest
```

## ☸️ Kubernetes Deployment

### Prerequisites
- Kubernetes cluster running
- kubectl configured

### Deploy to Kubernetes

1. **Apply all manifests**
   ```bash
   kubectl apply -f k8s/namespace.yaml
   kubectl apply -f k8s/configmap.yaml
   kubectl apply -f k8s/mongodb-deployment.yaml
   kubectl apply -f k8s/app-deployment.yaml
   ```

2. **Check deployment status**
   ```bash
   kubectl get pods
   kubectl get services
   kubectl get deployments
   ```

3. **View logs**
   ```bash
   kubectl logs -f deployment/nodejs-app
   kubectl logs -f deployment/mongodb
   ```

4. **Access the service**
   ```bash
   # Get service URL
   kubectl get service nodejs-app-service
   
   # Port forward (if using ClusterIP)
   kubectl port-forward service/nodejs-app-service 3000:80
   ```

5. **Scale the application**
   ```bash
   kubectl scale deployment nodejs-app --replicas=3
   ```

6. **Delete deployment**
   ```bash
   kubectl delete -f k8s/
   ```

### Using Minikube

```bash
# Start Minikube
minikube start

# Enable ingress (optional)
minikube addons enable ingress

# Deploy
kubectl apply -f k8s/

# Get service URL
minikube service nodejs-app-service
```

## 🔄 CI/CD Pipeline

The GitHub Actions workflow (`/.github/workflows/ci-cd.yml`) automates:

1. **Build & Test**: Installs dependencies, builds Docker image, runs tests
2. **Build & Push**: Builds and pushes Docker image to GitHub Container Registry
3. **Deploy**: Deploys to Kubernetes cluster

### Setup CI/CD

1. **Add GitHub Secrets**:
   - `KUBECONFIG`: Base64 encoded kubeconfig file
     ```bash
     cat ~/.kube/config | base64
     ```

2. **Update workflow** (if needed):
   - Modify image registry in `.github/workflows/ci-cd.yml`
   - Update Kubernetes namespace if different

3. **Push to main/master branch**:
   ```bash
   git push origin main
   ```

The pipeline will automatically:
- Build and test on every push/PR
- Build and push Docker image on push to main
- Deploy to Kubernetes on push to main

## 🧪 Testing the API

### Using cURL

```bash
# Health check
curl http://localhost:3000/health

# Create user
curl -X POST http://localhost:3000/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","age":30}'

# Get all users
curl http://localhost:3000/api/users

# Get user by ID
curl http://localhost:3000/api/users/<user-id>

# Update user
curl -X PUT http://localhost:3000/api/users/<user-id> \
  -H "Content-Type: application/json" \
  -d '{"name":"Jane Doe","age":25}'

# Delete user
curl -X DELETE http://localhost:3000/api/users/<user-id>
```

### Using Postman

Import the following collection or create requests manually:

- **POST** `http://localhost:3000/api/users`
- **GET** `http://localhost:3000/api/users`
- **GET** `http://localhost:3000/api/users/:id`
- **PUT** `http://localhost:3000/api/users/:id`
- **DELETE** `http://localhost:3000/api/users/:id`

## 🔧 Configuration

### Environment Variables

- `PORT`: Server port (default: 3000)
- `MONGODB_URI`: MongoDB connection string

### Kubernetes ConfigMap

Update `k8s/configmap.yaml` to modify application configuration.

## 📝 Notes

- The application uses MongoDB for data persistence
- Health checks are configured for Kubernetes liveness and readiness probes
- Docker image uses Node.js 18 Alpine for smaller image size
- Kubernetes deployment includes resource limits and requests
- MongoDB data is persisted using PersistentVolumeClaim

## 🐛 Troubleshooting

### MongoDB Connection Issues

```bash
# Check MongoDB is running
docker ps | grep mongo

# Check MongoDB logs
docker logs mongodb

# In Kubernetes
kubectl logs deployment/mongodb
```

### Application Issues

```bash
# Check application logs
docker logs nodejs-app

# In Kubernetes
kubectl logs deployment/nodejs-app

# Check pod status
kubectl describe pod <pod-name>
```

### Port Conflicts

If port 3000 is already in use:
```bash
# Change PORT in .env or docker-compose.yml
PORT=3001
```

## 📄 License

ISC

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📧 Support

For issues and questions, please open an issue on GitHub.

