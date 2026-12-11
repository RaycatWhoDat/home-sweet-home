<img src="http://66.media.tumblr.com/9723d0287272b2151764c82a852fbc26/tumblr_mvycfa1I5x1sgvgllo1_400.gif" />

# Home Sweet Home
Configurations created with org-mode and orchestrated with a Makefile.
`home-sweet-home.org` is the only source: `make tangle` generates
`init.el`, `early-init.el`, `config.el`, `~/.zshrc` and `~/.zshenv` from it.

## Installation Instructions
- `git clone <this repo> ~/.emacs.d`
- `make <'linux-arch' or 'macos'>`
- `make tangle`

On first launch, straight.el installs the packages and any missing
tree-sitter grammars are built automatically (this needs `gcc`).

### Afterwards
Language toolchains (Node, Go, etc.) are managed with `mise`, e.g.
`mise use -g node@lts`.
