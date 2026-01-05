# mipixi-download-worker

Minimal Docker image for downloading models to RunPod Network Volumes.

## Features

- Ultra-lightweight (~50MB)
- No GPU required - runs on cheapest CPU instances
- Includes: wget, curl, aria2c
- SSH access for remote commands

## Usage

This image is used by mipixi to download models when no GPU pod is running.
It creates a temporary cheap pod, downloads files to the Network Volume, then terminates.

## Docker Hub

```
mipixi/download-worker:latest
```

## Local Build

```bash
docker build -t mipixi/download-worker .
```
