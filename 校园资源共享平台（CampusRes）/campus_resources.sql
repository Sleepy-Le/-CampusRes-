/*
 Navicat Premium Data Transfer

 Source Server         : web
 Source Server Type    : MySQL
 Source Server Version : 80036
 Source Host           : localhost:3306
 Source Schema         : campus_resources

 Target Server Type    : MySQL
 Target Server Version : 80036
 File Encoding         : 65001

 Date: 11/06/2026 17:12:34
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for articles
-- ----------------------------
DROP TABLE IF EXISTS `articles`;
CREATE TABLE `articles`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `category_id` int NULL DEFAULT NULL,
  `author_id` int NULL DEFAULT NULL,
  `view_count` int NULL DEFAULT 0,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `category_id`(`category_id` ASC) USING BTREE,
  INDEX `author_id`(`author_id` ASC) USING BTREE,
  CONSTRAINT `articles_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `articles_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of articles
-- ----------------------------
INSERT INTO `articles` VALUES (1, '如何正确下载 Steam（官方渠道与安全指南）', '# Steam 官方下载指南\r\n\r\n## 一、正确域名\r\nSteam 唯一官方网站为：\r\n**`https://store.steampowered.com`**\r\n\r\n⚠️ **警惕钓鱼网站**：常见假冒域名如 `steamcomunnity.com`、`steam-power.com` 等，切勿登录。\r\n\r\n## 二、下载步骤\r\n1. 访问官网 → 点击右上角 **“安装 Steam”**。\r\n2. 下载 `SteamSetup.exe`（约 2MB）。\r\n3. 运行安装程序，选择安装路径（建议非系统盘）。\r\n4. 等待安装完成后自动更新。\r\n5. 注册账号（或登录已有账号）。\r\n\r\n## 三、注意事项\r\n- 不要从第三方网站下载“绿色版”、“免安装版”，可能捆绑木马。\r\n- 开启手机令牌（Steam Guard）保护账号。\r\n- 下载游戏时注意网络稳定，建议使用有线连接。\r\n\r\n## 四、常见问题\r\n- **下载慢**：更换下载地区（设置 → 下载 → 下载地区）。\r\n- **无法登录**：检查网络或重置密码。', 1, 39, 1, '2026-06-09 15:23:50');
INSERT INTO `articles` VALUES (2, 'VPN 原理详解：什么是VPN？它是如何工作的？', '# VPN 原理详解\r\n\r\n## 一、什么是VPN？\r\nVPN（Virtual Private Network，虚拟专用网络）通过在公共网络上建立加密隧道，将设备连接到远程服务器，从而隐藏真实IP并加密传输数据。\r\n\r\n## 二、核心原理\r\n1. **隧道协议**：如 OpenVPN、WireGuard、IPsec，在公共网络（如互联网）上创建一条逻辑上的专用通道。\r\n2. **数据加密**：所有进出设备的数据都会被加密，即使被中间人截获也无法解读。\r\n3. **IP伪装**：目标网站看到的将是VPN服务器的IP地址，而非您的真实IP。\r\n\r\n## 三、工作流程示意\r\n你的设备 → 加密数据 → VPN服务器 → 解密 → 访问目标网站\r\n\r\n## 四、主要用途\r\n- 突破地域限制（访问海外内容）\r\n- 保护公共Wi-Fi下的隐私安全\r\n- 隐藏上网行为，防止流量分析\r\n\r\n## 五、VPN与游戏加速器的区别\r\n| 类型 | VPN | 游戏加速器 |\r\n|------|-----|------------|\r\n| 加密 | 全流量加密 | 通常不加密或仅部分加密 |\r\n| 目标 | 隐私与安全 | 降低延迟、减少丢包 |\r\n| 协议 | OpenVPN、WireGuard等 | 私有协议 |\r\n\r\n## 六、选择建议\r\n- 免费VPN可能存在记录日志、弹广告甚至安全风险，推荐使用信誉良好的付费服务。\r\n- 校园网可能禁止VPN，请遵守学校相关规定。\r\n\r\n> 提示：本文章仅用于技术原理学习，请勿用于非法用途。', 2, 39, 1, '2026-06-09 15:25:29');
INSERT INTO `articles` VALUES (3, 'BitTorrent 原理：种子文件与 P2P 下载机制', '# BitTorrent 原理详解\r\n\r\n## 一、什么是 BitTorrent？\r\nBitTorrent 是一种 P2P（点对点）文件分发协议，用户同时上传和下载文件片段，下载人数越多，速度越快。\r\n\r\n## 二、核心概念\r\n- **种子文件（.torrent）**：包含文件分块哈希、Tracker 地址等元数据，不包含实际内容。\r\n- **Tracker 服务器**：帮助用户发现其他下载者（Peer）的地址。\r\n- **Peer（对等方）**：参与下载/上传的节点。\r\n- **Seeder（做种者）**：已拥有完整文件并上传的节点。\r\n- **Leecher（下载者）**：尚未下载完成的节点。\r\n\r\n## 三、工作流程\r\n1. 用户获取 `.torrent` 文件或磁力链接。\r\n2. 客户端连接 Tracker（或通过 DHT）获取其他 Peer 列表。\r\n3. 从多个 Peer 同时下载不同数据块。\r\n4. 下载完成后自动成为 Seeder，为他人提供上传。\r\n\r\n## 四、DHT 网络\r\n现代 BT 客户端（如 qBittorrent、Transmission）支持 DHT（分布式哈希表），不再完全依赖 Tracker，即使 Tracker 失效也能找到 Peer。\r\n\r\n## 五、法律与安全提示\r\n- 仅用于分享合法内容（如 Linux 发行版、开源软件）。\r\n- 下载受版权保护的文件可能侵权，请遵守当地法律。\r\n- 建议使用开源 BT 客户端，避免捆绑广告或恶意软件。\r\n\r\n## 六、提升下载速度的技巧\r\n- 开启端口映射（UPnP 或手动端口转发）。\r\n- 增加最大连接数。\r\n- 选择健康度高的资源（种子数多、做种者多）。\r\n\r\n> 本文章仅用于技术原理学习，请合理使用 P2P 技术。', 3, 39, 3, '2026-06-09 15:25:56');

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES (1, 'Steam 相关', 1);
INSERT INTO `categories` VALUES (2, 'VPN与加速器', 2);
INSERT INTO `categories` VALUES (3, 'BT/种子与下载', 3);
INSERT INTO `categories` VALUES (4, 'GitHub 与开源', 4);
INSERT INTO `categories` VALUES (5, 'API 对接实战', 5);
INSERT INTO `categories` VALUES (6, '其他工具', 6);

-- ----------------------------
-- Table structure for resources
-- ----------------------------
DROP TABLE IF EXISTS `resources`;
CREATE TABLE `resources`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `category_id` int NULL DEFAULT NULL,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `file_size` bigint NULL DEFAULT 0,
  `original_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `download_count` int NULL DEFAULT 0,
  `uploader_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `category_id`(`category_id` ASC) USING BTREE,
  INDEX `uploader_id`(`uploader_id` ASC) USING BTREE,
  CONSTRAINT `resources_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `resources_ibfk_2` FOREIGN KEY (`uploader_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of resources
-- ----------------------------
INSERT INTO `resources` VALUES (5, '解决你的vpn选择困难症', '这是一篇推荐vpn的文章 快来开启你的流畅外网体验吧', 2, 'uploads/58e9e4e5-0d1f-4d42-a23a-00efc7d0d687.png', 352532, '屏幕截图 2026-06-10 162737.png', 2, 39, '2026-06-10 16:37:05');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'user',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 62 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (39, 'consider', '$2a$10$k8Q5vAEYNUQSNiHSl3rPLOmtE2eLv.5KT2ADZLbKnXa87XKNGwR.C', 'admin', '2026-05-22 10:10:58');
INSERT INTO `users` VALUES (61, 'consider2', '$2a$10$9ND.jLa4cD6itepNU3GfJ./HR/QwhDIyPGifQRPLqyEEk75UdZru.', 'user', '2026-06-09 15:08:40');

SET FOREIGN_KEY_CHECKS = 1;
