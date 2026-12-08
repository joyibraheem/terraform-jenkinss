locals {
  instances = {
    for pair in setproduct(
      range(length(var.private_subnet_ids)),
      range(var.instances_per_subnet)
    ) :
    "subnet${pair[0] + 1}-vm${pair[1] + 1}" => {
      subnet_id = var.private_subnet_ids[pair[0]]
    }
  }
}

resource "aws_instance" "this" {
  for_each = local.instances

  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = each.value.subnet_id
  vpc_security_group_ids = [aws_security_group.https.id]

  tags = {
    Name = "${var.environment}-${each.key}"
  }

  provisioner "local-exec" {
    command = "echo ${self.tags.Name} = ${self.private_ip} >> private_ips_${var.environment}.txt"
  }
}