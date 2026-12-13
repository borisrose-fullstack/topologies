#!/bin/bash
set -e
TAG="${1:-TP01-v1.0.0}"
git tag "$TAG"
git push origin "refs/tags/$TAG"
echo "🎯 Done"
