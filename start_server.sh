#!/bin/bash

# CoreGradeWebsite 启动脚本（基于 Nginx）
# 使用方法: ./start_server.sh

PUBLIC_IP="129.204.53.196"
LOCAL_IP=$(hostname -I | awk '{print $1}')

echo "============================================"
echo "  CoreGradeWebsite Server (Nginx)"
echo "============================================"

# 确保 Nginx 配置正确
if [ ! -f /etc/nginx/sites-enabled/coregrade ]; then
    sudo rm -f /etc/nginx/sites-enabled/default
    sudo ln -sf /etc/nginx/sites-available/coregrade /etc/nginx/sites-enabled/coregrade
    echo "  Enabled coregrade site config"
fi

# 测试并重载/启动 Nginx
sudo nginx -t 2>&1 | tail -1

if systemctl is-active --quiet nginx; then
    sudo systemctl reload nginx 2>/dev/null
    echo "  Nginx reloaded"
else
    sudo systemctl start nginx
    sudo systemctl enable nginx 2>/dev/null
    echo "  Nginx started and enabled on boot"
fi

echo ""
echo "  Localhost:     http://localhost/"
echo "  LAN Network:   http://${LOCAL_IP}/"
echo "  Public Access: http://${PUBLIC_IP}/"
echo ""
echo "  Config:        /etc/nginx/sites-available/coregrade"
echo "  Access Log:    /var/log/nginx/coregrade_access.log"
echo "  Error Log:     /var/log/nginx/coregrade_error.log"
echo "============================================"
echo ""
echo "Server is running. You can close this terminal."
echo "To stop: ./stop_server.sh"
echo ""
