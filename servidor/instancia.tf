resource "aws_instance" "nginx" {
  ami           = var.ami_id
  instance_type = var.type
  subnet_id     = var.subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids = [var.gs_id]
  key_name      = var.clave_id
  user_data     = templatefile("${path.module}/xginx/install.sh",{entorno = var.nombre})
  user_data_replace_on_change = true
  tags = {
    Name = "nginx-${var.nombre}"
  }
}
