resource "aws_route53_record" "r53" {
  for_each = aws_instance.ec2
    zone_id = var.zone_id
    name = "${var.instances[each.key]}.${var.domain_name}"
    type = "A"
    ttl = 1
    records = [aws_instance.ec2[each.key].public_ip]
}

# resource "aws_route53_record" "r53_1" {
#   count = contains(var.instances, "nginx") ? 1 : 0
#     zone_id = var.zone_id
#     name = "${var.instances[count.index]}.${var.domain_name}"
#     type = "A"
#     ttl = 1
#     records = [aws_instance.ec2[count.index].public_ip]
# }