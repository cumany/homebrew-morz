# Homebrew tap for Morz（墨与纸）

```bash
brew tap cumany/morz
brew install --cask morz
```

- `morz` 是**免费版**（0.1.x），永久免费、无需账号。
- 内测版（0.3.x，需要 PKmer 授权）不在这里，见 <https://pkmer.cn/products/morz/>。

## 未公证说明

安装包是固定自签名、未做 Apple 公证。cask 在安装后会尝试移除隔离标记；如果首次打开仍提示
「无法验证开发者」，右键打开，或执行：

```bash
xattr -dr com.apple.quarantine /Applications/Morz.app
```

Homebrew 6 起首次使用第三方 tap 的 cask 可能需要先信任：

```bash
brew trust --cask cumany/morz/morz
```

## 更新与卸载

```bash
brew upgrade --cask morz     # 跟 Homebrew 升级
brew uninstall --cask morz   # 卸载
brew uninstall --cask --zap morz  # 连配置、插件、主题一起清掉
```

通过 brew 安装后，建议在 设置 › 通用 关闭「自动下载更新」——应用内更新会替换
`/Applications/Morz.app`，brew 记录的版本会滞后（不影响使用）。

`--zap` 不会删除「库」里的笔记（在 WebKit 数据目录），需要时请先在应用内导出。
