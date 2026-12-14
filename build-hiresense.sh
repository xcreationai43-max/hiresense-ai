#!/bin/sh
set -eu
python3 -m zipfile -e hiresense-api-source.zip .
python3 -m venv .venv
.venv/bin/python -m pip install -r backend/requirements.txt
