@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在下载模型 s2-pro-q8_0.gguf（约 5.6GB，支持断点续传）...
curl -L -C - -o s2-pro-q8_0.gguf "https://huggingface.co/rodrigomt/s2-pro-gguf/resolve/main/s2-pro-q8_0.gguf?download=true"
if errorlevel 1 (
  echo 下载失败或中断，再运行一次本脚本可断点续传。
  pause
  exit /b 1
)
echo 下载完成：%~dp0s2-pro-q8_0.gguf
pause
