resource "aws_route53_record" "r53_test" {
  for_each = var.instances
  zone_id = var.zone_id
  name    = "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.testing[each.key].private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "r53_test_frontend" {
    count = contains(keys(var.instances),"frontend") ? 1 : 0
    zone_id = var.zone_id
    name = join(".",concat(keys(var.instances),[var.domain_name]))
    type = "A"
    ttl = 1
    records = [lookup(aws_instance.testing,"frontend").public_ip]
    allow_overwrite = true
} 