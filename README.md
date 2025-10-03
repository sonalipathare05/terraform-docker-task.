Objective

Provision a local Docker container using Terraform, demonstrating Infrastructure as Code (IaC) principles.

Tools Used

Terraform

Docker

Steps Performed

Created Terraform Configuration (main.tf)

Added Docker provider.

Pulled the HTTPD Docker image.

Created a Docker container exposing port 8080.

Initialized Terraform

Command:

terraform init


Downloaded the Docker provider and prepared the workspace.

Planned Infrastructure

Command:

terraform plan


Verified what resources Terraform would create.

Applied Infrastructure

Command:

terraform apply


Typed yes to confirm.

Terraform pulled the Docker image and started the container.

Verified Container

Command:

docker ps


Confirmed container my-httpd is running.

Tested in browser: http://localhost:8080 → Apache default page.

Checked Terraform State

Command:

terraform state list


Listed resources managed by Terraform.

Destroyed Infrastructure

Command:

terraform destroy


Typed yes to remove resources.

Cleaned up Docker environment.

Outcome

Successfully provisioned a Docker container using Terraform.

Learned IaC concepts and how Terraform manages resources.

Gained hands-on experience with Terraform provider, plan, apply, state, and destroy commands.



Ensure Docker is running locally before executing Terraform commands.

For Windows, the Docker provider host should be set to:

host = "npipe:////./pipe/docker_engine"