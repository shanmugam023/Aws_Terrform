resource "aws_instance" "master" {
  ami           = data.aws_ami.ubuntu_2004.id
  instance_type = "t3.small"
  subnet_id     = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.k8s.id]
  user_data     = file("user_data.sh")
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name

  tags = merge(local.common_tags, { Name = "${var.client_name}-k8s-master" })
}

resource "aws_instance" "worker" {
  count         = 2
  ami           = data.aws_ami.ubuntu_2004.id
  instance_type = "t3.small"
  subnet_id     = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.k8s.id]
  user_data     = file("user_data.sh")
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name

  tags = merge(local.common_tags, { Name = "${var.client_name}-k8s-worker-${count.index + 1}" })
}
