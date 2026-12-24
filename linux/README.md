# Linux 版：RICOH MP 6055 CUPS/IPP 安装器

这是一个**driverless（无专有驱动）** Linux 安装脚本：通过 CUPS 的 IPP Everywhere 队列使用理光 MP 6055，不打包 Windows `.inf/.dll/.exe` 驱动，也不包含实验室凭据或私网扫描结果。

## 使用

确保 Linux 电脑与打印机网络互通，然后运行：

```bash
chmod +x install-ricoh-mp6055.sh
./install-ricoh-mp6055.sh <printer-ip-or-hostname> RICOH_MP_6055
```

- 第一个参数：打印机 IP 或主机名（必填）
- 第二个参数：本机 CUPS 队列名；默认 `RICOH_MP_6055`
- 脚本不会安装软件包。若没有 `lpadmin`，请先按发行版文档安装并启动 CUPS。
- 这要求打印机已启用 IPP（通常是 `ipp://<IP>/ipp/print`）。

## 检查与打印

```bash
lpstat -p RICOH_MP_6055 -v
lp -d RICOH_MP_6055 document.pdf
lpstat -W not-completed
```

## 常见问题

- `Could not create the queue`：先确认 IP、网线/Wi-Fi、VLAN、防火墙，并尝试在浏览器打开 `http://<IP>/`。
- 发现 IPP 被关闭或设备不支持 driverless：在打印机网络设置中启用 IPP；不要把 Windows 驱动文件直接用于 Linux。
- 本脚本只创建/更新指定队列，不设置默认打印机，不发送测试页，不删除已有队列。

## 许可与范围

脚本仅包含本项目新写的安装逻辑；理光商标和打印机固件仍归其各自权利人所有。请遵守所在组织的网络和设备使用政策。
