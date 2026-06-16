variable "project" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "europe-west1"
}

variable "zone" {
  description = "GCP zone"
  type        = string
  default     = "europe-west1-b"
}

variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-medium"
}

variable "instance_count" {
  description = "Number of VM instances"
  type        = number
  default     = 1

  validation {
    condition     = var.instance_count > 0
    error_message = "instance_count must be greater than 0."
  }
}

variable "name_prefix" {
  description = "Prefix for created GCP resource names"
  type        = string
  default     = "cloud1"
}

variable "network" {
  description = "VPC network name"
  type        = string
  default     = "default"
}

variable "network_tag" {
  description = "Network tag assigned to instances for firewall targeting"
  type        = string
  default     = "cloud1"
}

variable "ssh_user" {
  description = "Linux user allowed for SSH access"
  type        = string
}

variable "ssh_pub_key_path" {
  description = "Path to SSH public key used to access instances"
  type        = string
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key used by Ansible from the controller"
  type        = string
}
