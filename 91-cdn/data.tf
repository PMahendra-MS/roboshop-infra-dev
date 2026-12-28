data "aws_cloudfront_cache_policy" "caching_disabled" {
    name  = "Managed-cachingDisabled"
}

data "aws_cloudfronte_cache_policy" "caching_optimised" {
    name = "Managed-caching-cachingDisabled"

}

data "aws_ssm_parameter" "certificate_arn" {
    name = "/${var.project}/${var.environment}/frontend_alb_certificate_arn"
}