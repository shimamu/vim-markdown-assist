VIM_DIR := $(HOME)/.vim
PLUGIN_DIR := $(VIM_DIR)/plugged/vim-markdown-assist

.PHONY: install

install:
	cp after/ftplugin/markdown.vim $(PLUGIN_DIR)/after/ftplugin/markdown.vim
