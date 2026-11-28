resource "aws_security_group" "mysg" {
    for_each = var.ingress_values
    name =  "SG-for-${each.key}"
    ingress {
        from_port = each.value.port_no
        to_port = each.value.port_no
        cidr_blocks = each.value.cidr_blocks
        protocol = "tcp"
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }
    tags = {
        Name = "dynamic ingress"
    }
}


output "sg_info" {
    value = aws_security_group.mysg
}