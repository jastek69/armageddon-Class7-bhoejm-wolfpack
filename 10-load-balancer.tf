# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb_listener



##########################################################################################################################
# LOAD BALANCER
resource "aws_lb" "taaops_lb01" {
  # provider           = aws.saopaulo
  name               = "taaops-load-balancer"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.taaops_lb01_sg443.id]
  subnets            = [
    aws_subnet.taaops_subnet_public_a.id,
    aws_subnet.taaops_subnet_public_b.id
  ]
  enable_deletion_protection = false
#Lots of death and suffering here, make sure it's false

  access_logs {
    bucket  = aws_s3_bucket.alb_logs.bucket
    prefix  = "alb/taaops"
    enabled = true
  }

  tags = {
    Name    = "taaops_LoadBalancer"
    Service = "LoadBalancer"
    Owner   = "User"
    Project = "Web Service"
  }

}

resource "aws_lb_listener" "taaops-http" {
  # provider          = aws.saopaulo
  load_balancer_arn = aws_lb.taaops_lb01.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.taaops_lb_tg80.arn
  }
}

data "aws_acm_certificate" "cert-taaops" {
  # provider = aws.saopaulo
  domain   = "jastek.click"
  statuses = ["ISSUED"]
  most_recent = true
}


resource "aws_lb_listener" "taaops-https" {
  # provider          = aws.saopaulo
  load_balancer_arn = aws_lb.taaops_lb01.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"  # or whichever policy suits your requirements
  certificate_arn   = data.aws_acm_certificate.cert-taaops.arn



  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.taaops_lb_tg80.arn
  }
}

output "taaops-lb_dns_name" {
  value       = aws_lb.taaops_lb01.dns_name
  description = "The DNS name of the Taaops Load Balancer."
}


##########################################################################################################################
