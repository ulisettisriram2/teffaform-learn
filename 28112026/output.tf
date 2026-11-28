output "ec2_info" {
  value = {
    public_ip = aws_instance.ec2[*].public_ip
    private_ip = aws_instance.ec2[*].private_ip
    security_group_id = aws_security_group.sg[*].id
  }
}