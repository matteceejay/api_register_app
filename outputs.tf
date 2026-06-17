# Existing outputs
output "api_gateway_url" {
  description = "API Gateway endpoint URL"
  value       = aws_api_gateway_stage.register.invoke_url
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = aws_cloudfront_distribution.frontend_distribution.domain_name
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = aws_cloudfront_distribution.frontend_distribution.id
}

output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.frontend_bucket.id
}

output "s3_website_url" {
  description = "S3 static website URL"
  value       = aws_s3_bucket_website_configuration.frontend_website.website_endpoint
}

output "dynamodb_table_name" {
  description = "DynamoDB table name"
  value       = aws_dynamodb_table.user_table.name
}

output "lambda_function_name" {
  description = "Lambda function name"
  value       = aws_lambda_function.user_api.function_name
}

# Route53 outputs - Updated to use 'api' instead of 'www'
output "route53_record_url" {
  description = "The HTTPS URL configured in Route53"
  value       = "https://${aws_route53_record.api.name}"
}

output "route53_record_fqdn" {
  description = "The fully qualified domain name of the Route53 record"
  value       = aws_route53_record.api.fqdn
}

output "route53_record_name" {
  description = "The name of the Route53 record"
  value       = aws_route53_record.api.name
}