#!/usr/bin/env bash
set -e

# === Configuration ===
DOCKER_USER="yooresh"            # <-- change to your Docker Hub username
IMAGE_NAME="git-awk-grep"        # image/repo name
TAG="v1.0"                     # latest or e.g. v1.0

# === Build image ===
echo "🚧 Building image..."
docker build -t ${IMAGE_NAME}:${TAG} .

# === Tag image for Docker Hub ===
FULL_TAG="${DOCKER_USER}/${IMAGE_NAME}:${TAG}"
docker tag ${IMAGE_NAME}:${TAG} ${FULL_TAG}
echo "🏷️  Tagged as ${FULL_TAG}"

# === Login to Docker Hub ===
if ! docker info | grep -q "${DOCKER_USER}"; then
  echo "🔐 Logging into Docker Hub..."
  docker login
fi

# === Push image ===
echo "🚀 Pushing image to Docker Hub..."
docker push ${FULL_TAG}

echo "🎉 Done! Image pushed to https://hub.docker.com/r/${DOCKER_USER}/${IMAGE_NAME}"
