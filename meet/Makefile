all:  compose-up

compose-up:
	docker compose up -d --remove-orphans

starling-build:
	docker compose build starling

orb:
	docker compose up -d --remove-orphans

cert:generate copy

renew:
	sh bin/cert-renew.sh

cron:
	sh bin/cert-cron.sh install

uncron:
	sh bin/cert-cron.sh remove

openssl:
	sh bin/openssl.sh

generate:
	sh bin/cert.sh

copy:
	sh bin/cert-distribute.sh

stop:
	#docker stop `docker ps -aq`
	docker compose down

down:
	docker compose down

remove-image:
	sh bin/remove.sh

remove: down remove-image

upgrade: remove compose-up

update:
	sh bin/update.sh

restart: down compose-up
