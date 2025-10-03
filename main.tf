terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}


# Pull HTTPD image
resource "docker_image" "httpd_image" {
  name = "httpd:latest"
}

# Create container
resource "docker_container" "httpd_container" {
  name  = "my-httpd"
  image = docker_image.httpd_image.name

  ports {
    internal = 80
    external = 8080
  }
}
