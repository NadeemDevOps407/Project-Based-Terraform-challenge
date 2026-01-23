resource "aws_instance" "app_server" {
  ami           = data.aws_ami.amazon_linux_2.id
  instance_type = "t2.micro"

  # Merging common tags with a specific Name tag
  tags = merge(
    local.common_tags,
    {
      Name = "Day03-Instance-${data.aws_region.current.id}"
    }
  )
}