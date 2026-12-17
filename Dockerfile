FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && useradd -r -u 10001 appuser
COPY hybrid_retrieval/ hybrid_retrieval/
USER 10001
EXPOSE 8000
CMD ["uvicorn", "hybrid_retrieval.api:app", "--host", "0.0.0.0", "--port", "8000"]
