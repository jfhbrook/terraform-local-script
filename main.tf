module "includes" {
  source   = ".//modules/include"
  for_each = var.includes

  src         = templatefile("${path.root}/${each.value}", var.parameters)
  path        = "./${each.value}"
  interpreter = var.interpreter
}

locals {
  parameters = merge(var.parameters, {
    for name, mod in module.includes : name => mod.include
  })
}

resource "local_file" "bin" {
  content              = templatefile(var.entrypoint, local.parameters)
  filename             = var.path
  directory_permission = var.directory_permission
  file_permission      = var.file_permission
}
