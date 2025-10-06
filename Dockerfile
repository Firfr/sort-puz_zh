FROM lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY . /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5155" ]

# 暴露端口
EXPOSE 5155

LABEL 原项目地址="https://github.com/yqianjiang/sort-puz"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/sort-puz_zh"
LABEL Gitee主页="https://gitee.com/firfe/sort-puz_zh"

# docker buildx build --platform linux/amd64 --tag firfe/sort-puz_zh:2025.10.06 --load .
# docker buildx build --platform linux/arm64 --tag firfe/sort-puz_zh:2025.10.06-arm64 --load .
