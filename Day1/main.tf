

resource "local_file" "my_file" {
  filename = "automate.txt"
  content  = "new file created via the IAC"
}