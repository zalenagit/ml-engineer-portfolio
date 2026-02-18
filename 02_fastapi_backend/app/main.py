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
