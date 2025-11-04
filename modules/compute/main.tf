resource "aws_instance" "web_instance_1" {
  ami           = var.ec2_specs.ami
  instance_type = var.ec2_specs.instance_type
  subnet_id     = var.PublicSubnet1_id

  key_name               = "vockey"
  vpc_security_group_ids = [var.sg_frontend_id]
  user_data              = file("${path.module}/scripts/web1_script.sh")
  tags = {
    "Name" = var.vm_names[0]
  }
}