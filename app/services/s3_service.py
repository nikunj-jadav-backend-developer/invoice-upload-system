import boto3

from app.config import (
    BUCKET_NAME
)   
s3 = boto3.client('s3')

def upload_file_to_s3(file, filename):
    try:
        s3.upload_fileobj(file, BUCKET_NAME, filename)
        return True
    except Exception as e:
        print(f"Error uploading file to S3: {e}")
        return False