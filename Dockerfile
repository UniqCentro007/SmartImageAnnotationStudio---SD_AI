FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Download SAM checkpoint
RUN wget https://dl.fbaipublicfiles.com/segment_anything/sam_vit_b_01ec64.pth

EXPOSE 8000

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]