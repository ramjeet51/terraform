output "instance_ids" {
  value = aws_instance.myserver[*].id
}

output "instance_public_ips" {
  value = aws_instance.myserver[*].public_ip
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "elastic_ip" {
  value = aws_eip.server_ip.public_ip
}
