import os
import socket
from fastapi import FastAPI

app = FastAPI(title="DevOps Portfolio API")

@app.get("/health")
def health_check():
    return {"status": "healthy"}

@app.get("/info")
def info():
    return {
        "app_version": os.getenv("APP_VERSION", "1.0.0"),
        "environment": os.getenv("APP_ENV", "local"),
        "container_hostname": socket.gethostname()
    }