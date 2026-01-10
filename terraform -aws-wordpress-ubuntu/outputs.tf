output "website_url" {
  description = "WordPress Website URL"
  value       = "http://${aws_instance.wordpress.public_dns}"
}
