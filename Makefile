SHELL := /bin/bash

.PHONY: setup train infer test build

setup:
\tpip install -r requirements.txt

train:
\tpython src/train.py --config configs/baseline.yaml

infer:
\tpython src/infer.py --input "$(INPUT)" --checkpoint outputs/latest.pt --out outputs/preds.json

test:
\tpytest -q

build:
\tdocker build -t behavior-labeling:latest .
