init:
  terraform -chdir=example init -reconfigure -upgrade

format:
  terraform fmt -recursive .

lint:
  tflint --recursive
  terraform -chdir=example apply -auto-approve
  shellcheck example/bin/example

publish:
  tfmod publish
