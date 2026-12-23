.PHONY: mobile backend web mcp check

mobile:
	./run mobile

backend:
	./run backend

web:
	./run web

mcp:
	./run mcp

check:
	python3 scripts/validation/check_layout.py
	python3 scripts/check_brand.py
	python3 -m unittest discover -s scripts/tests
