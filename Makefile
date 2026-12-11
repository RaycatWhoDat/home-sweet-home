.PHONY: all linux-arch macos tangle

# Emacs itself, plus what the config calls out to: git (magit), ripgrep
# (counsel-rg), gcc (building tree-sitter grammars), imagemagick
# (move-ffxiv-screenshots) and mise (language toolchains).
ESSENTIALS = git zsh fish ripgrep gcc imagemagick mise
EXTRAS = coreutils moreutils python lua luajit luarocks vim jq miller curl aspell

all: tangle

linux-arch:
	@echo "Building up an Arch foundation..."
	-@sudo pacman -S --needed emacs ttf-iosevkaterm-nerd $(ESSENTIALS) $(EXTRAS)
	@echo "Done installing packages."

macos:
	@echo "Building up a MacOS foundation..."
	-@brew install emacs $(ESSENTIALS) $(EXTRAS)
	-@brew install --cask font-iosevka-term-nerd-font
	@echo "Done installing packages."

tangle:
	@echo "Rolling out the red carpet..."
	@emacs -Q --batch --eval '(require (quote org))' --eval '(org-babel-tangle-file "home-sweet-home.org")'
	@clear
	@echo "Welcome home."
