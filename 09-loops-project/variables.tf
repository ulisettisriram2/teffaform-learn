variable "environment"{
    default = "dev"
}

variable "project" {
    default = "EcomStore"
}

variable "amiid" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "AMI ID for entire project EC2 machines"
}

variable "domain_name" {
    type = string
    default = "thorams.store"
}

variable  "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Instance type of EC2"

  validation {
    # Returns true if instance_type is one of the items in the list
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be one of t3.small, t3.micro, t3.medium or t3.large."
  }
}

variable "zone_id" {
    default = "Z0126274QL6FM81U4SXX"
}

variable "instances" {
    type = map
    default = {
        mongdb = {
            instance_type = "t3.micro"
            port_no = 27017
        },
        redis = {
            instance_type = "t3.micro"
            port_no = 6379
        },
        frontend = {
            instance_type = "t3.micro"
            port_no = 80
        }
    }
}