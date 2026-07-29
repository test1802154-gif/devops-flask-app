.PHONY: install test run docker-build docker-run docker-stop clean help

# Variables
IMAGE_NAME = devops-flask-app
IMAGE_TAG = latest
CONTAINER_NAME = flask-app

help:
	@echo "Available commands:"
	@echo "  install      - Install dependencies"
	@echo "  test         - Run tests"
	@echo "  run          - Run app locally"
	@echo "  docker-build - Build Docker image"
	@echo "  docker-run   - Run with docker-compose"
	@echo "  docker-stop  - Stop docker-compose"
	@echo "  clean        - Clean up"

install:
	pip install -r requirements.txt

test:
	pytest tests/ -v --tb=short

run:
	python -m app.main

docker-build:
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) .

docker-run:
	docker-compose up -d
	@echo "App running at http://localhost:80"

docker-stop:
	docker-compose down

docker-logs:
	docker-compose logs -f

clean:
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -name "*.pyc" -delete
	docker-compose down --rmi local
