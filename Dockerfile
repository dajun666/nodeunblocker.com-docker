# 使用官方 Node.js 镜像
FROM node:20

# 设置工作目录
WORKDIR /app

# 复制 package.json 并安装依赖
COPY package*.json ./
RUN npm install --production

# 复制源代码
COPY . .

# 暴露端口
EXPOSE 8080

# 启动应用（多核模式可用 npm start）
CMD ["npm", "start"]

