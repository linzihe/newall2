@echo off
chcp 65001 >nul
title The Allunity Order - 启动中...

cd /d "%~dp0"

echo.
echo ========================================
echo    The Allunity Order
echo    正在启动，请稍候...
echo ========================================
echo.

REM 检查并安装依赖
if not exist "node_modules" (
    echo [1/2] 正在安装依赖（首次运行需要几分钟）...
    call npm install --silent
) else if not exist "node_modules\.bin\vite.cmd" (
    echo [1/2] 正在修复依赖...
    call npm install --silent
) else (
    echo [1/2] 依赖检查完成
)

echo [2/2] 正在启动服务器...
echo.
echo ========================================
echo   服务器启动后会自动打开浏览器
echo   按 Ctrl+C 可以停止服务器
echo ========================================
echo.

call npm run dev

pause

