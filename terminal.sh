#!/bin/bash

shell=$2

if [ -z "$shell" ]; then
    shell="sh"
fi

docker exec -it $1 $shell