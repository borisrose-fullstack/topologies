.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -c
.DEFAULT_GOAL := help 

INFO=\033[36m
NC=\033[m

help: ## shows this help
	@-grep -Eh "^[a-zA-Z_.-]+.*: ## .*$$" $(MAKEFILE_LIST) | sort |\
		awk 'BEGIN {FS=": ## "}{ printf "$(INFO)%-20s$(NC)%s\n", $$1, $$2}'

releases: 
	@gh release list

.PHONY: help 



