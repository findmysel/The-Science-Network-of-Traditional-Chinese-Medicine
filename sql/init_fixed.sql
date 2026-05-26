-- ========================================
-- 完整的数据库初始化脚本（修复版）
-- 适用于MySQL 8.0
-- ========================================

-- 删除旧数据库（如果存在）
DROP DATABASE IF EXISTS tcm_science_network;

-- 创建数据库
CREATE DATABASE tcm_science_network DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE tcm_science_network;

-- 用户表
CREATE TABLE `user` (
  `user_id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '用户编号',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '登录密码（加密存储）',
  `nickname` VARCHAR(100) DEFAULT NULL COMMENT '昵称',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
  `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像',
  `role` VARCHAR(20) DEFAULT 'user' COMMENT '角色：user-普通用户，admin-管理员',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` TINYINT DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  INDEX `idx_username` (`username`),
  INDEX `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 测试结果表
CREATE TABLE `test_result` (
  `result_id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '测试结果编号',
  `user_id` INT NOT NULL COMMENT '所属用户',
  `test_date` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '测试时间',
  `constitution_type` VARCHAR(50) NOT NULL COMMENT '体质类型',
  `score` INT DEFAULT 0 COMMENT '得分',
  `report` TEXT COMMENT '测试报告内容（JSON格式）',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `deleted` TINYINT DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`) ON DELETE CASCADE,
  INDEX `idx_user_id` (`user_id`),
  INDEX `idx_test_date` (`test_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='测试结果表';

-- 药材表
CREATE TABLE `herb` (
  `herb_id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '药材编号',
  `name` VARCHAR(100) NOT NULL COMMENT '药材名称',
  `pinyin` VARCHAR(100) DEFAULT NULL COMMENT '拼音',
  `latin_name` VARCHAR(200) DEFAULT NULL COMMENT '拉丁名',
  `category` VARCHAR(100) DEFAULT NULL COMMENT '分类',
  `effect` TEXT COMMENT '药材功效',
  `usage` TEXT COMMENT '用法用量',
  `contraindication` TEXT COMMENT '禁忌',
  `image` VARCHAR(255) DEFAULT NULL COMMENT '药材图片路径',
  `description` TEXT COMMENT '详细描述',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` TINYINT DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  INDEX `idx_name` (`name`),
  INDEX `idx_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='药材表';

-- 方剂表
CREATE TABLE `prescription` (
  `prescription_id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '方剂编号',
  `name` VARCHAR(100) NOT NULL COMMENT '方剂名称',
  `pinyin` VARCHAR(100) DEFAULT NULL COMMENT '拼音',
  `category` VARCHAR(100) DEFAULT NULL COMMENT '分类',
  `effect` TEXT COMMENT '方剂功效',
  `composition` TEXT COMMENT '组成',
  `usage` TEXT COMMENT '用法',
  `indications` TEXT COMMENT '主治',
  `contraindication` TEXT COMMENT '禁忌',
  `source` VARCHAR(200) DEFAULT NULL COMMENT '出处',
  `description` TEXT COMMENT '详细描述',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` TINYINT DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  INDEX `idx_name` (`name`),
  INDEX `idx_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='方剂表';

-- 方剂_药材关联表
CREATE TABLE `prescription_herb` (
  `id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '记录编号',
  `prescription_id` INT NOT NULL COMMENT '关联方剂',
  `herb_id` INT NOT NULL COMMENT '关联药材',
  `dosage` VARCHAR(50) DEFAULT NULL COMMENT '用量',
  `role` VARCHAR(50) DEFAULT NULL COMMENT '在方中的作用（君臣佐使）',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  FOREIGN KEY (`prescription_id`) REFERENCES `prescription`(`prescription_id`) ON DELETE CASCADE,
  FOREIGN KEY (`herb_id`) REFERENCES `herb`(`herb_id`) ON DELETE CASCADE,
  UNIQUE KEY `uk_prescription_herb` (`prescription_id`, `herb_id`),
  INDEX `idx_prescription_id` (`prescription_id`),
  INDEX `idx_herb_id` (`herb_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='方剂_药材关联表';

-- 文章表
CREATE TABLE `article` (
  `article_id` INT AUTO_INCREMENT PRIMARY KEY COMMENT '文章编号',
  `title` VARCHAR(200) NOT NULL COMMENT '文章标题',
  `content` TEXT NOT NULL COMMENT '文章内容',
  `type` VARCHAR(50) NOT NULL COMMENT '文章类型（节气养生、名医故事、中医典故等）',
  `author` VARCHAR(100) DEFAULT NULL COMMENT '作者',
  `cover_image` VARCHAR(255) DEFAULT NULL COMMENT '封面图片',
  `summary` VARCHAR(500) DEFAULT NULL COMMENT '摘要',
  `views` INT DEFAULT 0 COMMENT '浏览次数',
  `status` TINYINT DEFAULT 1 COMMENT '状态：0-下架，1-发布',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `publish_time` DATETIME DEFAULT NULL COMMENT '发布时间',
  `deleted` TINYINT DEFAULT 0 COMMENT '逻辑删除：0-未删除，1-已删除',
  INDEX `idx_type` (`type`),
  INDEX `idx_status` (`status`),
  INDEX `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章表';

-- 插入管理员用户（密码：admin123，使用MD5加密）
INSERT INTO `user` (`username`, `password`, `nickname`, `role`)
VALUES ('admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员', 'admin');

-- 插入普通测试用户（密码：123456，使用MD5加密）
INSERT INTO `user` (`username`, `password`, `nickname`, `role`)
VALUES ('testuser', 'e10adc3949ba59abbe56e057f20f883e', '测试用户', 'user');
