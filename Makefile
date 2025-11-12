APP_NAME=proyecto-alexis
STACK_FILE=stack.yml

build:
	docker build -t proyecto-alexis:1.0.1 .

deploy:
	docker stack deploy --with-registry-auth -c stack.yml proyecto-alexis




rm:
	docker stack rm proyecto-alexis

ps:
	docker service ls

restart:
	make rm
	sleep 5
	make build
	make deploy