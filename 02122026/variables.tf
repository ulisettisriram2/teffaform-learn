variable "amiid" {
  default = "ami-0055977a6e828a4f4"
}

variable "env" {
  default =  "dev" 
}

variable "instances" {
  #type = map
  default = {   
    mysql = {
      from_port = 3306
      to_port = 3306
      #name = "mysql"
    },
    nginx = {
      from_port = 80
      to_port = 80
      #name = "nginx"
    },
    redis = {
      from_port = 6379
      to_port = 6379
      #name = "redis"  
    },
    mongodb = {
      from_port = 27017
      to_port = 27017
      #name = "mongodb"  
    }
    frontend = {
      from_port = 27017
      to_port = 27017
      #name = "frontend"  
    }
  }
}

variable "project" {
  default = "ONLINE-COMPUTER-STORE"
}


variable "zone_id" {
  default = "Z09481783NMT370E5PBK0"
}

variable "domain_name" {
  default = "thorams.store"
}