FROM python:3.12-slim AS base-image
WORKDIR /app
COPY requirements.txt .
RUN --mount=type=cache,target=/root/.cache/pip python -m pip install -t /install -r requirements.txt 

FROM gcr.io/distroless/python3-debian13
USER 65532:65532
WORKDIR /app
COPY --chown=65532:65532 --from=base-image /install /install
COPY --chown=65532:65532 app.py .
ENV PYTHONPATH="/install"
HEALTHCHECK CMD ["python", "app.py", "--target", "https://httpbin.org/get"]
ENTRYPOINT ["python", "app.py"]



