import os
from pathlib import Path

import yaml

registry = os.environ["ECR_REGISTRY"]
project = os.environ["PROJECT_NAME"]
tag = os.environ["IMAGE_TAG"]

services = [
    "frontend",
    "user-service",
    "task-service"
]

for service in services:

    manifest = Path(
        f"kubernetes/{service}/deployment.yaml"
    )

    with manifest.open("r") as file:
        deployment = yaml.safe_load(file)

    containers = deployment["spec"]["template"]["spec"]["containers"]

    new_image = f"{registry}/{project}/{service}:{tag}"

    updated = False

    for container in containers:

        if container["name"] == service:

            old_image = container["image"]

            container["image"] = new_image

            print(f"Service: {service}")
            print(f"Old image: {old_image}")
            print(f"New image: {new_image}")

            updated = True

    if not updated:
        raise RuntimeError(
            f"Container not found: {service}"
        )

    with manifest.open("w") as file:
        yaml.safe_dump(
            deployment,
            file,
            sort_keys=False
        )

print("All deployment images updated successfully")