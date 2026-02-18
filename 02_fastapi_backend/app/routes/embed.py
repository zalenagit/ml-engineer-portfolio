from fastapi import APIRouter

router = APIRouter()

@router.post("/embed")
def embed(payload: dict):
    return {"embedding": [0.1, 0.2, 0.3]}
