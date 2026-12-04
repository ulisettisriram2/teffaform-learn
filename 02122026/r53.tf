resource "aws_route53_record" "r53" {
  for_each = aws_instance.ec2
    zone_id = var.zone_id
    name = "${each.key}.${var.domain_name}"
    type = "A"
    ttl = 1
    records = [each.value.public_ip]
    allow_overwrite = true
}

resource "aws_route53_record" "frontend" {
  count = contains(keys(var.instances), "frontend") ? 1 : 0
    zone_id = var.zone_id
    name = "${var.domain_name}"
    type = "A"
    ttl = 1
    records = [lookup(aws_instance.ec2, "frontend").public_ip]
    allow_overwrite = true
}