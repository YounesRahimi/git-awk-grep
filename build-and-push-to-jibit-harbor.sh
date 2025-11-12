#!/usr/bin/env bash
set -e

# === Configuration ===
IMAGE_NAME="harbor.jibit.cloud/server/git-awk-grep" # image/repo name
TAG="v1.0"                     # latest or e.g. v1.0

# === Build image ===
echo "🚧 Building image..."
docker build -t ${IMAGE_NAME}:${TAG} .

# === Push image ===
echo "Pushing image $IMAGE_NAME:$TAG"
docker push $IMAGE_NAME:$TAG

echo "🎉 Done! Image pushed to harbor.jibit.cloud/server/git-awk-grep"
