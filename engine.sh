#!/bin/bash

if [ "$1" = "start" ]; then
    docker compose up -d
fi

if [ "$1" = "stop" ]; then
    docker compose down
fi

if [ "$1" = "restart" ]; then
    docker compose down
    docker compose up -d
fi
