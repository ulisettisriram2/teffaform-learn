variable "amiid" {
  type = string
  default = "ami-0055977a6e828a4f4"
}

variable "instancetype" {
  type = string
  default = "t3.micro"
  #var.env == "prod" ? "t3.medium" : "t3.micro"
}

variable "tags" {
  type = list
  default = [
    "Name = TestInstance"
  ]
}

variable "env" {
  #type = list
  default = "dev"
  #["test", "dev", "pre-prod", "prod"]
}

variable "instances" {
  type = list
  default = ["mysql", "nginx", "redis", "mongodb"]
}

variable "project" {
  type = string
  default = "mystore"
}