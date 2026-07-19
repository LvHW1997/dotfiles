#!/usr/bin/env bash
# dotfiles 安装脚本 - macOS
# 用法: bash install.sh
# 作用: 软链各配置到系统路径 + 装依赖（字体等）

set -e

DOTFILES_DIR="$HOME/dotfiles"

# 颜色输出
info()  { echo -e "\033[34m==> $*\033[0m"; }
ok()    { echo -e "\033[32m  ✓ $*\033[0m"; }
warn()  { echo -e "\033[33m  ! $*\033[0m"; }

# ============ 依赖检查 ============
info "检查 Homebrew..."
if ! command -v brew >/dev/null 2>&1; then
  warn "Homebrew 未安装，请先装: https://brew.sh"
  exit 1
fi

# ============ 字体 ============
info "安装 Maple Mono NF CN 字体..."
brew install --cask font-maple-mono-nf-cn
ok "字体就绪"

# ============ 配置软链函数 ============
# link_config <源文件相对路径> <目标绝对路径>
link_config() {
  local src="$DOTFILES_DIR/$1"
  local dst="$2"
  if [[ ! -f "$src" ]]; then
    warn "源文件不存在，跳过: $src"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  ln -sf "$src" "$dst"
  ok "$1 -> $dst"
}

# ============ 各配置项 ============
# 以后加新配置，照着加一段 link_config 就行

info "软链 Ghostty 配置..."
link_config "ghostty/config.ghostty" \
  "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"

# info "软链 zsh 配置..."
# link_config "zsh/.zshrc" "$HOME/.zshrc"

# info "软链 git 配置..."
# link_config "git/.gitconfig" "$HOME/.gitconfig"

# info "软链 vim 配置..."
# link_config "vim/.vimrc" "$HOME/.vimrc"

echo ""
info "全部完成！"
echo "  - Ghostty: 打开 App，Cmd+Shift+, 重载"
echo "  - 其他工具: 重启对应程序或 source ~/.zshrc"
