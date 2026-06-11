from fastapi import FastAPI
from fastapi import UploadFile
from fastapi import File

from app.services.s3_service import (
    upload_file_to_s3
)

app = FastAPI()


@app.post("/upload-invoice")
async def upload(file: UploadFile = File(...)):

    upload_file_to_s3(
        file.file,
        file.filename
    )

    return {
        "message": "uploaded",
        "file": file.filename
    }