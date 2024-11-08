
locals {
  # Removing trailing dot from domain - just to be sure :)
  domain_name = trimsuffix(var.zone_name, ".")
}
module "acm" {
  source  = "terraform-aws-modules/acm/aws"
  version = "~> 2.0"
  domain_name = local.domain_name
  zone_id     = aws_route53_zone.route53_zone_public.id
  subject_alternative_names = [
    "*.${local.domain_name}"
  ]
  wait_for_validation = true
  tags = {
    Name = local.domain_name
  }
}

resource "aws_route53_zone" "route53_zone_public" {
    name  = var.zone_name
}

resource "aws_route53_zone" "route53_zone_private" {
    count = var.vpc_id != "" ? 1 : 0
    name  = var.zone_name
    vpc {
        vpc_id = var.vpc_id
    }
}

resource "aws_route53_record" "soa_record_public" {
    zone_id = aws_route53_zone.route53_zone_public.zone_id
    name    = var.zone_name
    type    = "SOA"
    ttl     = "30"
    records = [ "${aws_route53_zone.route53_zone_public.name_servers.0} awsdns-hostmaster.amazon.com. 1 7200 900 1209600 86400" ]
    allow_overwrite = true
}

resource "aws_route53_record" "soa_record_private" {
    count   = var.vpc_id != "" ? 1 : 0
    zone_id = aws_route53_zone.route53_zone_private[0].zone_id
    name    = var.zone_name
    type    = "SOA"
    ttl     = "30"
    records = [ "${aws_route53_zone.route53_zone_private[0].name_servers.0} awsdns-hostmaster.amazon.com. 1 7200 900 1209600 86400" ]
    allow_overwrite = true
}

resource "aws_route53_record" "ns_record" {
    count   = var.parent_zone_id != "" ? 1 : 0
    zone_id = var.parent_zone_id
    name    = var.zone_name
    type    = "NS"
    ttl     = "30"
    records = [
        aws_route53_zone.route53_zone_public.name_servers.0,
        aws_route53_zone.route53_zone_public.name_servers.1,
        aws_route53_zone.route53_zone_public.name_servers.2,
        aws_route53_zone.route53_zone_public.name_servers.3
    ]
}