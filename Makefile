.PHONY: help zsh omz tmux ghostty apps install clean all

DOTFILES_DIR := $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))
HOME := $(shell echo ~)

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-10s\033[0m %s\n", $$1, $$2}'

all: omz zsh tmux ghostty apps ## Install all dotfiles

install: all ## Install all dotfiles (alias for all)

omz: ## Install Oh My Zsh
	@echo "Installing Oh My Zsh..."
	@sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
	@echo "Done!"

zsh: omz ## Symlink zsh config
	@echo "Installing zsh config..."
	@ln -sf $(DOTFILES_DIR)/.zshrc $(HOME)/.zshrc
	@echo "Done!"

tmux: ## Symlink tmux config
	@echo "Installing tmux config..."
	@ln -sf $(DOTFILES_DIR)/.tmux.conf $(HOME)/.tmux.conf
	@mkdir -p $(HOME)/.config/tmux
	@ln -sf $(DOTFILES_DIR)/.tmux.conf $(HOME)/.config/tmux/tmux.conf 2>/dev/null || true
	@echo "Done!"

ghostty: ## Symlink ghostty config
	@echo "Installing ghostty config..."
	@mkdir -p $(HOME)/.config/ghostty
	@ln -sf $(DOTFILES_DIR)/ghostty/ghostty.conf $(HOME)/.config/ghostty/config
	@echo "Done!"

apps: ## Install dev productivity apps via Homebrew
	@echo "Installing dev productivity apps..."
	@$(DOTFILES_DIR)/apps/install.sh
	@echo "Done!"

clean: ## Remove all symlinks
	@echo "Removing symlinks..."
	@rm -f $(HOME)/.zshrc
	@rm -f $(HOME)/.tmux.conf
	@rm -f $(HOME)/.config/ghostty/config
	@echo "Done!"
