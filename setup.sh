#!/bin/bash

# 启动 MySQL
sudo service mysql start

# 等待 MySQL 启动
echo "等待 MySQL 启动..."
sleep 5

# 初始化数据库
echo "初始化数据库..."
mysql -u root -proot < /workspaces/education-management-system/init.sql

# 修改 application.properties 以使用 Codespaces 的 MySQL
echo "配置数据库连接..."
cat > /workspaces/education-management-system/src/main/resources/application.properties << 'EOF'
spring.application.name=education-management-system
server.port=8080

# 数据库配置
spring.datasource.url=jdbc:mysql://localhost:3306/education_db?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
spring.datasource.username=root
spring.datasource.password=root
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA配置
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect

# Thymeleaf配置
spring.thymeleaf.prefix=classpath:/templates/
spring.thymeleaf.suffix=.html
spring.thymeleaf.mode=HTML
spring.thymeleaf.encoding=UTF-8
spring.thymeleaf.cache=false

# 静态资源配置
spring.web.resources.static-locations=classpath:/static/
EOF

echo "环境配置完成！"
echo ""
echo "现在可以运行以下命令启动应用："
echo "  mvn spring-boot:run"
