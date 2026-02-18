nano setup.sh
#!/bin/bash

echo "Creating ML Engineer Portfolio structure..."

# 1. Create folders
mkdir -p 01_python_basics/scripts
mkdir -p 02_fastapi_backend/app/routes
mkdir -p 02_fastapi_backend/app/utils
mkdir -p 03_ml_models/src
mkdir -p 04_llm_pipelines/prompts
mkdir -p 05_rag_system
mkdir -p 06_docker_deployment
mkdir -p 07_cloud_deployment/aws
mkdir -p 07_cloud_deployment/azure
mkdir -p 08_data_engineering
mkdir -p 09_vector_databases
mkdir -p 10_capstone_ai_agent/app
mkdir -p 10_capstone_ai_agent/docker
mkdir -p 10_capstone_ai_agent/deployment
mkdir -p 10_capstone_ai_agent/monitoring

echo "Folders created."

# 2. Create starter files with boilerplate

## Python Basics
cat << 'EOF' > 01_python_basics/scripts/api_caller.py
import requests

def call_api(url):
    response = requests.get(url)
    return response.json()
EOF

cat << 'EOF' > 01_python_basics/scripts/data_parser.py
def parse_data(data):
    return {k: v for k, v in data.items()}
EOF

cat << 'EOF' > 01_python_basics/scripts/logger.py
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)
EOF

## FastAPI Backend
cat << 'EOF' > 02_fastapi_backend/app/main.py
from fastapi import FastAPI
from routes.predict import router as predict_router
from routes.health import router as health_router
from routes.embed import router as embed_router

app = FastAPI(title="ML Engineer Backend")

app.include_router(health_router)
app.include_router(predict_router)
app.include_router(embed_router)

@app.get("/")
def root():
    return {"message": "ML Engineer Backend Running"}
EOF

cat << 'EOF' > 02_fastapi_backend/app/routes/health.py
from fastapi import APIRouter

router = APIRouter()

@router.get("/health")
def health():
    return {"status": "ok"}
EOF

cat << 'EOF' > 02_fastapi_backend/app/routes/predict.py
from fastapi import APIRouter

router = APIRouter()

@router.post("/predict")
def predict(payload: dict):
    return {"prediction": "example_output"}
EOF

cat << 'EOF' > 02_fastapi_backend/app/routes/embed.py
from fastapi import APIRouter

router = APIRouter()

@router.post("/embed")
def embed(payload: dict):
    return {"embedding": [0.1, 0.2, 0.3]}
EOF

cat << 'EOF' > 02_fastapi_backend/app/utils/logger.py
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("backend")
EOF

cat << 'EOF' > 02_fastapi_backend/app/utils/error_handler.py
def handle_error(e):
    return {"error": str(e)}
EOF

cat << 'EOF' > 02_fastapi_backend/requirements.txt
fastapi
uvicorn
EOF

## ML Models
cat << 'EOF' > 03_ml_models/src/train.py
import torch
from torch import nn, optim

class SimpleClassifier(nn.Module):
    def __init__(self):
        super().__init__()
        self.model = nn.Sequential(
            nn.Linear(784, 128),
            nn.ReLU(),
            nn.Linear(128, 10)
        )

    def forward(self, x):
        return self.model(x)

def train():
    model = SimpleClassifier()
    optimizer = optim.Adam(model.parameters(), lr=1e-3)
    criterion = nn.CrossEntropyLoss()

    print("Training placeholder...")

if __name__ == "__main__":
    train()
EOF

cat << 'EOF' > 03_ml_models/src/inference.py
def inference(model, input_tensor):
    return model(input_tensor)
EOF

## LLM Pipelines
cat << 'EOF' > 04_llm_pipelines/pipeline.py
def llm_pipeline(prompt):
    return f"LLM response to: {prompt}"
EOF

cat << 'EOF' > 04_llm_pipelines/prompts/base_prompt.txt
You are an AI assistant.
EOF

## RAG System
cat << 'EOF' > 05_rag_system/rag_pipeline.py
def rag(query, docs):
    return f"RAG response for: {query}"
EOF

## Docker
cat << 'EOF' > 06_docker_deployment/Dockerfile
FROM python:3.10-slim
WORKDIR /app
COPY . /app
RUN pip install --no-cache-dir -r requirements.txt
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
EOF

## Cloud Deployment
cat << 'EOF' > 07_cloud_deployment/aws/ecs_task.json
{
  "family": "ml-engineer-task"
}
EOF

## Data Engineering
cat << 'EOF' > 08_data_engineering/etl_pipeline.py
def etl():
    print("ETL pipeline placeholder")
EOF

## Vector DB
cat << 'EOF' > 09_vector_databases/pinecone_example.py
def pinecone_demo():
    print("Pinecone example placeholder")
EOF

## Capstone
cat << 'EOF' > 10_capstone_ai_agent/app/main.py
def main():
    print("Capstone AI Agent Running")
EOF

echo "All files created successfully!"
#!/bin/bash

echo "Creating ML Engineer Portfolio structure..."

# 1. Create folders
mkdir -p 01_python_basics/scripts
mkdir -p 02_fastapi_backend/app/routes
mkdir -p 02_fastapi_backend/app/utils
mkdir -p 03_ml_models/src
mkdir -p 04_llm_pipelines/prompts
mkdir -p 05_rag_system
mkdir -p 06_docker_deployment
mkdir -p 07_cloud_deployment/aws
mkdir -p 07_cloud_deployment/azure
mkdir -p 08_data_engineering
mkdir -p 09_vector_databases
mkdir -p 10_capstone_ai_agent/app
mkdir -p 10_capstone_ai_agent/docker
mkdir -p 10_capstone_ai_agent/deployment
mkdir -p 10_capstone_ai_agent/monitoring

echo "Folders created."

# 2. Create starter files with boilerplate

## Python Basics
cat << 'EOF' > 01_python_basics/scripts/api_caller.py
import requests

def call_api(url):
    response = requests.get(url)
    return response.json()
EOF

cat << 'EOF' > 01_python_basics/scripts/data_parser.py
def parse_data(data):
    return {k: v for k, v in data.items()}
EOF

cat << 'EOF' > 01_python_basics/scripts/logger.py
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)
EOF

## FastAPI Backend
cat << 'EOF' > 02_fastapi_backend/app/main.py
from fastapi import FastAPI
from routes.predict import router as predict_router
from routes.health import router as health_router
from routes.embed import router as embed_router

app = FastAPI(title="ML Engineer Backend")

app.include_router(health_router)
app.include_router(predict_router)
app.include_router(embed_router)

@app.get("/")
def root():
    return {"message": "ML Engineer Backend Running"}
EOF

cat << 'EOF' > 02_fastapi_backend/app/routes/health.py
from fastapi import APIRouter

router = APIRouter()

@router.get("/health")
def health():
    return {"status": "ok"}
EOF

cat << 'EOF' > 02_fastapi_backend/app/routes/predict.py
from fastapi import APIRouter

router = APIRouter()

@router.post("/predict")
def predict(payload: dict):
    return {"prediction": "example_output"}
EOF

cat << 'EOF' > 02_fastapi_backend/app/routes/embed.py
from fastapi import APIRouter

router = APIRouter()

@router.post("/embed")
def embed(payload: dict):
    return {"embedding": [0.1, 0.2, 0.3]}
EOF

cat << 'EOF' > 02_fastapi_backend/app/utils/logger.py
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("backend")
EOF

cat << 'EOF' > 02_fastapi_backend/app/utils/error_handler.py
def handle_error(e):
    return {"error": str(e)}
EOF

cat << 'EOF' > 02_fastapi_backend/requirements.txt
fastapi
uvicorn
EOF

## ML Models
cat << 'EOF' > 03_ml_models/src/train.py
import torch
from torch import nn, optim

class SimpleClassifier(nn.Module):
    def __init__(self):
        super().__init__()
        self.model = nn.Sequential(
            nn.Linear(784, 128),
            nn.ReLU(),
            nn.Linear(128, 10)
        )

    def forward(self, x):
        return self.model(x)

def train():
    model = SimpleClassifier()
    optimizer = optim.Adam(model.parameters(), lr=1e-3)
    criterion = nn.CrossEntropyLoss()

    print("Training placeholder...")

if __name__ == "__main__":
    train()
EOF

cat << 'EOF' > 03_ml_models/src/inference.py
def inference(model, input_tensor):
    return model(input_tensor)
EOF

## LLM Pipelines
cat << 'EOF' > 04_llm_pipelines/pipeline.py
def llm_pipeline(prompt):
    return f"LLM response to: {prompt}"
EOF

cat << 'EOF' > 04_llm_pipelines/prompts/base_prompt.txt
You are an AI assistant.
EOF

## RAG System
cat << 'EOF' > 05_rag_system/rag_pipeline.py
def rag(query, docs):
    return f"RAG response for: {query}"
EOF

## Docker
cat << 'EOF' > 06_docker_deployment/Dockerfile
FROM python:3.10-slim
WORKDIR /app
COPY . /app
RUN pip install --no-cache-dir -r requirements.txt
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
EOF

## Cloud Deployment
cat << 'EOF' > 07_cloud_deployment/aws/ecs_task.json
{
  "family": "ml-engineer-task"
}
EOF

## Data Engineering
cat << 'EOF' > 08_data_engineering/etl_pipeline.py
def etl():
    print("ETL pipeline placeholder")
EOF

## Vector DB
cat << 'EOF' > 09_vector_databases/pinecone_example.py
def pinecone_demo():
    print("Pinecone example placeholder")
EOF

## Capstone
cat << 'EOF' > 10_capstone_ai_agent/app/main.py
def main():
    print("Capstone AI Agent Running")
EOF

echo "All files created successfully!"

