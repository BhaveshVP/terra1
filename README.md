# AWS Highly Available Web Architecture with Terraform

Terraform project to deploy a highly available and secure web infrastructure on AWS across two Availability Zones.
![Uploading diagram-export-7-16-2026-4_20_24-PM.png…]()


#Architecture consists of
- Custom VPC (`10.0.0.0/16`)
- 2 Public Subnets (ALB, Bastion, NAT)
- 2 Private Subnets (Web Servers)
- Internet Gateway & NAT Gateway
- 3 Amazon Linux 2 EC2 Web Servers (`t3.micro`) running Apache
- 1 Bastion Host for SSH access
- Application Load Balancer (ALB) routing HTTP traffic
  

# Output file consists of 
- ALB DNS Name
- Bastion Public IP
- Web Instance IDs
