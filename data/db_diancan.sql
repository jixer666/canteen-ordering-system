/*
 Navicat Premium Dump SQL

 Source Server         : 本地MySQL
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : db_diancan

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 27/03/2026 21:15:20
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for activity
-- ----------------------------
DROP TABLE IF EXISTS `activity`;
CREATE TABLE `activity`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主建',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '活动名',
  `createTime` datetime NULL DEFAULT NULL COMMENT '活动创建时间',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '内容',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '封面',
  `status` int NULL DEFAULT NULL COMMENT '活动有效状态,0无效，1有效',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '活动' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of activity
-- ----------------------------
INSERT INTO `activity` VALUES (10, '感恩回顾，全场八折', '2026-03-27 20:57:25', '即日起，所有菜品一律八折', 'http://localhost:80//image/dish/20260327085724000000115.png', 1);

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '内容',
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主建',
  `grade` int NULL DEFAULT NULL COMMENT '评星',
  `createTime` datetime NULL DEFAULT NULL COMMENT '发表时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES ('店主人很好，菜品量很足', 3, 5, '2026-03-27 20:58:05');

-- ----------------------------
-- Table structure for t_admin
-- ----------------------------
DROP TABLE IF EXISTS `t_admin`;
CREATE TABLE `t_admin`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userName` varchar(22) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `password` varchar(22) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_admin
-- ----------------------------
INSERT INTO `t_admin` VALUES (1, 'admin', '123456');

-- ----------------------------
-- Table structure for t_category
-- ----------------------------
DROP TABLE IF EXISTS `t_category`;
CREATE TABLE `t_category`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `label` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `value` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `count` int NULL DEFAULT NULL,
  `sele_quantity` int NULL DEFAULT 0,
  `cid` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_category
-- ----------------------------
INSERT INTO `t_category` VALUES (1, '素菜类', '素菜类', 0, 0, 'a20260327083738000000883');
INSERT INTO `t_category` VALUES (2, '荤菜类', '荤菜类', 0, 0, 'a20260327083745000000371');
INSERT INTO `t_category` VALUES (3, '酒水类', '酒水类', 0, 0, 'a20260327083753000000179');
INSERT INTO `t_category` VALUES (4, '零食类', '零食类', 0, 0, 'a20260327083800000000872');
INSERT INTO `t_category` VALUES (5, '水果类', '水果类', 0, 0, 'a20260327083806000000776');

-- ----------------------------
-- Table structure for t_dish
-- ----------------------------
DROP TABLE IF EXISTS `t_dish`;
CREATE TABLE `t_dish`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '菜品名称',
  `image` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '菜品图片',
  `typeId` int NULL DEFAULT NULL COMMENT '类别ID',
  `monthlysale` int NULL DEFAULT 0 COMMENT '商品销售量',
  `unitprice` decimal(6, 2) NULL DEFAULT NULL COMMENT '商品单价',
  `unit` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `quantity` int NULL DEFAULT 0 COMMENT '商品数量',
  `time` datetime NULL DEFAULT NULL COMMENT '上架时间',
  `onsale` bit(1) NULL DEFAULT NULL COMMENT 'true：上架 false：下架',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_dish
-- ----------------------------
INSERT INTO `t_dish` VALUES (1, '丝瓜核桃仁', '20260327084702000000661.jpg', 1, 0, 12.00, '份', 0, '2026-03-27 20:47:04', b'0');
INSERT INTO `t_dish` VALUES (2, '西兰花红椒杏鲍菇', '20260327084726000000334.jpg', 1, 0, 15.00, '份', 0, '2026-03-27 20:47:28', b'1');
INSERT INTO `t_dish` VALUES (3, '素烧扁豆角', '20260327084759000000893.jpg', 1, 0, 11.00, '份', 0, '2026-03-27 20:48:01', b'1');
INSERT INTO `t_dish` VALUES (4, '腊肉蒸鸡块', '20260327084854000000035.jpg', 2, 0, 26.00, '份', 0, '2026-03-27 20:48:55', b'1');
INSERT INTO `t_dish` VALUES (5, '香干炒青椒', '20260327084925000000015.jpg', 1, 0, 13.00, '', 0, '2026-03-27 20:49:26', b'1');
INSERT INTO `t_dish` VALUES (6, '凉拌鸡胸肉', '20260327084957000000012.jpg', 2, 0, 20.00, '份', 0, '2026-03-27 20:49:58', b'1');
INSERT INTO `t_dish` VALUES (7, '可乐', '20260327085103000000856.jpg', 3, 0, 3.00, '份', 0, '2026-03-27 20:51:06', b'1');
INSERT INTO `t_dish` VALUES (8, '巧克力', '20260327085328000000490.jpg', 4, 0, 29.00, '份', 0, '2026-03-27 20:53:29', b'1');
INSERT INTO `t_dish` VALUES (9, '香蕉', '20260327085404000000711.jpg', 5, 0, 4.00, '份', 0, '2026-03-27 20:54:06', b'1');
INSERT INTO `t_dish` VALUES (10, '榴莲', '20260327085434000000290.jpg', 5, 0, 20.00, '份', 0, '2026-03-27 20:54:35', b'1');

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_no` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `table_number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '桌号',
  `number_of_diners` int NULL DEFAULT NULL COMMENT '用餐人数',
  `sett_amount` decimal(6, 2) NULL DEFAULT NULL COMMENT '计算总价',
  `transac_status` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结账状态',
  `order_receiving` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '接单状态',
  `order_time` datetime NULL DEFAULT NULL COMMENT '下单时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 157 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES (154, '1774616290316286982', '1', 2, 26.00, 'success', 'rec_order', '2026-03-27 20:58:10');
INSERT INTO `t_order` VALUES (155, '1774616371282444607', '1', 2, 27.00, 'success', 'rec_order', '2026-03-27 20:59:31');
INSERT INTO `t_order` VALUES (156, '1774616397429276926', '1', 2, 32.00, 'success', 'rec_order', '2026-03-27 20:59:57');

-- ----------------------------
-- Table structure for t_order_detail
-- ----------------------------
DROP TABLE IF EXISTS `t_order_detail`;
CREATE TABLE `t_order_detail`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `mId` int NULL DEFAULT NULL COMMENT '订单主表ID',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '菜品名称',
  `quantity` int NULL DEFAULT NULL COMMENT '数量',
  `unit` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '单位',
  `image` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '菜品图片',
  `total_price` decimal(6, 2) NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `mId`(`mId` ASC) USING BTREE,
  CONSTRAINT `t_order_detail_ibfk_1` FOREIGN KEY (`mId`) REFERENCES `t_order` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 232 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_order_detail
-- ----------------------------
INSERT INTO `t_order_detail` VALUES (227, 154, '腊肉蒸鸡块', 1, '份', '20260327084854000000035.jpg', 26.00);
INSERT INTO `t_order_detail` VALUES (228, 155, '西兰花红椒杏鲍菇', 1, '份', '20260327084726000000334.jpg', 15.00);
INSERT INTO `t_order_detail` VALUES (229, 155, '丝瓜核桃仁', 1, '份', '20260327084702000000661.jpg', 12.00);
INSERT INTO `t_order_detail` VALUES (230, 156, '巧克力', 1, '份', '20260327085328000000490.jpg', 29.00);
INSERT INTO `t_order_detail` VALUES (231, 156, '可乐', 1, '份', '20260327085103000000856.jpg', 3.00);

-- ----------------------------
-- Table structure for t_table
-- ----------------------------
DROP TABLE IF EXISTS `t_table`;
CREATE TABLE `t_table`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `number` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '桌号',
  `time` datetime NULL DEFAULT NULL COMMENT '创建世间',
  `qrcode` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '二维码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_table
-- ----------------------------
INSERT INTO `t_table` VALUES (21, '001', '2026-03-27 20:15:35', '1_20260327081537000000670.png');
INSERT INTO `t_table` VALUES (22, '002', '2026-03-27 20:21:42', '1_20260327082143000000802.png');

-- ----------------------------
-- Table structure for t_unit
-- ----------------------------
DROP TABLE IF EXISTS `t_unit`;
CREATE TABLE `t_unit`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `label` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `value` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_unit
-- ----------------------------
INSERT INTO `t_unit` VALUES (5, '份', '份');

SET FOREIGN_KEY_CHECKS = 1;
