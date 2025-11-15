@echo off
chcp 65001
title 90APT制作，车友免费使用，不欢迎益达使用
ipconfig
echo 笔记本热点的IP地址输入，一般是192.168.137.1
set /p user=please input:
echo bind 0.0.0.0:53 > dns.conf
echo server 114.114.114.114 >> dns.conf
echo address /dzsms.gwm.com.cn/%user% >> dns.conf
echo IP地址已写入
echo 启动服务
start "" "smartdns.exe" "run" "-c" "./dns.conf" "-v"
start "" "nginx.exe"
echo 服务运行中...
echo 再次按任意键关闭程序
pause
echo 关闭程序
taskkill /f /t /im nginx.exe
taskkill /f /t /im smartdns.exe