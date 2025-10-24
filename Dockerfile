FROM python:3.11-slim
WORKDIR /app
COPY src/ .
CMD ["python3", "-c", "from app import add; print(add(2,3))"]
