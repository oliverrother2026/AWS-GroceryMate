# Stage 1: Build React frontend
FROM node:22-bookworm-slim AS frontend-build

WORKDIR /frontend
COPY frontend/package*.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

# Stage 2: Python backend
FROM python:3.11-slim

# Install available operating system security updates
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY backend/requirements.txt /app/backend/requirements.txt
RUN pip install --no-cache-dir -r /app/backend/requirements.txt

COPY backend/ /app/backend/
COPY --from=frontend-build /frontend/build/ /app/frontend/build/

WORKDIR /app/backend

ENV DEPLOYMENT_ENV=docker
ENV PYTHONUNBUFFERED=1

# Run application as non-root user
RUN groupadd --gid 10001 grocerymate \
    && useradd --uid 10001 --gid 10001 --no-create-home --shell /usr/sbin/nologin grocerymate \
    && mkdir -p /app/backend/avatar \
    && chown -R grocerymate:grocerymate /app/backend/avatar

USER grocerymate

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "run:app"]
