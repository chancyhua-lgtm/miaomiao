# 小黑猫桌面宠物 MVP

这是一个无需安装额外运行环境的 Windows 桌面宠物。它会沿任务栏上方走动，并随机停下来打滚。

## 使用

1. 将整个 `black-cat-desktop-pet` 文件夹复制到：
   `C:\Users\A\Dropbox\00_OFFICE ADMIN\12_PERSONAL`
2. 双击 `start.bat`。
3. 按住小黑猫可以拖动；右键可暂停、立即打滚或退出。

如果 Windows 首次弹出安全提示，选择“仍要运行”。程序只读取同目录下的 PNG 动画帧，不联网、不写注册表。

如果启动失败，请双击 `debug.bat`。诊断窗口不会自动关闭，并会在 `%TEMP%` 目录生成 `BlackCatPet-startup.log`。

## MVP 范围

- 透明、无边框、始终置顶
- 8 帧走路动画，碰到屏幕边缘自动转身
- 8 帧打滚动画，随机触发，也可右键触发
- 鼠标拖动、暂停与退出

## 文件

- `BlackCatPet.ps1`：应用逻辑
- `start.bat`：双击启动入口，使用纯英文文件内容避免 Windows 编码问题
- `debug.bat`：启动失败时显示原始错误并生成日志
- `assets/`：走路与打滚动画帧

## 可选：开机启动

按 `Win + R`，输入 `shell:startup`，把 `启动小黑猫.bat` 的快捷方式放进打开的文件夹。
