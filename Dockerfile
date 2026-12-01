FROM python:3.12-slim AS base-image
WORKDIR /app
COPY requirements.txt .
RUN --mount=type=cache,target=/root/.cache/pip python -m pip install -t /install -r requirements.txt 

FROM gcr.io/distroless/python3-debian12
USER 65532:65532
WORKDIR /app
COPY --chown=65532:65532 --from=base-image /install /install
COPY app.py .
ENV PYTHONPATH="/install"
ENTRYPOINT ["python", "app.py"]



