TF=infra
ANSIBLE=ansible

tf-init:
	cd $(TF) && terraform init

tf-apply:
	cd $(TF) && terraform apply -auto-approve

tf-destroy:
	cd $(TF) && terraform destroy -auto-approve

tf-ips:
	cd $(TF) && terraform output -json vm_ips

update-inventory:
	cd $(TF) && terraform output -raw ansible_inventory > ../$(ANSIBLE)/inventory.ini

deploy:
	cd $(ANSIBLE) && ansible-playbook -i inventory.ini deploy.yml

up: tf-init tf-apply update-inventory deploy

destroy: tf-destroy
