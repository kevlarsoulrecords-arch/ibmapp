# small, fast base image
FROM python:3.11-slim

# prevent .pyc and ensure unbuffered logs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# workdir
WORKDIR /app

# install deps first (better layer cache)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# copy app code
COPY demo.py .

# expose Gradio port
EXPOSE 7860

# run app
CMD ["python", "demo.py"]
