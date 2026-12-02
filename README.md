# 按摩椅选购指南（小白也能懂）· 2026 调研版

一个面向 PC 与移动端自适应的单页 HTML，用大白话讲清按摩椅的机芯（3D/4D）、导轨、气囊等知识，附最新款推荐、带日期的历史价格走势与「双 12 vs 618」购买时机分析。

## 内容特点
- 全部价格标注**来源与日期**，不确定处标「待核实」，附完整来源清单与免责声明，**不编造数据**。
- 纯静态、单文件 `index.html`，无外部依赖，PC / 手机自适应。

## 本地预览
直接用浏览器打开 `index.html` 即可。

## 部署与「每次迭代自动重新部署」
线上地址（GitHub Pages）：
`https://huangmingfu.github.io/massage-chair-guide/`

- 手动更新：修改 `index.html` 后，运行
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\deploy.ps1
  ```
  推送到仓库即触发 GitHub Pages 自动重新构建。
- 全自动更新：运行
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\watch-deploy.ps1
  ```
  之后每次保存 `index.html`，都会自动提交并推送，线上地址自动重新部署更新。

> 说明：价格会随时波动，页面数值为公开渠道采集的参考价，最终以品牌官方旗舰店为准。
