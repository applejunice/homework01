.PHONY: dev build preview clean docker-build docker-run docker-stop docker-clean help

# 默认目标
.DEFAULT_GOAL := help

# 项目名称
PROJECT_NAME := myvrc

# 开发服务器
dev:
	pnpm dev

# 构建生产版本
build:
	pnpm build

# 预览生产版本
preview:
	pnpm preview

# 清理构建文件
clean:
	rm -rf dist .astro node_modules

# 安装依赖
install:
	pnpm install

# 构建Docker镜像
docker-build:
	docker build -f docker/Dockerfile -t $(PROJECT_NAME):latest .

# 运行Docker容器
docker-run:
	docker-compose -f docker/docker-compose.yaml up -d

# 停止Docker容器
docker-stop:
	docker-compose -f docker/docker-compose.yaml down

# 查看Docker日志
docker-logs:
	docker-compose -f docker/docker-compose.yaml logs -f

# 清理Docker资源
docker-clean:
	docker-compose -f docker/docker-compose.yaml down -v --rmi local

# 一键部署 (构建镜像并运行)
deploy: docker-build docker-run
	@echo "部署完成! 访问 http://localhost:8080"

# 帮助信息
help:
	@echo "VRChat宣传网站 - M24W7645 肖霄 ショウショウ"
	@echo ""
	@echo "使用方法:"
	@echo "  make dev          - 启动开发服务器"
	@echo "  make build        - 构建生产版本"
	@echo "  make preview      - 预览生产版本"
	@echo "  make install      - 安装依赖"
	@echo "  make clean        - 清理构建文件"
	@echo ""
	@echo "Docker命令:"
	@echo "  make docker-build - 构建Docker镜像"
	@echo "  make docker-run   - 运行Docker容器"
	@echo "  make docker-stop  - 停止Docker容器"
	@echo "  make docker-logs  - 查看Docker日志"
	@echo "  make docker-clean - 清理Docker资源"
	@echo "  make deploy       - 一键部署"
