output "state_bucket" {
  description = "Put this in envs/dev/backend.hcl as `bucket`"
  value       = aws_s3_bucket.state.bucket
}

output "region" {
  value = var.aws_region
}
