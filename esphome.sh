#!/bin/sh
cd "$(dirname "$0")"
if [ -z "${ESPHOME_VERSION}" ] ; then
    ESPHOME_VERSION=2026.12.1
fi
exec docker run --rm --privileged --net=host -v $PWD:/config -it ghcr.io/esphome/esphome:${ESPHOME_VERSION} "$@"
