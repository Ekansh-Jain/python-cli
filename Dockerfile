FROM python:3.12-slim
WORKDIR /python-app
COPY requirements.txt .
RUN python -m pip install -r requirements.txt
COPY app.py .
ENTRYPOINT ["python", "app.py"]



