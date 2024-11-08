output "route53_zone_id"   { 
    value = "${var.vpc_id == "" ? aws_route53_zone.route53_zone_public.zone_id : aws_route53_zone.route53_zone_private[0].zone_id}" 
}
output "route53_zone_id_for_acm" { 
    value = aws_route53_zone.route53_zone_public.zone_id 
}
output "route53_zone_name" { 
    value = var.zone_name 
}
output "public_route53_zone_id" { 
    value = aws_route53_zone.route53_zone_public.zone_id 
}

output "acm_arn" {
    value = module.acm.this_acm_certificate_arn
}