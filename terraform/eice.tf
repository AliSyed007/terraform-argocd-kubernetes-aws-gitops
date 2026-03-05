# EC2 Instance Connect Endpoint (EICE) - used for recovery / SSH when standard SSH is unhealthy.
# This does not replace the existing SSH model; it provides an out-of-band management path.
resource "aws_security_group" "eice" {
  name        = "gitops-k3s-eice"
  description = "Security group for EC2 Instance Connect Endpoint"
  vpc_id      = aws_vpc.main.id

  # No ingress rules needed for the endpoint SG from the internet.
  # AWS manages connectivity to the endpoint service.

  egress {
    description = "Allow endpoint to reach instances on SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [aws_subnet.public.cidr_block]
  }

  tags = {
    Name = "gitops-k3s-eice"
  }
}

resource "aws_ec2_instance_connect_endpoint" "main" {
  subnet_id          = aws_subnet.public.id
  security_group_ids = [aws_security_group.eice.id]

  tags = {
    Name = "gitops-k3s-eice"
  }
}
