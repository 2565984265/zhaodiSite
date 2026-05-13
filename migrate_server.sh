#!/bin/bash
# BookSpeak 网站迁移脚本 - 在服务器上执行

# 备份
cp -r /var/www/html /var/www/html_backup_$(date +%s)

# 创建 garden 目录
mkdir -p /var/www/html/garden

# 移动所有 .html 文件（除了新的导航页和404页）
for f in /var/www/html/*.html; do
  name=$(basename "$f")
  if [ "$name" != "index.html" ] && [ "$name" != "404.html" ]; then
    mv "$f" /var/www/html/garden/
  fi
done

# 移动静态资源
mv /var/www/html/static /var/www/html/garden/ 2>/dev/null || true
mv /var/www/html/tags /var/www/html/garden/ 2>/dev/null || true
mv /var/www/html/index.css /var/www/html/garden/ 2>/dev/null || true
mv /var/www/html/index.xml /var/www/html/garden/ 2>/dev/null || true
mv /var/www/html/postscript.js /var/www/html/garden/ 2>/dev/null || true
mv /var/www/html/prescript.js /var/www/html/garden/ 2>/dev/null || true
mv /var/www/html/sitemap.xml /var/www/html/garden/ 2>/dev/null || true

# 移动 ._ 资源文件
for f in /var/www/html/._*; do
  [ -e "$f" ] && mv "$f" /var/www/html/garden/
done

# 复制新导航页
cp /tmp/zhaodi-index.html /var/www/html/index.html

# 创建 bookspeak 占位页
mkdir -p /var/www/html/bookspeak
cat > /var/www/html/bookspeak/index.html << 'BOOKSPEAK_EOF'
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>BookSpeak — 开发中</title>
  <style>
    body { font-family: sans-serif; background: #0a0a0a; color: #e0e0e0; display: flex; align-items: center; justify-content: center; min-height: 100vh; text-align: center; }
    .box { max-width: 400px; }
    h1 { font-size: 1.5rem; margin-bottom: 12px; }
    p { color: #888; line-height: 1.6; }
    a { color: #aaa; }
  </style>
</head>
<body>
  <div class="box">
    <h1>📚 BookSpeak</h1>
    <p>通过阅读一本书学英语<br>开源项目开发中……</p>
    <p><a href="https://github.com/2565984265/bookspeak">GitHub 仓库</a></p>
    <p><a href="/">← 返回主页</a></p>
  </div>
</body>
</html>
BOOKSPEAK_EOF

# 修正权限
chown -R www-data:www-data /var/www/html

echo "MIGRATION_OK"
