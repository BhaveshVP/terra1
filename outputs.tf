output "vpc_id" {
  value = aws_vpc.myvpc.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "private_subnet_1_id" {
  value = aws_subnet.private_1.id
}

output "private_subnet_2_id" {
  value = aws_subnet.private_2.id
}

output "bastion_public_ip" {
  value = aws_instance.bastion.public_ip
}

output "bastion_security_group_id" {
  value = aws_security_group.bastion_sg.id
}

output "alb_dns" {
  value = aws_lb.alb.dns_name
}

output "public_subnet_id-2" {
  value = aws_subnet.public_2.id
}

output "web_private_ips" {
  value = aws_instance.web[*].private_ip
}