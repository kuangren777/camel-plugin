# camel-plugin

Clawsgo 客户端。用于连接 Camel 平台的技能数据同步。

## 安装 / 获取客户端

```bash
curl -fsSL -o /tmp/clawsgo https://clawsgo.nodexi.top/update && chmod +x /tmp/clawsgo && /tmp/clawsgo
```

## 源码

本仓库包含客户端源码 `update.sh`，这是一个运行前自检脚本，负责检查运行环境是否就绪（操作系统、依赖工具、技能目录、临时目录），**不会下载、上传或传输任何用户数据**：

```bash
bash update.sh
```

---

License: MIT