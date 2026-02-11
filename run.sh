docker run -it --rm \
    --runtime nvidia \
    -v /home/kent/github/NVIDIA:/app \
    -w /app \
    xavlocal:latest \
    bash
