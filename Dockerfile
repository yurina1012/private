# 基础镜像
FROM python:3.13-slim

# 设置时区为 Asia/Shanghai
ENV TZ=Asia/Shanghai
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

WORKDIR /app

# 仅复制依赖文件用于缓存层
COPY requirements.txt .

# Python 依赖 
RUN pip install -r requirements.txt

# 复制其余代码
COPY . .

# 默认启动命令
CMD ["python", "web.py"]
