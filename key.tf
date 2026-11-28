resource "aws_key_pair" "clave" {
  key_name   = "clave_pub"
  public_key = file("~/.ssh/id_ed25519.pub")
}
