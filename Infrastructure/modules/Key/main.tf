resource "aws_key_pair" "client_key" {
    key_name = "${terraform.workspace}-2-tier-proj-key"
    public_key = file("./modules/key/2-tier-proj.pub")
}