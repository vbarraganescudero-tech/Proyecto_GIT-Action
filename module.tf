module "red" {
  source = "./RED"
}

module "servidor" {
  for_each  = { for k, v in var.entorno : k => v if k != "pruebas" || var.crear_pruebas }
  source    = "./servidor"
  ami_id    = data.aws_ami.ubuntu_2204.id
  type      = each.value
  subnet_id = module.red.subnet_id
  gs_id     = aws_security_group.gs.id
  clave_id  = aws_key_pair.clave.key_name
  nombre    = each.key
}
