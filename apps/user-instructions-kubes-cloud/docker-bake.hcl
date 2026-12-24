target "docker-metadata-action" {}

variable "APP" {
  default = "user-instructions-kubes-cloud"
}

variable "SOURCE" {
  default = "https://git.kubes.cloud/fhoekstra/containers"
}

variable "REGISTRY" {
  default = "registry.kubes.cloud/fhoekstra"
}

variable "GIT_SHA" {
  default = "dev"
}

variable "BUILD_DATE" {
  default = "dev"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  dockerfile = "Containerfile"
  inherits = ["docker-metadata-action"]
  labels = {
    "org.opencontainers.image.source" = "${SOURCE}"
  }
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
  tags = ["${APP}:${BUILD_DATE}"]
}

target "image-all" {
  inherits = ["image"]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
  tags = [
    "${REGISTRY}/${APP}:rolling",
    "${REGISTRY}/${APP}:latest",
    "${REGISTRY}/${APP}:${BUILD_DATE}",
    "${REGISTRY}/${APP}:${BUILD_DATE}-${substr(GIT_SHA, 0, 7)}"
  ]
}
