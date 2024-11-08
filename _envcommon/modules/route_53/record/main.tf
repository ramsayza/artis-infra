resource "aws_route53_record" "dns_record" {
  type    = var.route53_record_type
  ttl     = var.route53_ttl
  records = var.route53_records
  zone_id = var.route53_zone_id
  name    = var.route53_name
}