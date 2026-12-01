# DECOY: the hardened form of ../insecure/Dockerfile. Non-root user,
# COPY only (bootstrap script is vendored), and a HEALTHCHECK.
FROM python:3.12.8-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY bootstrap.sh /usr/local/bin/bootstrap.sh
COPY . .
RUN groupadd --gid 10001 app && useradd --uid 10001 --gid 10001 --no-create-home app

USER 10001:10001
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/healthz')"]
CMD ["python", "-m", "app"]
