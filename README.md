# 🎬 拍摄与剪辑灵感库 (Film Inspiration Library)

把在 Instagram 等平台随手点赞的优质视频，沉淀为**可检索、可复用、手机端拍前可调用**的个人拍摄与剪辑知识库。

## 目录结构

```text
film-inspiration-library/
├── index.html              # 可视化网页入口（已适配手机端预览与勾选）
├── data.js                 # 灵感库 + 拍摄脚本统一数据文件
├── 一键上传GitHub.command   # Mac 双击即可一键同步到 GitHub
├── INDEX.md                # Markdown 总索引表
├── playbook.md             # 通用套路库
├── clips/                  # 单条视频的完整拆片卡片
├── projects/               # 我的拍摄脚本与分镜清单
└── assets/                 # 裁剪好的视频关键帧分镜图
```

## 一键上传 GitHub 并在手机预览

1. 在 GitHub 新建一个仓库（例如 `film-inspiration-library`）。
2. 在 Mac 访达中直接双击 `一键上传GitHub.command`（首次运行按提示输入一次用户名、邮箱和仓库地址，以后双击自动提交并推送）。
3. 在 GitHub 仓库页面点击 **Settings → Pages → Build and deployment**，Branch 选择 `main` + `/ (root)` 保存。
4. 约 1 分钟后即可获得专属手机预览网址，支持在 iPhone Safari「添加到主屏幕」，像原生 App 一样出门边拍边勾！
