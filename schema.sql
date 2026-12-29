CREATE TABLE `t_customer`  (
  `uid` int(11) NOT NULL AUTO_INCREMENT COMMENT '客户id',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '客户名',
  `password` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `salt` char(36) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '盐值',
  `gender` int(11) NULL DEFAULT NULL COMMENT '性别,0-女性，1-男性',
  `age` int(4) NULL DEFAULT NULL COMMENT '年龄',
  `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '电话',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '邮箱',
  `avatar` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `cardBank` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '开户行',
  `card` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '银行账户',
  `is_delete` int(11) NULL DEFAULT 0 COMMENT '是否删除，0-未删除，1-已删除',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`uid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_drug`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '商品id',
  `drugName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品名',
  `barCode` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '条形码',
  `referred` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '简称',
  `specifications` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '规格',
  `unit` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '单位',
  `origin` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '产地',
  `approvalNumber` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '批准文号',
  `pleasedTo` float NOT NULL COMMENT '进货价',
  `salesPrice` float NOT NULL COMMENT '售货价',
  `inventory` int(11) NOT NULL COMMENT '库存',
  `totalSales` int(11) NOT NULL COMMENT '销售总量',
  `drugNote` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品备注',
  `category_id` int(11) NOT NULL COMMENT '商品类别id',
  `is_delete` int(11) NULL DEFAULT 0 COMMENT '是否删除，0-未删除，1-已删除',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `F_category_drug`(`category_id`) USING BTREE,
  CONSTRAINT `F_category_drug` FOREIGN KEY (`category_id`) REFERENCES `t_drug_category` (`categoryId`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_drug_category`  (
  `categoryId` int(11) NOT NULL AUTO_INCREMENT COMMENT '商品类别id',
  `categoryName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品类别名',
  `note` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '备注',
  PRIMARY KEY (`categoryId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_drug_sales`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '销售id',
  `documentNo` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '销售单据号',
  `inventoryQuantity` int(11) NULL DEFAULT NULL COMMENT '销售数量',
  `price` float NULL DEFAULT NULL COMMENT '单价',
  `inventory` float NULL DEFAULT NULL COMMENT '销售金额',
  `storageTime` datetime NULL DEFAULT NULL COMMENT '销售时间',
  `drugName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品编号',
  `customer_id` int(11) NOT NULL COMMENT '客户id',
  `is_delete` int(11) NULL DEFAULT 0 COMMENT '是否删除，0-未删除，1-已删除',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `F_customer_sales`(`customer_id`) USING BTREE,
  CONSTRAINT `F_customer_sales` FOREIGN KEY (`customer_id`) REFERENCES `t_customer` (`uid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_drug_stock`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '进货id',
  `documentNo` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '入库单据号',
  `inventoryQuantity` int(11) NULL DEFAULT NULL COMMENT '入库数量',
  `price` float NULL DEFAULT NULL COMMENT '入库单价',
  `inventory` float NULL DEFAULT NULL COMMENT '入库金额',
  `storageTime` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `drug_id` int(11) NOT NULL COMMENT '商品编号',
  `supplier_id` int(11) NOT NULL COMMENT '供货商id',
  `employees_id` int(11) NOT NULL COMMENT '员工id---经办人',
  `is_delete` int(11) NULL DEFAULT 0 COMMENT '是否删除，0-未删除，1-已删除',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `F_drug_purchase`(`drug_id`) USING BTREE,
  INDEX `F_supplier_purchase`(`supplier_id`) USING BTREE,
  INDEX `F_employees_purchase`(`employees_id`) USING BTREE,
  CONSTRAINT `F_drug_purchase` FOREIGN KEY (`drug_id`) REFERENCES `t_drug` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `F_employees_purchase` FOREIGN KEY (`employees_id`) REFERENCES `t_employees` (`uid`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `F_supplier_purchase` FOREIGN KEY (`supplier_id`) REFERENCES `t_supplier` (`uid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_employees`  (
  `uid` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` char(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `salt` char(36) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '盐值',
  `gender` int(11) NULL DEFAULT NULL COMMENT '性别,0-女性，1-男性',
  `age` int(4) NULL DEFAULT NULL COMMENT '年龄',
  `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '电话',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '邮箱',
  `avatar` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `cardBank` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '开户行',
  `card` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '银行账户',
  `is_delete` int(11) NULL DEFAULT 0 COMMENT '是否删除，0-未删除，1-已删除',
  `permissions` int(4) NULL DEFAULT NULL COMMENT '权限，0-老板，1-员工',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`uid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_log_operation`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '操作人的名',
  `operation` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作',
  `table_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `time` datetime NULL DEFAULT NULL COMMENT '时间',
  `note` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '详细操作',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_sales_return`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `customerName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '客户名称',
  `drugName` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品名称',
  `salesOrder` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '销售单号',
  `returnOrder` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '退货单号',
  `drugAddress` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品产地',
  `returnTime` datetime NULL DEFAULT NULL COMMENT '退货时间',
  `employeesName` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工名称',
  `drugPrice` float NULL DEFAULT NULL COMMENT '购买商品单价',
  `number` int(11) NULL DEFAULT NULL COMMENT '退货数量',
  `returnPrice` float NULL DEFAULT NULL COMMENT '退货时金额',
  `amount` float NULL DEFAULT NULL COMMENT '退货总金额',
  `why` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '退货原因',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_stock_return`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `drugName` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商品名称',
  `stockOrder` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '进货单号',
  `returnOrder` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '退货单号',
  `drugAddress` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品产地',
  `returnTime` datetime NULL DEFAULT NULL COMMENT '退货时间',
  `employeesName` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工名称',
  `drugPrice` float NULL DEFAULT NULL COMMENT '购买商品单价',
  `number` int(11) NULL DEFAULT NULL COMMENT '退货数量',
  `returnPrice` float NULL DEFAULT NULL COMMENT '退货时金额',
  `amount` float NULL DEFAULT NULL COMMENT '退货总金额',
  `why` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '退货原因',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `t_supplier`  (
  `uid` int(11) NOT NULL AUTO_INCREMENT COMMENT '供货商id',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '厂名',
  `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '电话',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '邮箱',
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `cardBank` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '开户行',
  `card` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '银行账户',
  `is_delete` int(11) NULL DEFAULT 0 COMMENT '是否删除，0-未删除，1-已删除',
  `created_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建执行人',
  `created_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `modified_user` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改执行人',
  `modified_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`uid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;