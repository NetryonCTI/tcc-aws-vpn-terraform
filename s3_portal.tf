variable "nome_bucket_portal" {
  default = "netryon-cti-ot-portal-tcc"
}

resource "aws_s3_object" "index_html" {
  bucket       = var.nome_bucket_portal
  key          = "index.html"
  source       = "${path.module}/netryon_cti_ot_portal_t_cnico_interativo.html"
  content_type = "text/html; charset=utf-8"
  etag         = filemd5("${path.module}/netryon_cti_ot_portal_t_cnico_interativo.html")
}

output "url_portal_s3" {
  description = "URL pública do Portal Netryon CTI OT hospedado no Amazon S3"
  value       = "http://${var.nome_bucket_portal}.s3-website-us-east-1.amazonaws.com"
}