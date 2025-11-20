terraform {
  required_providers {
    helm       = {}
    kubernetes = {}
  }
}

resource "helm_release" "this" {
  provider  = helm
  name      = "eni-config-${var.availability_zone}"
  chart     = "${path.module}/helm"
  namespace = "kube-system"

  set_list = [{
    name  = "securityGroups"
    value = var.security_groups
  }]

  values = [
    <<EOF
---
availabilityZone: ${var.availability_zone}
subnetId: ${var.subnet_id}
  EOF
  ]
}
