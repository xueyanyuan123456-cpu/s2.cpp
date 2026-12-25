@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist s2-pro-q8_0.gguf (
  echo 还没有模型文件，请先运行 download-model.bat 下载模型。
  pause
  exit /b 1
)
echo 启动本地语音服务：http://127.0.0.1:3030 （Ctrl+C 停止）
s2.exe --vulkan 0 --server --host 127.0.0.1 --port 3030
pause
