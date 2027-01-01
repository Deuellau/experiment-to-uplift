PYTHON ?= .venv/bin/python
CONFIG ?= configs/config.yaml
RAW := data/raw/hillstrom.csv
URL := http://www.minethatdata.com/Kevin_Hillstrom_MineThatData_E-MailAnalytics_DataMiningChallenge_2008.03.20.csv

.PHONY: setup data ab sequential uplift all test lint

setup:
	python3 -m venv .venv
	.venv/bin/python -m pip install --upgrade pip
	.venv/bin/python -m pip install -e ".[dev]"

data: $(RAW)

# Only runs if the file is missing, so raw data is never overwritten.
$(RAW):
	curl -fL "$(URL)" -o $@.tmp
	mv $@.tmp $@

ab:
	$(PYTHON) -m src.pipeline --stage ab --config $(CONFIG)

sequential:
	$(PYTHON) -m src.pipeline --stage sequential --config $(CONFIG)

uplift:
	$(PYTHON) -m src.pipeline --stage uplift --config $(CONFIG)

all:
	$(PYTHON) -m src.pipeline --stage all --config $(CONFIG)

test:
	$(PYTHON) -m pytest

lint:
	$(PYTHON) -m ruff check src tests
