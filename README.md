# dotfiles

个人配置文件仓库，多机同步、快速迁移用。

## 当前包含

| 配置 | 路径 | 系统位置 (macOS) |
|------|------|-----------------|
| Ghostty | `ghostty/config.ghostty` | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |

## 在新机器上安装

```bash
# 1. 克隆仓库到家目录
git clone https://github.com/lvhuawei003/dotfiles.git ~/dotfiles

# 2. 运行安装脚本（装字体 + 软链所有配置）
bash ~/dotfiles/install.sh

# 3. 重载各工具配置（如 Ghostty 按 Cmd+Shift+,）
```

## 加新配置

1. 在仓库里建目录，例如 `zsh/`，把 `.zshrc` 放进去
2. 编辑 `install.sh`，加一行：
   ```bash
   link_config "zsh/.zshrc" "$HOME/.zshrc"
   ```
3. 提交推送：
   ```bash
   cd ~/dotfiles
   git add -A && git commit -m "add zsh config"
   git push
   ```

## 修改配置后同步

```bash
cd ~/dotfiles
git add -A && git commit -m "update xxx"
git push
```

另一台机器 `cd ~/dotfiles && git pull && bash install.sh` 即可。

## 设计原则

- 仓库里放**真实文件**，系统路径用**软链**指过去 —— 改配置直接编辑仓库文件即可
- `install.sh` 幂等可重复执行，软链用 `ln -sf` 覆盖
- 字体等依赖也由脚本安装，新机器一键就绪
