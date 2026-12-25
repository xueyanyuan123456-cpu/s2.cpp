s2.cpp Windows 便携版（Fish Audio S2-Pro 量化 GGUF 本地推理）
================================================================

纯便携：不安装、不写注册表、配置与声音档案都在本文件夹内。
删掉整个文件夹即卸载干净。

使用步骤
--------
1. 双击 download-model.bat 下载模型 s2-pro-q8_0.gguf（约 5.6GB，
   支持断点续传；也可以手动下载后把文件放到本文件夹）。
2. 双击 start-server.bat 启动本地服务（Vulkan 显卡加速，
   http://127.0.0.1:3030），或用命令行直接合成：

   s2.exe --vulkan 0 --prompt-audio 参考.wav --prompt-text "参考音频的文字" --text "要说的话" --output out.wav

3. 克隆好的声音档案保存在 voices\ 文件夹，可用 --voice 名字 复用。

说明
----
- 需要支持 Vulkan 的显卡驱动（AMD/NVIDIA/Intel 正常安装驱动即可），
  不需要安装 Vulkan SDK 或 VC++ 运行库。
- 默认模型、tokenizer、voices、输出文件都按 s2.exe 所在目录解析，
  从任何位置启动都不会找不到文件。
- 模型文件与程序分开：更新程序不用重下模型。
- 本引擎为社区 alpha 项目，效果与速度以实机为准。

许可
----
模型权重与引擎源码遵循 Fish Audio Research License（非商用），
详见 LICENSE.md。
This model is licensed under the Fish Audio Research License,
Copyright (c) 39 AI, INC. All Rights Reserved.
