#..............condition = is changed volume and variable .........................

#key-pair
resource "aws_key_pair" "mykey" {
   key_name = "${var.env}terra-ec2"
   public_key = file("terra-ec2-key.pub")
   tags = {
     Environment = var.env
   }
}
#vpc
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}
#sequerty group
resource "aws_security_group" "mysg" {
  name = "${var.env}sgworkspace"
  description = "sg this"
  vpc_id = aws_default_vpc.default.id #interpolation
  
  #inbound
  ingress {
     from_port = 22
     to_port = 22
     protocol = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
     description = "ssh"
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "ssh"
  } 

  #outbound
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "out"
  }
  tags = {
    Name = "${var.env}-allow"
    Environment = var.env
  }
}

#ec2
resource "aws_instance" "myinstance" {
  count = var.instance_count

  key_name = aws_key_pair.mykey.key_name
  security_groups = [aws_security_group.mysg.name]
  instance_type = var.instance_type                           #used for for_each
  ami = var.ec2_ami_id
  #user_data = file("install.sh")                     #pass file .sh

    root_block_device {
    volume_size = var.env == "prd" ? 20 : 10          #based on condition 
    volume_type = "gp3"
  }
  tags = {
    Name= "${var.env}-terra-ec2"     #used for for_each
    Environment = var.env
  }
}