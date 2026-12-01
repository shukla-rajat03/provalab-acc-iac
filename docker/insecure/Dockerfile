# PLANTED: runs as root (no USER), fetches a script with ADD from a URL,
# and has no HEALTHCHECK.
FROM python:3.12.8-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
ADD https://example.com/acc/bootstrap.sh /usr/local/bin/bootstrap.sh
COPY . .

EXPOSE 8080
CMD ["python", "-m", "app"]
