#!/usr/bin/env bash

export DOCKER_TLS_VERIFY="1"
export DOCKER_HOST="test.selv.org.mz:2376"
export CREDENTIALS_SUB_DIRECTORY="test_env"
export DOCKER_CERT_PATH="${PWD}/../../credentials/${CREDENTIALS_SUB_DIRECTORY}"

/usr/local/bin/docker-compose pull
/usr/local/bin/docker-compose build --pull reference-ui || exit 1

../shared/restore.sh && ../shared/restart.sh