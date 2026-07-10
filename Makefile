.PHONY: init plan apply configure verify destroy

init:
	cd terraform && terraform init

plan:
	cd terraform && terraform plan

apply:
	cd terraform && terraform apply

configure:
	ansible-playbook ansible/playbook.yml

verify:
	curl --fail http://127.0.0.1:8080

destroy:
	cd terraform && terraform destroy
