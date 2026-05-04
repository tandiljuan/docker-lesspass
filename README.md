## docker-lesspass

Dockerfile to build a minimal python:alpine container image with the official [lesspass](github.com/lesspass/lesspass) CLI.

Usage

1. Build

```
docker build -t docker-lesspass:latest .
```

2. Run (help message)

```
docker run --rm docker-lesspass:latest --help
```

Notes

- Base image: python:alpine
- This image provides the lesspass CLI so you do not need to install Python or dependencies locally.
