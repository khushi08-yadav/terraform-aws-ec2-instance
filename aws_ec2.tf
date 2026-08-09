# key pair (login)
resource "aws_key_pair" "my_key"{
   key_name = "ec2-terra-key"
   public_key =file("ec2-terra-key.pub")
   
}

# vpc and security group
resource "aws_default_vpc" "default"{

}

resource "aws_security_group" "allow_ssh"{
    name = "automate-sg"
    description = "This will add a TF security group"
    vpc_id = aws_default_vpc.default.id
   # inbound rule
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = 80
        to_port =80
        protocol = "tcp"
        cidr_blocks =["0.0.0.0/0"]
    }
    #outbound rule
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        name = "automate-sg"
    }

}
 # EC2 instance 
  resource "aws_instance" "my_ec2" {
    ami = "ami-01a00762f46d584a1"
    key_name = aws_key_pair.my_key.key_name
    instance_type = "t3.small"
    security_groups = [aws_security_group.allow_ssh.name]

    root_block_device {
        volume_size = 8
        volume_type = "gp3"
    }
    tags = {
        name = "Terraform-EC2"
    }
  }