# After Yashan · The United Provinces of Hanzhou

**崖山之后 · 澳宋传　汉洲联省共和国**

[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3464386853) · Victoria 3 1.15.* · 简体中文 / English

![Hanzhou](banners/sea.jpg)

1836 年，一场选举风波将汉洲联省共和国推到十字路口。你可以拓殖周饶、经略南洋，或率舰队重返中原。

In 1836, a dispute over voting rights divides a republic founded by Song exiles in Australia. Settle Zhourao, govern Nanyang or sail back to China.

## 安装 / Installation

推荐订阅创意工坊。手动安装时，先安装 Git LFS，在 Victoria 3 的 `Documents/Paradox Interactive/Victoria 3/mod/` 目录下运行以下命令。若已有同名文件夹，请先备份并使用其他目录名。仓库根目录就是模组目录，内含 `.metadata`。启动器中一次只启用一个版本。

For manual installation, install Git LFS and run these commands from `Documents/Paradox Interactive/Victoria 3/mod/`. Choose an unused folder name if you already have a copy. The checkout itself is the mod folder. Enable only one copy in the launcher.

```sh
git lfs install
git clone --branch main https://github.com/UwU-epic-OwO/dayangguo.git dayangguo
cd dayangguo
git lfs pull
git lfs ls-files
```

两张地形纹理应显示星号。源码压缩包可能只含指针文件。更新前请备份本地改动，在模组目录运行 `git pull --ff-only` 和 `git lfs pull`。

Check for a star beside each of the two terrain textures. Source ZIP archives may contain pointers. Back up local edits before updating with `git pull --ff-only` followed by `git lfs pull`.

## 分支 / Branches

| 分支 / Branch | 用途 / Purpose | 本地目录 / Local folder |
| --- | --- | --- |
| [main](https://github.com/UwU-epic-OwO/dayangguo/tree/main) | 稳定版、修复与发布候选 / Stable builds, fixes and release candidates | `mod/dayangguo` |
| [develop](https://github.com/UwU-epic-OwO/dayangguo/tree/develop) | 下个版本的实验性功能 / Unfinished features for the next version | `mod/dayangguo_next` |

GitHub 稳定版可能领先于创意工坊。两个分支均可直接载入游戏。旧版目录快照见 [v1.5-pre-layout](https://github.com/UwU-epic-OwO/dayangguo/tree/v1.5-pre-layout)。[宣传图片](https://github.com/UwU-epic-OwO/dayangguo/tree/main/banners)的链接保持不变。

GitHub builds may be ahead of Steam. Both branches load directly from the repository root. The tag above preserves the earlier nested layout. For existing worktrees and release checks, see [AGENTS.md](AGENTS.md).
