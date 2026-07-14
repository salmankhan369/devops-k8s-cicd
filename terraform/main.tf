resource "aws_security_group" "k8s_sg" {
  name        = "k8s-cluster-sg"
  description = "Allow Kubernetes internal and external traffic"

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "k8s_master" {
  ami           = var.ami_id
  instance_type = "t3.medium" # Master node requires minimum 2 vCPUs
  tags = {
    Name = "k8s-master-node"
  }
  security_groups = [aws_security_group.k8s_sg.name]
}

resource "aws_instance" "k8s_worker" {
  ami           = var.ami_id
  instance_type = "t3.small"
  tags = {
    Name = "k8s-worker-node"
  }
  security_groups = [aws_security_group.k8s_sg.name]
}