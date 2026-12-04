resource "aws_instance" "ec2" {
  for_each = var.instances
  ami           = var.amiid
  instance_type = var.env == "prod" ? "t3.medium" : "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg[each.key].id]

     tags = {
          Name = "${var.project}-${var.env}-${each.key}"
     }
}

resource "aws_security_group" "sg" {
  for_each = var.instances
  name        = "${var.project}-${var.env}-${each.key}-sg"
  description = "Security group for ${var.project} in ${var.env} environment for ${each.key} instance"

  ingress {
    from_port   = each.value.from_port
    to_port     = each.value.to_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
    egress {
        from_port   = each.value.from_port 
        to_port     = each.value.to_port
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "${var.project}-${var.env}-${each.key}-sg"
    }
}
