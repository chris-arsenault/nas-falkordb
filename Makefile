.PHONY: ci required-files

ci: required-files

required-files:
	test -f platform.yml
