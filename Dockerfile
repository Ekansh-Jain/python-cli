FROM python:3.12-slim AS base-image
WORKDIR /app
COPY requirements.txt .
RUN python -m pip install -t /install -r requirements.txt

FROM gcr.io/distroless/python3-debian12
WORKDIR /app
COPY --from=base-image /install /install 
COPY app.py .
ENV PYTHONPATH="/install"
ENTRYPOINT ["python", "app.py"]



