variable "amiid" {
  default = "ami-0055977a6e828a4f4"
}

variable "env" {
  default =  "dev" 
}

variable "instances" {
  default = ["mysql", "nginx", "redis", "mongodb"]
}

variable "project" {
  default = "ONLINE-COMPUTER-STORE"
}

variable "from_port" {
  default = 0
}

variable "to_port" {
  default = 0
}

variable "zone_id" {
  default = "Z0126274QL6FM81U4SXX"
}

variable "domain_name" {
  default = "thorams.store"
}