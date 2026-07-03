# 方案文本频道简报网页表

这是方案文本频道简报的 GitHub Pages 静态发布目录。

## 访问

GitHub Pages 开启后，访问仓库 Pages 首页会自动跳转到 `formula.html`。

## 每日更新

每日任务更新本地表格并重新生成 `..\web-table-poc\luckysheet-data.js` 后，在本目录运行：

```powershell
.\publish.ps1 -Message "Update report data 2026-07-02"
```

脚本会同步 `formula.html` 和 `luckysheet-data.js`，提交并推送到 GitHub。GitHub Pages 部署完成后，公网链接数据自动更新。
