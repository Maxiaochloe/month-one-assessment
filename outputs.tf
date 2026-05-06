# After Terraform builds everything, it prints these values

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "load_balancer_dns" {
  description = "The DNS name of the load balancer (paste this in your browser!)"
  value       = aws_lb.main.dns_name
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host (SSH here first)"
  value       = aws_eip.bastion.public_ip
}
