FROM python:3.12-alpine

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py test_app.py ./

RUN adduser -D appuser && chown -R appuser /app
USER appuser

CMD ["python", "app.py"]