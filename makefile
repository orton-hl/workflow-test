# Makefile

# === CONFIG ===
IMAGE_NAME ?= lambda-container
IMAGE_TAG ?= latest
ECR_REPO_URI ?= <your_account_id>.dkr.ecr.<region>.amazonaws.com/<your_repo>
CONTAINER_NAME ?= lambda-local

# === BUILD ===

build:
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) .

tag:
	docker tag $(IMAGE_NAME):$(IMAGE_TAG) $(ECR_REPO_URI):$(IMAGE_TAG)

push: tag
	@echo "Pushing to ECR: $(ECR_REPO_URI):$(IMAGE_TAG)"
	docker push $(ECR_REPO_URI):$(IMAGE_TAG)

# === LOCAL RUN ===

run:
	docker run -d --rm -p 9000:8080 --name $(CONTAINER_NAME) $(IMAGE_NAME):$(IMAGE_TAG)

invoke:
	curl -XPOST "http://localhost:9000/2015-03-31/functions/function/invocations" \
		-d '{}'

logs:
	docker logs $(CONTAINER_NAME)

stop:
	docker stop $(CONTAINER_NAME)

# === CLEANUP ===

clean:
	docker rmi $(IMAGE_NAME):$(IMAGE_TAG) || true
	docker rmi $(ECR_REPO_URI):$(IMAGE_TAG) || true
