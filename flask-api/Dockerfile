FROM python:3.9-slim

WORKDIR /app
COPY flask_app.py .

RUN pip install flask

CMD ["python", "flask_app.py"]
