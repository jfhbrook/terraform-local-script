init:
  terraform -chdir=example init -reconfigure -upgrade

format:
  terraform fmt -recursive .

lint:
  tflint --recursive
  terraform -chdir=example apply
  shellcheck example/bin/example

publish:
  tfmod publish
