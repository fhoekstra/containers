target "docker-metadata-action" {}

variable "APP" {
  default = "out-of-your-element"
}

variable "VERSION" {
  // renovate: datasource=git-tags depName=https://git.shork.ch/mirrors/out-of-your-element
  default = "v3.8.3"
}

variable "SOURCE" {
  default = "https://git.shork.ch/mirrors/out-of-your-element"
}

variable "REGISTRY" {
  default = "registry.kubes.cloud/fhoekstra"
}

variable "GIT_SHA" {
  default = "dev"
}

group "default" {
  targets = ["image-local"]
}

target "image" {
  dockerfile = "Containerfile"
  inherits = ["docker-metadata-action"]
  args = {
    VERSION = "${VERSION}"
  }
  labels = {
    "org.opencontainers.image.source" = "${SOURCE}"
  }
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
  tags = ["${APP}:${VERSION}"]
}

target "image-all" {
  inherits = ["image"]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
  tags = [
    "${REGISTRY}/${APP}:rolling",
    "${REGISTRY}/${APP}:${substr(VERSION, 0, 7)}",
    "${REGISTRY}/${APP}:${substr(VERSION, 0, 7)}-${substr(GIT_SHA, 0, 7)}"
  ]
}
