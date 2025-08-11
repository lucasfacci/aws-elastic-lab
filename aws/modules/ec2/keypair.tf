resource "aws_key_pair" "ssh_keypair" {
  key_name   = var.key_pair_name
  public_key = file("~/.ssh/aws_elastic_lab_ed25519.pub")
}