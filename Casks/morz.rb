cask "morz" do
  version "0.1.13"
  sha256 "afc2e62815784ca67f0d0c51f9a4d7e0c99cd7dd7ae2eefb85d426debe1fb0e2"

  url "https://count.morz.app/v#{version}/Morz_#{version}_universal.dmg?via=brew"
  name "Morz"
  desc "WYSIWYG Markdown editor with wiki links"
  homepage "https://morz.app/"

  livecheck do
    url "https://dl.morz.app/updates/free.json"
    regex(/"version"\s*:\s*"\s*v?(\d+(?:\.\d+)+)/i)
  end

  app "Morz.app"

  # 未公证期间：安装后尝试去掉隔离标记（新版 brew 的合规写法；失败不影响安装）。
  # 拿到 Developer ID 并完成公证后，删掉这段即可。
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Morz.app"],
                            chdir: ".", must_succeed: false, print_stderr: false
    end
  end

  caveats <<~EOS
    未做 Apple 公证。安装时会尝试移除隔离标记；若首次打开仍提示「无法验证开发者」，
    右键打开，或执行：
      xattr -dr com.apple.quarantine /Applications/Morz.app

    Homebrew 6 起，首次使用第三方 tap 的 cask 可能需要先信任：
      brew trust --cask cumany/morz/morz

    通过 brew 安装后建议在 设置 › 通用 关闭「自动下载更新」，否则应用内更新会替换
    /Applications/Morz.app，brew 记录的版本会滞后（不影响使用）。

    卸载：brew uninstall --cask morz
    zap（清理配置与插件/主题）：brew uninstall --cask --zap morz
    注意：--zap 不会删除「库」里的笔记（在 WebKit 数据目录），需要时请先在应用内导出。
  EOS
end
