#!/bin/bash

# CoreGradeWebsite 停止脚本

echo "Stopping CoreGradeWebsite (Nginx)..."
sudo systemctl stop nginx 2>/dev/null && echo "Nginx stopped." || echo "Nginx was not running."
