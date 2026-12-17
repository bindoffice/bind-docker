DEPS_SERVICES = postgres bindstore nats redis typesense bindmqtt rspamd unbound
APP_SERVICES = bindoffice bindsearch bindmeet bindinbox bindtask bindsmtp bindimap bindmcp starling
WEB_SERVICES = bindinbox

all: compose-up

compose-up: deps-up apps-up

deps-up:
	docker compose up -d --remove-orphans $(DEPS_SERVICES)

deps-down:
	docker compose stop $(DEPS_SERVICES)

deps-restart:
	docker compose restart $(DEPS_SERVICES)

apps-up: openssl
	docker compose up -d --remove-orphans $(APP_SERVICES)

apps-down:
	docker compose stop $(APP_SERVICES)

apps-restart:
	docker compose restart $(APP_SERVICES)

web-restart:
	docker compose restart $(WEB_SERVICES)

starling-build:
	docker compose build starling

orb: openssl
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

stop: #docker stop `docker ps -aq`
	docker compose down

down:
	docker compose down

remove-image:
	sh bin/remove.sh

remove: down remove-image

upgrade: remove compose-up

update:
	sh bin/update.sh
