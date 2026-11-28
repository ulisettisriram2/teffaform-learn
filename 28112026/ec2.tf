resource "aws_instance" "ec2" {
  count         = length(var.instances)
    ami           = var.amiid
    instance_type = var.env == "prod" ? "t3.medium" : "t3.micro"
    vpc_security_group_ids = [aws_security_group.sg[count.index].id]
    tags = {
         Name = "${var.project}-${var.env}-${var.instances[count.index]}"
    }
}

resource "aws_security_group" "sg" {
  count = length(var.instances)
  name        = "${var.project}-${var.env}-${var.instances[count.index]}-sg"
  description = "Security group for ${var.project} in ${var.env} environment for ${var.instances[count.index]} instance"

  ingress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "${var.project}-${var.env}-${var.instances[count.index]}-sg"
  }
}

