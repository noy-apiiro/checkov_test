resource "aws_s3_bucket" "lim_50554_public_bucket" {
  bucket = "lim-50554-public-bucket"
  acl    = "public-read-write"
}

resource "aws_security_group" "lim_50554_open_ssh" {
  name        = "lim-50554-open-ssh"
  description = "Open SSH"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
