module "jenkins_master" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  ami = data.aws_ami.rhel-9.id
  name = "Docker"

  instance_type = "t3.medium"
  subnet_id     = data.aws_subnet.default_vpc_subnet.id
  vpc_security_group_ids = [data.aws_security_group.allow_all.id]
  create_security_group = false
  user_data = file("docker-setup.sh")

  root_block_device = {
    size = 50
    type = "gp3"
  }

  tags = {
    Terraform   = "true"
    Name = "Docker"
  }
}


