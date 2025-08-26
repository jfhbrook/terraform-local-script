module "script" {
  source = "./.."

  entrypoint = "${path.root}/index.sh.tpl"
  path       = "${path.root}/bin/example"
  includes = {
    LOGGING = "logging.sh.tpl"
    MAIN    = "main.sh.tpl"
  }
  parameters = {
    MESSAGE = "hello world!"
  }
}
