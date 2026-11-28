output "ec2_info" {
    value = aws_instance.testing
    #{
    #   public_ip = key(aws_instance.testing[*]) .public_ip
    #   private_ip = key(aws_instance.testing[*]).private_ip
    #   Name = key(aws_instance.testing[*]).tags.Name
    #   SG_Name = key(aws_security_group.common[*]).tags.Name
    #   SG_name = key(aws_security_group.sg_type[*]).tags.Name
    #}
}