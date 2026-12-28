# The recipe for the image: the app with its exact Python and libraries, in one package.

# Start from a small Linux that already has Python 3.12.
# It comes from Docker Hub: GitHub's own runners have no download limit there.
FROM python:3.12-slim

WORKDIR /srv

# Libraries first. Docker reuses this step until requirements.txt changes, so rebuilds are fast.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Then the code.
COPY app.py .

# The build is told which commit it is. The app shows it at /health.
ARG GIT_SHA=unknown
ENV GIT_SHA=$GIT_SHA

# Not root: if someone breaks into the app, they are not the administrator inside the container.
USER 10001

EXPOSE 8080
# 0.0.0.0 means "answer calls from outside too". 127.0.0.1 would answer only inside the container.
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8080"]
