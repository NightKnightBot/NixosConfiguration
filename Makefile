make:
	nixos-rebuild build-vm --flake .#anand-mini
	./result/bin/run-anand-mini-vm 

build:
	nixos-rebuild build-vm --flake .#anand-mini

run:
	./result/bin/run-anand-mini-vm 
