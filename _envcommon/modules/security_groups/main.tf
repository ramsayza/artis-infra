resource "aws_security_group" "security_group" {
  name        = var.sg_name
  description = var.description
  vpc_id      = var.vpc_id

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group_rule" "outgoing_access" {
  type              = "egress"
  protocol          = "all"
  from_port         = 0
  to_port           = 0
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.security_group.id

  description = "Allow all outgoing traffic"
}

resource "aws_security_group_rule" "self_access" {
  count                    = var.self_access ? 1 : 0
  type                     = "ingress"
  description              = "Full access inside the security group"
  from_port                = 0
  to_port                  = 65535
  protocol                 = "all"
  security_group_id        = aws_security_group.security_group.id
  source_security_group_id = aws_security_group.security_group.id
}

resource "aws_security_group_rule" "cidr_rule" {
  # for_each doesn't like empty sets https://github.com/hashicorp/terraform/issues/22622
  # using maps with key == value
  for_each = {
    for v in [
      for cidr_rule in var.cidr_rules :
      "${cidr_rule["type"]}::${cidr_rule["protocol"]}::${cidr_rule["from_port"]}::${cidr_rule["to_port"]}::${cidr_rule["from_ip"]}::${lookup(cidr_rule, "description", "")}"
    ] : v => v
  }

  type              = split("::", each.value)[0]
  description       = split("::", each.value)[5]
  protocol          = split("::", each.value)[1]
  from_port         = split("::", each.value)[2]
  to_port           = split("::", each.value)[3]
  cidr_blocks       = [split("::", each.value)[4]]
  security_group_id = aws_security_group.security_group.id
}

resource "aws_security_group_rule" "sg_rule" {
  # for_each doesn't like empty sets https://github.com/hashicorp/terraform/issues/22622
  # using maps with key == value
  for_each = {
    for v in [
      for sg_rule in var.sg_rules :
      "${sg_rule["type"]}::${sg_rule["protocol"]}::${sg_rule["from_port"]}::${sg_rule["to_port"]}::${sg_rule["from_sg"]}::${lookup(sg_rule, "description", "")}"
    ] : v => v
  }

  type                     = split("::", each.value)[0]
  description              = split("::", each.value)[5]
  protocol                 = split("::", each.value)[1]
  from_port                = split("::", each.value)[2]
  to_port                  = split("::", each.value)[3]
  source_security_group_id = split("::", each.value)[4]
  security_group_id        = aws_security_group.security_group.id
}
