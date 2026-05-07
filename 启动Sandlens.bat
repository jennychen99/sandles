@echo off
echo ===============================================
echo          正在启动 Sandlens 心灵沙盒
echo ===============================================
echo.

cd /d "C:\Users\chenj\Desktop\心理app\陈臭宝"
set PATH=C:\NodeJS;%PATH%

echo 正在启动服务器，请稍候...
echo.
echo 服务器启动后，请在浏览器中访问：
echo http://localhost:3000
echo.
echo ===============================================
echo 注意：请勿关闭此窗口！
echo ===============================================

npm run dev