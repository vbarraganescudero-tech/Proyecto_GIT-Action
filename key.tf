resource "aws_key_pair" "clave" {
  key_name   = "clave_pub"
  public_key = file("${path.module}/claves/id_ed25519.pub")
}
