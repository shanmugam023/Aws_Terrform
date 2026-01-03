# loadbalancepolicy.tf
# IAM Policy for Kubernetes LoadBalancer + EBS CSI Driver

resource "aws_iam_policy" "k8s_lb_ebs_policy" {
  name        = "K8sLoadBalancerAndEBSCSIPolicy"
  description = "Allow Kubernetes to manage AWS LoadBalancers and EBS volumes"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [

      # -------------------------------
      # LoadBalancer permissions
      # -------------------------------
      {
        Effect = "Allow"
        Action = [
          "elasticloadbalancing:*",
          "ec2:DescribeSecurityGroups",
          "ec2:DescribeSubnets",
          "ec2:DescribeVpcs",
          "ec2:DescribeRouteTables",
          "ec2:DescribeAvailabilityZones",
          "ec2:AuthorizeSecurityGroupIngress",
          "ec2:RevokeSecurityGroupIngress",
          "ec2:CreateSecurityGroup",
          "ec2:DeleteSecurityGroup",
          "ec2:ModifyInstanceAttribute",
          "ec2:ModifyNetworkInterfaceAttribute",
          "ec2:AssignPrivateIpAddresses",
          "ec2:UnassignPrivateIpAddresses",
          "ec2:DescribeInstances",
          "ec2:DescribeNetworkInterfaces",
          "ec2:CreateTags",
          "iam:CreateServiceLinkedRole"
        ]
        Resource = "*"
      },

      # -------------------------------
      # EBS CSI permissions
      # -------------------------------
      {
        Effect = "Allow"
        Action = [
          "ec2:CreateVolume",
          "ec2:DeleteVolume",
          "ec2:AttachVolume",
          "ec2:DetachVolume",
          "ec2:DescribeVolumes",
          "ec2:DescribeVolumeAttribute",
          "ec2:DescribeInstances",
          "ec2:DescribeAvailabilityZones",
          "ec2:CreateTags",
          "ec2:DeleteTags"
        ]
        Resource = "*"
      }
    ]
  })
}

# ------------------------------------------------
# Attach policy to EXISTING Kubernetes node role
# ------------------------------------------------
resource "aws_iam_role_policy_attachment" "k8s_lb_ebs_attach" {
  role       = "Flipkart_k8s-ssm-role"  # <-- worker node IAM role
  policy_arn = aws_iam_policy.k8s_lb_ebs_policy.arn
}
