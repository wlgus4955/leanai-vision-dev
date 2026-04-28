#!/bin/bash

set -e
sudo /usr/local/bin/pigpiod
exec "$@"