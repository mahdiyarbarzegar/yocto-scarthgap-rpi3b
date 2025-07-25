#!/bin/bash

DOCKER_IMAGE="ubuntu-yocto-builder:latest"
HOST_PROJECT_PATH="$(dirname "$(dirname "$(readlink -f "$0")")")"
HOST_CACHE_PATH="/var/cache/yocto/rpi3b/"
CONTAINER_USER="builder"
CONTAINER_HOME="/home/$CONTAINER_USER"
CONTAINER_PROJECT_PATH="$CONTAINER_HOME/yocto"
CONTAINER_CACHE_PATH="/var/cache/yocto/rpi3b/"
CONTAINER_BUILD_ENV_PATH="$CONTAINER_PROJECT_PATH/sources/poky/oe-init-build-env"

eval $(ssh-agent -s)
ssh-add ~/.ssh/id_rsa

bitbake-docker() {
  docker run --rm \
    -u $CONTAINER_USER \
    -v $HOST_PROJECT_PATH:$CONTAINER_PROJECT_PATH \
    -v $HOST_CACHE_PATH:$CONTAINER_CACHE_PATH \
    -v $SSH_AUTH_SOCK:/ssh-agent \
    -v ~/.ssh/known_hosts:$CONTAINER_HOME/.ssh/known_hosts:ro \
    -e SSH_AUTH_SOCK=/ssh-agent \
    -e GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new" \
    -w $CONTAINER_PROJECT_PATH \
    $DOCKER_IMAGE \
    bash -c "source '$CONTAINER_BUILD_ENV_PATH' build && bitbake $(printf '%q ' "$@")"
}

bitbake-docker-it() {
  docker run -it --rm \
    -u $CONTAINER_USER \
    -v $HOST_PROJECT_PATH:$CONTAINER_PROJECT_PATH \
    -v $HOST_CACHE_PATH:$CONTAINER_CACHE_PATH \
    -v $SSH_AUTH_SOCK:/ssh-agent \
    -v ~/.ssh/known_hosts:$CONTAINER_HOME/.ssh/known_hosts:ro \
    -e SSH_AUTH_SOCK=/ssh-agent \
    -e GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new" \
    -w $CONTAINER_PROJECT_PATH \
    $DOCKER_IMAGE \
    bash -c "source '$CONTAINER_BUILD_ENV_PATH' build && bitbake $(printf '%q ' "$@")"
}

bitbake-layers-docker() {
  docker run --rm \
    -u $CONTAINER_USER \
    -v $HOST_PROJECT_PATH:$CONTAINER_PROJECT_PATH \
    -v $HOST_RESOURCES_PATH:$CONTAINER_RESOURCES_PATH \
    -v $SSH_AUTH_SOCK:/ssh-agent \
    -v ~/.ssh/known_hosts:$CONTAINER_HOME/.ssh/known_hosts:ro \
    -e SSH_AUTH_SOCK=/ssh-agent \
    -e GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new" \
    -w $CONTAINER_PROJECT_PATH \
    $DOCKER_IMAGE \
    bash -c "source '$CONTAINER_BUILD_ENV_PATH' build && bitbake-layers $(printf '%q ' "$@")"
}
