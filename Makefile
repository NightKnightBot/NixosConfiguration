make:
	nixos-rebuild build-vm --flake .#anand-mini
	./result/bin/run-anand-mini-vm 

build:
	nixos-rebuild build-vm --flake .#anand-mini

run:
	./result/bin/run-anand-mini-vm 
help:
	@echo "make: Builds and runs the configuration as a virtual machine"
	@echo "build: Builds the configuration as a virtual machine"
	@echo "run: Runs the virtual machine"
