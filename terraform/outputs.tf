output "region" {
  value = var.aws_region
}

output "public_ip" {
  value = aws_instance.k3s.public_ip
}

output "ssh_hint" {
  value = "ssh ubuntu@${aws_instance.k3s.public_ip}"
}

output "http_url" {
  value = "http://${aws_instance.k3s.public_ip}"
}
