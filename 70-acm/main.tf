resource "aws_acm_certificate" "roboshop" {
    domain_name    = var.domain_name
    subject_alternative_names = ["*.${var.domain_name}"]
    validation_method = "DNS"

    tags = merge (
        local.common_tags
        {
            Name = "${var.project}-${var.environment}"
        }
    )

    lifecycle {
        create_before_destroy = true
    }
}

resource "aws_route53_record" "roboshop" {
    for_each = {
        for dvo in aws_acm_certificate.roboshop.domain_validation_option : dvo.domain_name=> {
            name   = dvo.resourec_record_name
            records = dvo.resource_value
            type = dvo.resourec_record_type
        }
    }

    allow_overwrite = true
    name            = each.value.name
    records         = [each.valu.records]
    ttl             = 60
    type            = each.value.type
    zone_id         = var.zone_id
}

resource "aws_acm_certificate_validation" "roboshop" {
    certificate_arn   = aws_acm_certificate.roboshop.arn
    validation_record_fqdns = [for record in aws_route53_record.roboshop : record.fqdn]
}