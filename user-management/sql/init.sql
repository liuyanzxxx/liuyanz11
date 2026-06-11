CREATE DATABASE IF NOT EXISTS user_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE user_management;

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `password` VARCHAR(100) NOT NULL COMMENT '密码',
    `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 初始管理员账号 admin / admin123
INSERT INTO `user` (`username`, `password`, `email`, `phone`, `status`) VALUES
('admin', 'admin123', 'admin@example.com', '13800000000', 1),
('zhangsan', 'zhang123', 'zhangsan@example.com', '13800000001', 1),
('lisi', 'li123', 'lisi@example.com', '13800000002', 1),
('wangwu', 'wang123', 'wangwu@example.com', '13800000003', 0),
('zhaoliu', 'zhao123', 'zhaoliu@example.com', '13800000004', 1);
