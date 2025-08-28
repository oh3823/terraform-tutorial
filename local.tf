terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
    ad = {
      source  = "hashicorp/ad"
      version = "0.5.0"
    }
  }
}

resource "local_file" "hello" {
  content  = "Hello world!"
  filename = "${path.module}/hello-terraform.txt"
}

output "created_file_path" {
  value = local_file.hello.file_permission
}
