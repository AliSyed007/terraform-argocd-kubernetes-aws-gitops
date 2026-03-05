# Allow SSH to the instance from the EC2 Instance Connect Endpoint security group only.
resource "aws_security_group_rule" "ssh_from_eice_to_instance" {
  type        = "ingress"
  description = "SSH from EICE endpoint SG"
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"

  security_group_id        = aws_security_group.k3s.id
  source_security_group_id = aws_security_group.eice.id
}
