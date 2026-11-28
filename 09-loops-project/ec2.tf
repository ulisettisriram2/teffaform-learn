resource "aws_instance" "testing" {
    for_each = var.instances
    instance_type = each.value.instance_type
    ami = var.amiid
    vpc_security_group_ids = [
        aws_security_group.common.id,
        aws_security_group.sg_type[each.key].id
    ]
    tags = {
        Name = "${var.project}-${var.environment}-${each.key}"
    }
}

resource "aws_security_group" "common" {
    name = "${var.project}-${var.environment}-common-SG"
    description = "SG for each instances SG will be created"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "${var.project}-$(var.environment)-common-SG"
    }
}

resource "aws_security_group" "sg_type" {
    for_each = var.instances
    name = "${var.project}-${var.environment}-${each.key}-SG"
    description = "SG for each instances SG will be created"
    ingress {
        from_port = each.value.port_no
        to_port = each.value.port_no
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "${var.project}-$(var.environment)-${each.key}-SG"
    }
}

