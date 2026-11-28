 resource "aws_instance" "test" {
    #env_count               = length(var.env)
    count         = length(var.instances)
    ami           = var.amiid
    instance_type = var.env == "prod" ? "t3.medium" : "t3.micro"
    tags = {
         Name = "${var.project}-${var.env}-${var.instances[count.index]}"
  }   
} 

# resource "aws_instance" "test2" {
#     count         = index(var.instances, "nginx") != -1 ? 0 : 1
#     ami           = var.amiid
#     instance_type = var.env == "prod" ? "t3.medium" : "t3.micro"
#     tags = {
#          Name = "${var.project}-${var.env}-${var.instances[count.index]}-${count.index}"
#   }
  
# }