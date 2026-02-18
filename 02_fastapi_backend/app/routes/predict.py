from fastapi import APIRouter

router = APIRouter()

@router.post("/predict")
def predict(payload: dict):
    return {"prediction": "example_output"}
