-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: yihuan0uk3zbq2
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `yihuan0uk3zbq2`
--

/*!40000 DROP DATABASE IF EXISTS `yihuan0uk3zbq2`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `yihuan0uk3zbq2` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `yihuan0uk3zbq2`;

--
-- Table structure for table `bingshidangan`
--

DROP TABLE IF EXISTS `bingshidangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bingshidangan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `juzhudizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '居住地址',
  `zhuyaozhengzhuang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '主要症状',
  `jiwangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '既往史',
  `zhenduanjieguo` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '诊断结果',
  `yishengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '诊断医生',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `binglifujian` longtext COLLATE utf8mb4_unicode_ci COMMENT '病例附件',
  `binglixiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '病例详情',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='病史档案';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bingshidangan`
--

LOCK TABLES `bingshidangan` WRITE;
/*!40000 ALTER TABLE `bingshidangan` DISABLE KEYS */;
INSERT INTO `bingshidangan` VALUES (1,'2025-11-29 04:08:53','3002','吴敏','女','39','upload/bingshidangan_touxiang1.jpg,upload/bingshidangan_touxiang2.jpg,upload/bingshidangan_touxiang3.jpg','南京市秦淮区夫子庙贡院西街53号','腰痛伴左下肢麻木2周','有腰椎间盘突出病史3年，无过敏史','腰椎间盘突出症（L4-L5节段）复发','4001','高鹏','','患者后腰痛，向左下肢放射至小腿外侧，直腿抬高试验阳性，诊断为腰椎间盘突出症复发'),(2,'2025-11-29 04:08:53','3006','马军','女','25','upload/bingshidangan_touxiang2.jpg,upload/bingshidangan_touxiang3.jpg,upload/bingshidangan_touxiang4.jpg','西安市雁塔区大雁塔北广场路1号','月经紊乱半年，经期延长至10天','无慢性病史，无过敏史','功能失调性子宫出血','4008','韩磊','','患者月经周期不规律，妇科超声示性激素六项示孕激素水平偏低，诊断为功能失调性子宫出血'),(3,'2025-11-29 04:08:53','3003','徐敏','男','28','upload/bingshidangan_touxiang3.jpg,upload/bingshidangan_touxiang4.jpg,upload/bingshidangan_touxiang5.jpg','长沙市芙蓉区五一大道88号','咳嗽、咳痰10天，痰为黄色黏痰','无慢性病史，无过敏史','急性支气管炎','4003','赵宇','','患者受凉后出现咳嗽，逐渐出现黄色黏痰，诊断为急性支气管炎'),(4,'2025-11-29 04:08:53','3001','胡伟','女','30','upload/bingshidangan_touxiang4.jpg,upload/bingshidangan_touxiang5.jpg,upload/bingshidangan_touxiang6.jpg','武汉市洪山区光谷广场珞喻路726号','皮肤瘙痒、红斑3天，伴风团','无基础病史，曾对芒果过敏','急性荨麻疹','4005','郑涛','','患者接触花粉后出现全身皮肤瘙痒，随即出现红色风团，诊断为急性荨麻疹'),(5,'2025-11-29 04:08:53','3008','谢伟','男','45','upload/bingshidangan_touxiang5.jpg,upload/bingshidangan_touxiang6.jpg,upload/bingshidangan_touxiang7.jpg','青岛市市南区香港中路66号','头晕、乏力2周，活动后明显','有贫血病史2年，口服硫酸亚铁，无过敏史','缺铁性贫血（中度）','4006','马辉','','患者头晕、乏力，爬楼梯时明显，面色苍白，血清铁蛋白降低，诊断为缺铁性贫血'),(6,'2025-11-29 04:08:53','3007','孙颖','男','35','upload/bingshidangan_touxiang6.jpg,upload/bingshidangan_touxiang7.jpg,upload/bingshidangan_touxiang8.jpg','合肥市庐阳区长江中路98号','腹胀、食欲不振1个月，伴体重下降3kg','无慢性病史，无过敏史','功能性消化不良','4007','李芳','','患者出现上腹部腹胀，餐后明显，食欲不振，体重轻度下降，诊断为功能性消化不良'),(7,'2025-11-29 04:08:53','3004','黄军','女','33','upload/bingshidangan_touxiang7.jpg,upload/bingshidangan_touxiang8.jpg,upload/bingshidangan_touxiang1.jpg','广州市天河区天河路385号','咽痛、发热1天，体温38.9℃','无基础病史，青霉素过敏','急性化脓性扁桃体炎','4002','张颖','','患者受凉后出现咽痛，咽部检查见扁桃体肿大、表面有脓性分泌物，给予阿奇霉素分散片口服'),(8,'2025-11-29 04:08:53','3005','何敏','女','46','upload/bingshidangan_touxiang8.jpg,upload/bingshidangan_touxiang1.jpg,upload/bingshidangan_touxiang2.jpg','重庆市渝中区解放碑邹容路151号','左侧膝关节疼痛1周，运动后加重','无慢性病史，无过敏史','左膝关节韧带损伤（轻度）','4004','胡斌','','患者打篮球时扭伤左膝，出现疼痛膝关节内侧副韧带轻度损伤，无骨折，诊断为左膝关节韧带损伤');
/*!40000 ALTER TABLE `bingshidangan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `isread` int(11) DEFAULT '0' COMMENT '已读/未读(1:已读,0:未读)',
  `uname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `uimage` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户头像',
  `type` int(11) DEFAULT '1' COMMENT '内容类型(1:文本,2:图片,3:视频,4:文件,5:表情)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ai问诊';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2025-11-29 04:08:53',1,1,'提问1','回复1',1,1,'用户名1','upload/chat_uimage1.jpg,upload/chat_uimage2.jpg,upload/chat_uimage3.jpg',1),(2,'2025-11-29 04:08:53',2,2,'提问2','回复2',2,2,'用户名2','upload/chat_uimage2.jpg,upload/chat_uimage3.jpg,upload/chat_uimage4.jpg',2),(3,'2025-11-29 04:08:53',3,3,'提问3','回复3',3,3,'用户名3','upload/chat_uimage3.jpg,upload/chat_uimage4.jpg,upload/chat_uimage5.jpg',3),(4,'2025-11-29 04:08:53',4,4,'提问4','回复4',4,4,'用户名4','upload/chat_uimage4.jpg,upload/chat_uimage5.jpg,upload/chat_uimage6.jpg',4),(5,'2025-11-29 04:08:53',5,5,'提问5','回复5',5,5,'用户名5','upload/chat_uimage5.jpg,upload/chat_uimage6.jpg,upload/chat_uimage7.jpg',5),(6,'2025-11-29 04:08:53',6,6,'提问6','回复6',6,6,'用户名6','upload/chat_uimage6.jpg,upload/chat_uimage7.jpg,upload/chat_uimage8.jpg',6),(7,'2025-11-29 04:08:53',7,7,'提问7','回复7',7,7,'用户名7','upload/chat_uimage7.jpg,upload/chat_uimage8.jpg,upload/chat_uimage1.jpg',7),(8,'2025-11-29 04:08:53',8,8,'提问8','回复8',8,8,'用户名8','upload/chat_uimage8.jpg,upload/chat_uimage1.jpg,upload/chat_uimage2.jpg',8);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chatmessage`
--

DROP TABLE IF EXISTS `chatmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chatmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `isread` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chatmessage`
--

LOCK TABLES `chatmessage` WRITE;
/*!40000 ALTER TABLE `chatmessage` DISABLE KEYS */;
/*!40000 ALTER TABLE `chatmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(12,'qianfan','{\"accessKey\":\"9dd9b2ea56b042c6a468bfeada1209a3\",\"accessSecretKey\":\"45a0aa98b86b4c54b9dc8ede3cc67274\"}',NULL,2),(13,'aliyun','{\"accessKeyId\":\"LTAI5tFUSkPQR7FpEY8U7tY7\",\"accessKeySecret\":\"ZJrNPnyem4IT5HGOWPxl8nx7GRINw9\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(29,'appLoginBackgroundImg','',NULL,3),(30,'appRegisterBackgroudImg','',NULL,3),(31,'appLoginLogo','',NULL,3),(32,'appRegLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dianzibingli`
--

DROP TABLE IF EXISTS `dianzibingli`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dianzibingli` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `binglibianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '病历编号',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `binglifengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '病历封面',
  `jiuzhenriqi` datetime DEFAULT NULL COMMENT '就诊日期',
  `zhusu` longtext COLLATE utf8mb4_unicode_ci COMMENT '主诉',
  `xianbingshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '现病史',
  `jiwangshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '既往史',
  `guominshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '过敏史',
  `gerenshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '个人史',
  `jiazushi` longtext COLLATE utf8mb4_unicode_ci COMMENT '家族史',
  `jianchabaogao` longtext COLLATE utf8mb4_unicode_ci COMMENT '检查报告',
  `jianchajieguo` longtext COLLATE utf8mb4_unicode_ci COMMENT '检查结果',
  `zhenduanjielun` longtext COLLATE utf8mb4_unicode_ci COMMENT '诊断结论',
  `hulijianyi` longtext COLLATE utf8mb4_unicode_ci COMMENT '护理建议',
  `yishengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生账号',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `keshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室',
  `zhicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '职称',
  `zhuanzhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '专长',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `binglibianhao` (`binglibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='电子病历';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dianzibingli`
--

LOCK TABLES `dianzibingli` WRITE;
/*!40000 ALTER TABLE `dianzibingli` DISABLE KEYS */;
INSERT INTO `dianzibingli` VALUES (1,'2025-11-29 04:08:53','1111111111','3002','吴敏','39','upload/dianzibingli_10010081.jpg,upload/dianzibingli_10010082.jpg,upload/dianzibingli_10010083.jpg','2025-11-29 12:08:53','牙痛3天','3天前出现右下后牙自发痛进食冷热食物时加重无面部肿胀无发热','否认牙科疾病史否认慢性病史','无过敏史','不吸烟偶尔饮酒喜食甜食','无家族遗传疾病史','','口腔检查右下后牙龋坏牙髓活力测试敏感','龋齿牙髓炎','避免冷热酸甜刺激及时补牙治疗保持口腔清洁饭后漱口','4001','高鹏','13534567890','麻醉科','教授','口腔科种植牙修复',1,1),(2,'2025-11-29 04:08:53','2222222222','3006','马军','25','upload/dianzibingli_10010091.jpg,upload/dianzibingli_10010092.jpg,upload/dianzibingli_10010093.jpg','2025-11-29 12:08:53','头痛2天伴头晕','2天前熬夜后出现双侧太阳穴胀痛呈持续性伴轻度头晕无恶心呕吐无肢体麻木血压13585mmHg','否认高血压糖尿病等慢性病史否认手术史','青霉素过敏','吸烟10年每日约10支偶尔饮酒','祖父患有高血压','','头颅CT未见异常血压13585mmHg心率78次分','紧张性头痛血压偏高','保证充足睡眠避免熬夜低盐饮食戒烟限酒监测血压','4008','韩磊','13467890123','药剂科','副主任医师','骨科脊柱侧弯矫正',2,2),(3,'2025-11-29 04:08:53','3333333333','3003','徐敏','28','upload/dianzibingli_10010161.jpg,upload/dianzibingli_10010162.jpg,upload/dianzibingli_10010163.jpg','2025-11-29 12:08:53','皮肤瘙痒伴皮疹1天','1天前接触花粉后出现全身皮肤瘙痒躯干四肢散在红色斑丘疹无渗出无发热','否认皮肤病史否认其他慢性病史','花粉过敏尘螨过敏','不吸烟不饮酒户外工作者','无家族过敏史','','血常规嗜酸性粒细胞比例升高皮肤划痕试验阳性','过敏性皮炎','避免接触过敏原穿宽松棉质衣物外用炉甘石洗剂清淡饮食','4003','赵宇','13523456789','病理科','副研究员','儿科常见疾病诊治',3,3),(4,'2025-11-29 04:08:53','4444444444','3001','胡伟','30','upload/dianzibingli_10010071.jpg,upload/dianzibingli_10010072.jpg,upload/dianzibingli_10010073.jpg','2025-11-29 12:08:53','腹痛3天伴腹泻','3天前进食生冷食物后出现腹部隐痛位于脐周每日腹泻2-3次为稀水样便无脓血无恶心呕吐无发热','既往体健否认慢性病史否认手术史','无明确过敏史','偶尔饮酒无吸烟史饮食不规律','直系亲属无遗传疾病史','','大便常规未见白细胞血常规正常腹部触诊软无压痛','急性肠胃炎','清淡易消化饮食避免生冷油腻注意腹部保暖补充水分','4005','郑涛','13434567890','影像科','主任医师','消化内科胃肠镜检查与治疗',4,4),(5,'2025-11-29 04:08:53','5555555555','3008','谢伟','45','upload/dianzibingli_10010141.jpg,upload/dianzibingli_10010142.jpg,upload/dianzibingli_10010143.jpg','2025-11-29 12:08:53','失眠1周','1周前开始出现入睡困难每晚睡眠4-5小时多梦白天乏力无头痛无情绪低落','否认精神疾病史否认慢性病史','无过敏史','不吸烟偶尔饮酒近期工作压力大','无家族精神疾病史','','脑电图正常心理评估无异常','神经衰弱','规律作息避免熬夜睡前避免使用电子产品适当运动缓解压力','4006','马辉','13456789012','妇产科','主治医师','骨科关节置换与修复',5,5),(6,'2025-11-29 04:08:53','6666666666','3007','孙颖','35','upload/dianzibingli_10010191.jpg,upload/dianzibingli_10010192.jpg,upload/dianzibingli_10010193.jpg','2025-11-29 12:08:53','口苦口臭1个月','1个月来持续口苦口臭无腹痛无反酸食欲正常大便正常','否认消化系统疾病史否认口腔疾病史','无过敏史','吸烟5年每日15支饮酒频繁','无家族遗传疾病史','','口腔检查牙龈红肿幽门螺杆菌阳性胃镜正常','牙龈炎幽门螺杆菌感染','戒烟限酒保持口腔清洁早晚刷牙根除幽门螺杆菌治疗清淡饮食','4007','李芳','13578901234','口腔科','住院医师','皮肤科过敏性疾病诊疗',6,6),(7,'2025-11-29 04:08:53','7777777777','3004','黄军','33','upload/dianzibingli_10010031.jpg,upload/dianzibingli_10010032.jpg,upload/dianzibingli_10010033.jpg','2025-11-29 12:08:53','咳嗽5天伴咽痛','5天前受凉后出现咳嗽阵发性干咳无痰2天前出现咽痛吞咽时加重自行服用感冒灵颗粒无明显缓解无发热无呼吸困难','否认既往慢性病史否认手术外伤史','无药物食物过敏史','不吸烟不饮酒办公室职员规律作息','父亲健康母亲患有高血压','','血常规白细胞68×10^9/L胸片未见明显异常咽部充血','急性咽喉炎','清淡饮食多饮水避免辛辣刺激食物注意休息','4002','张颖','13489012345','检验科','助理医师','眼科白内障超声乳化术',7,7),(8,'2025-11-29 04:08:53','8888888888','3005','何敏','46','upload/dianzibingli_10010101.jpg,upload/dianzibingli_10010102.jpg,upload/dianzibingli_10010103.jpg','2025-11-29 12:08:53','尿频尿急2天','2天前出现尿频每日排尿8-10次尿急无尿痛无血尿无腰痛无发热','否认泌尿系统疾病史否认手术史','无过敏史','不吸烟不饮酒饮食清淡','母亲患有糖尿病','','尿常规白细胞+尿蛋白阴性肾功正常','泌尿系感染','多饮水每日饮水量2000ml以上注意个人卫生避免憋尿','4004','胡斌','13478901234','皮肤科','副教授','内分泌科糖尿病综合调理',8,8);
/*!40000 ALTER TABLE `dianzibingli` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dianzichufang`
--

DROP TABLE IF EXISTS `dianzichufang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dianzichufang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chufangbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '处方编号',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `nianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `chufangfengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '处方封面',
  `kaijushijian` datetime NOT NULL COMMENT '开具时间',
  `chufangleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '处方类型',
  `kaijujigou` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '开具机构',
  `yaopinmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品名称',
  `yaopinguige` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品规格',
  `jixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '剂型',
  `yongfayongliang` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用法用量',
  `yaopinzongliang` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品总量',
  `yaopinfeiyong` double NOT NULL COMMENT '药品费用/元',
  `yishengzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生账号',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `keshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室',
  `zhicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '职称',
  `zhuanzhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '专长',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `chufangbianhao` (`chufangbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='电子处方';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dianzichufang`
--

LOCK TABLES `dianzichufang` WRITE;
/*!40000 ALTER TABLE `dianzichufang` DISABLE KEYS */;
INSERT INTO `dianzichufang` VALUES (1,'2025-11-29 04:08:53','1111111111','3002','吴敏','39','upload/dianzichufang_孙佳1.jpg,upload/dianzichufang_孙佳2.jpg,upload/dianzichufang_孙佳3.jpg','2025-11-29 12:08:53','非处方药','儿科诊所','小儿氨酚黄那敏颗粒','2g袋','颗粒','每日3次每次1袋开水冲服','12袋',26,'4001','高鹏','13534567890','麻醉科','教授','口腔科种植牙修复',1,1,'已支付'),(2,'2025-11-29 04:08:53','2222222222','3006','马军','25','upload/dianzichufang_刘伟1.jpg,upload/dianzichufang_刘伟2.jpg,upload/dianzichufang_刘伟3.jpg','2025-11-29 12:08:53','处方药','市中心医院','硝苯地平缓释片','20mg片','片剂','每日1次每次1片晨起服','14片',42,'4008','韩磊','13467890123','药剂科','副主任医师','骨科脊柱侧弯矫正',2,2,'已支付'),(3,'2025-11-29 04:08:53','3333333333','3003','徐敏','28','upload/dianzichufang_罗婷1.jpg,upload/dianzichufang_罗婷2.jpg,upload/dianzichufang_罗婷3.jpg','2025-11-29 12:08:53','处方药','骨科医院','塞来昔布胶囊','200mg粒','胶囊','每日2次每次1粒饭后服','14粒',55,'4003','赵宇','13523456789','病理科','副研究员','儿科常见疾病诊治',3,3,'已支付'),(4,'2025-11-29 04:08:53','4444444444','3001','胡伟','30','upload/dianzichufang_赵阳1.jpg,upload/dianzichufang_赵阳2.jpg,upload/dianzichufang_赵阳3.jpg','2025-11-29 12:08:53','非处方药','便民诊所','布洛芬缓释胶囊','03g粒','胶囊','每日2次每次1粒饭后服','12粒',22,'4005','郑涛','13434567890','影像科','主任医师','消化内科胃肠镜检查与治疗',4,4,'已支付'),(5,'2025-11-29 04:08:53','5555555555','3008','谢伟','45','upload/dianzichufang_马涛1.jpg,upload/dianzichufang_马涛2.jpg,upload/dianzichufang_马涛3.jpg','2025-11-29 12:08:53','处方药','消化内科医院','奥美拉唑肠溶胶囊','20mg粒','胶囊','每日1次每次1粒饭前服','14粒',40,'4006','马辉','13456789012','妇产科','主治医师','骨科关节置换与修复',5,5,'已支付'),(6,'2025-11-29 04:08:53','6666666666','3007','孙颖','35','upload/dianzichufang_孙悦1.jpg,upload/dianzichufang_孙悦2.jpg,upload/dianzichufang_孙悦3.jpg','2025-11-29 12:08:53','处方药','妇幼保健院','葡萄糖酸钙口服液','10ml支','口服液','每日3次每次1支饭后服','30支',46,'4007','李芳','13578901234','口腔科','住院医师','皮肤科过敏性疾病诊疗',6,6,'已支付'),(7,'2025-11-29 04:08:53','7777777777','3004','黄军','33','upload/dianzichufang_何强1.jpg,upload/dianzichufang_何强2.jpg,upload/dianzichufang_何强3.jpg','2025-11-29 12:08:53','处方药','内分泌医院','二甲双胍缓释片','05g片','片剂','每日2次每次1片饭后服','28片',31,'4002','张颖','13489012345','检验科','助理医师','眼科白内障超声乳化术',7,7,'已支付'),(8,'2025-11-29 04:08:53','8888888888','3005','何敏','46','upload/dianzichufang_吴兰1.jpg,upload/dianzichufang_吴兰2.jpg,upload/dianzichufang_吴兰3.jpg','2025-11-29 12:08:53','非处方药','牙科诊所','甲硝唑含漱液','200ml瓶','含漱液','每日3次每次15ml含漱','1瓶',32,'4004','胡斌','13478901234','皮肤科','副教授','内分泌科糖尿病综合调理',8,8,'已支付');
/*!40000 ALTER TABLE `dianzichufang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusspaibanxinxi`
--

DROP TABLE IF EXISTS `discusspaibanxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusspaibanxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `score` double DEFAULT NULL COMMENT '评分',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusspaibanxinxi`
--

LOCK TABLES `discusspaibanxinxi` WRITE;
/*!40000 ALTER TABLE `discusspaibanxinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discusspaibanxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huanzhe`
--

DROP TABLE IF EXISTS `huanzhe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huanzhe` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `mobile` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='患者';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huanzhe`
--

LOCK TABLES `huanzhe` WRITE;
/*!40000 ALTER TABLE `huanzhe` DISABLE KEYS */;
INSERT INTO `huanzhe` VALUES (11,'2025-11-29 04:08:53','3002','123456','吴敏','女',39,'upload/huanzhe_touxiang1.jpg','13823888881'),(12,'2025-11-29 04:08:53','3006','123456','马军','女',25,'upload/huanzhe_touxiang2.jpg','13823888882'),(13,'2025-11-29 04:08:53','3003','123456','徐敏','男',28,'upload/huanzhe_touxiang3.jpg','13823888883'),(14,'2025-11-29 04:08:53','3001','123456','胡伟','女',30,'upload/huanzhe_touxiang4.jpg','13823888884'),(15,'2025-11-29 04:08:53','3008','123456','谢伟','男',45,'upload/huanzhe_touxiang5.jpg','13823888885'),(16,'2025-11-29 04:08:53','3007','123456','孙颖','男',35,'upload/huanzhe_touxiang6.jpg','13823888886'),(17,'2025-11-29 04:08:53','3004','123456','黄军','女',33,'upload/huanzhe_touxiang7.jpg','13823888887'),(18,'2025-11-29 04:08:53','3005','123456','何敏','女',46,'upload/huanzhe_touxiang8.jpg','13823888888');
/*!40000 ALTER TABLE `huanzhe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangdangan`
--

DROP TABLE IF EXISTS `jiankangdangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangdangan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `shengao` double DEFAULT NULL COMMENT '身高/m',
  `tizhong` double DEFAULT NULL COMMENT '体重/kg',
  `xueya` int(11) DEFAULT NULL COMMENT '血压/mmHg',
  `xinlv` int(11) DEFAULT NULL COMMENT '心率/bpm',
  `xuetang` double DEFAULT NULL COMMENT '血糖/mmol/L',
  `xueyangbaohedu` int(11) DEFAULT NULL COMMENT '血氧饱和度/%',
  `yinshixiguan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '饮食习惯',
  `yundongpinlv` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '运动频率',
  `jilushijian` date DEFAULT NULL COMMENT '记录时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康档案';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangdangan`
--

LOCK TABLES `jiankangdangan` WRITE;
/*!40000 ALTER TABLE `jiankangdangan` DISABLE KEYS */;
INSERT INTO `jiankangdangan` VALUES (1,'2025-11-29 04:08:53','3002','吴敏','女','39','upload/jiankangdangan_touxiang1.jpg,upload/jiankangdangan_touxiang2.jpg,upload/jiankangdangan_touxiang3.jpg',1.74,65,114,63,4.8,99,'有机饮食','每周5次','2025-11-29'),(2,'2025-11-29 04:08:53','3006','马军','女','25','upload/jiankangdangan_touxiang2.jpg,upload/jiankangdangan_touxiang3.jpg,upload/jiankangdangan_touxiang4.jpg',1.69,60,119,65,5.2,97,'低蛋白饮食','每周3次','2025-11-29'),(3,'2025-11-29 04:08:53','3003','徐敏','男','28','upload/jiankangdangan_touxiang3.jpg,upload/jiankangdangan_touxiang4.jpg,upload/jiankangdangan_touxiang5.jpg',1.8,90,140,85,6.5,96,'高脂饮食','每周1次','2025-11-29'),(4,'2025-11-29 04:08:53','3001','胡伟','女','30','upload/jiankangdangan_touxiang4.jpg,upload/jiankangdangan_touxiang5.jpg,upload/jiankangdangan_touxiang6.jpg',1.6,65,150,90,5.5,94,'高盐饮食','每周2次','2025-11-29'),(5,'2025-11-29 04:08:53','3008','谢伟','男','45','upload/jiankangdangan_touxiang5.jpg,upload/jiankangdangan_touxiang6.jpg,upload/jiankangdangan_touxiang7.jpg',1.66,70,138,82,6.3,95,'加工食品饮食','每周2次','2025-11-29'),(6,'2025-11-29 04:08:53','3007','孙颖','男','35','upload/jiankangdangan_touxiang6.jpg,upload/jiankangdangan_touxiang7.jpg,upload/jiankangdangan_touxiang8.jpg',1.85,75,115,68,5.2,97,'地中海饮食','每周4次','2025-11-29'),(7,'2025-11-29 04:08:53','3004','黄军','女','33','upload/jiankangdangan_touxiang7.jpg,upload/jiankangdangan_touxiang8.jpg,upload/jiankangdangan_touxiang1.jpg',1.78,73,128,75,5.3,97,'辛辣饮食','每周2次','2025-11-29'),(8,'2025-11-29 04:08:53','3005','何敏','女','46','upload/jiankangdangan_touxiang8.jpg,upload/jiankangdangan_touxiang1.jpg,upload/jiankangdangan_touxiang2.jpg',1.76,82,132,79,6.2,96,'烧烤饮食','每周1次','2025-11-29'),(9,'2025-11-29 04:13:22','3002','吴敏','女','39','upload/huanzhe_touxiang1.jpg',1.74,52,120,80,4.2,60,'营养均衡','一次','2025-11-30');
/*!40000 ALTER TABLE `jiankangdangan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `keshixinxi`
--

DROP TABLE IF EXISTS `keshixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `keshixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `keshi` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室信息',
  `keshileixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室类型',
  `keshiweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室位置',
  `keshijianjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '科室简介',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='科室信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `keshixinxi`
--

LOCK TABLES `keshixinxi` WRITE;
/*!40000 ALTER TABLE `keshixinxi` DISABLE KEYS */;
INSERT INTO `keshixinxi` VALUES (1,'2025-11-29 04:08:53','麻醉科','辅助','手术楼1层','为手术提供专业麻醉服务'),(2,'2025-11-29 04:08:53','药剂科','辅助','门诊楼地下1层','负责医院药品调配与管理'),(3,'2025-11-29 04:08:53','病理科','辅助','医技楼3层','提供病理诊断与研究服务'),(4,'2025-11-29 04:08:53','影像科','辅助','医技楼2层','专业医学影像诊断中心'),(5,'2025-11-29 04:08:53','妇产科','专科','门诊楼4层','提供妇科产科全方位医疗服务'),(6,'2025-11-29 04:08:53','口腔科','专科','门诊楼6层','提供口腔疾病诊疗与美容服务'),(7,'2025-11-29 04:08:53','检验科','辅助','医技楼1层','提供临床检验与检测服务'),(8,'2025-11-29 04:08:53','皮肤科','专科','门诊楼7层','专注皮肤疾病诊治与美容项目');
/*!40000 ALTER TABLE `keshixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paibanxinxi`
--

DROP TABLE IF EXISTS `paibanxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `paibanxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yishengzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生账号',
  `yishengxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `keshi` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室',
  `zhicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '职称',
  `zhuanzhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '专长',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `zuozhenriqi` date DEFAULT NULL COMMENT '坐诊日期',
  `zuozhenshiduan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '坐诊时段',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `kejiezhenrenshu` int(11) DEFAULT NULL COMMENT '可接诊人数',
  `guahaofei` double DEFAULT NULL COMMENT '挂号费（元）',
  `gerenjieshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '个人介绍',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `totalscore` double DEFAULT '0' COMMENT '评分',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='排班信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paibanxinxi`
--

LOCK TABLES `paibanxinxi` WRITE;
/*!40000 ALTER TABLE `paibanxinxi` DISABLE KEYS */;
INSERT INTO `paibanxinxi` VALUES (1,'2025-11-29 04:08:53','4001','高鹏','13534567890','麻醉科','教授','口腔科种植牙修复','upload/paibanxinxi_touxiang1.jpg,upload/paibanxinxi_touxiang2.jpg,upload/paibanxinxi_touxiang3.jpg','2025-01-17','下午','2025-11-29 12:08:53','2025-11-29 12:08:53',14,60,'专注口腔修复领域擅长种植牙技术','是','',0,0,1),(2,'2025-11-29 04:08:53','4008','韩磊','13467890123','药剂科','副主任医师','骨科脊柱侧弯矫正','upload/paibanxinxi_touxiang2.jpg,upload/paibanxinxi_touxiang3.jpg,upload/paibanxinxi_touxiang4.jpg','2025-01-21','下午','2025-11-29 12:08:53','2025-11-29 12:08:53',20,35,'专注糖尿病甲状腺疾病等内分泌诊疗','是','',0,0,2),(3,'2025-11-29 04:08:53','4003','赵宇','13523456789','病理科','副研究员','儿科常见疾病诊治','upload/paibanxinxi_touxiang3.jpg,upload/paibanxinxi_touxiang4.jpg,upload/paibanxinxi_touxiang5.jpg','2025-01-22','全天','2025-11-29 12:08:53','2025-11-29 12:08:53',30,40,'具备丰富的急危重症抢救临床经验','是','',0,0,3),(4,'2025-11-29 04:08:53','4005','郑涛','13434567890','影像科','主任医师','消化内科胃肠镜检查与治疗','upload/paibanxinxi_touxiang4.jpg,upload/paibanxinxi_touxiang5.jpg,upload/paibanxinxi_touxiang6.jpg','2025-01-20','上午','2025-11-29 12:08:53','2025-11-29 12:08:53',23,38,'擅长呼吸系统慢性疾病规范化治疗','是','',0,0,4),(5,'2025-11-29 04:08:53','4006','马辉','13456789012','妇产科','主治医师','骨科关节置换与修复','upload/paibanxinxi_touxiang5.jpg,upload/paibanxinxi_touxiang6.jpg,upload/paibanxinxi_touxiang7.jpg','2025-01-14','上午','2025-11-29 12:08:53','2025-11-29 12:08:53',22,30,'专攻过敏性皮肤病诊治及脱敏治疗','是','',0,0,5),(6,'2025-11-29 04:08:53','4007','李芳','13578901234','口腔科','住院医师','皮肤科过敏性疾病诊疗','upload/paibanxinxi_touxiang6.jpg,upload/paibanxinxi_touxiang7.jpg,upload/paibanxinxi_touxiang8.jpg','2025-01-16','上午','2025-11-29 12:08:53','2025-11-29 12:08:53',19,55,'耳鼻喉科微创手术经验丰富','是','',0,0,6),(7,'2025-11-29 04:08:53','4002','张颖','13489012345','检验科','助理医师','眼科白内障超声乳化术','upload/paibanxinxi_touxiang7.jpg,upload/paibanxinxi_touxiang8.jpg,upload/paibanxinxi_touxiang1.jpg','2025-01-13','晚间','2025-11-29 12:08:53','2025-11-29 12:08:53',25,35,'儿童呼吸消化疾病诊疗经验丰富','是','',0,0,7),(8,'2025-11-29 04:08:53','4004','胡斌','13478901234','皮肤科','副教授','内分泌科糖尿病综合调理','upload/paibanxinxi_touxiang8.jpg,upload/paibanxinxi_touxiang1.jpg,upload/paibanxinxi_touxiang2.jpg','2025-01-27','下午','2025-11-29 12:08:53','2025-11-29 12:08:53',18,65,'专攻眼底病诊疗具有丰富临床经验','是','',0,0,8);
/*!40000 ALTER TABLE `paibanxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `popupremind`
--

DROP TABLE IF EXISTS `popupremind`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `popupremind` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '发布人id',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '个人' COMMENT '类型',
  `brief` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `remindtime` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='弹窗提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `popupremind`
--

LOCK TABLES `popupremind` WRITE;
/*!40000 ALTER TABLE `popupremind` DISABLE KEYS */;
INSERT INTO `popupremind` VALUES (1,'2025-11-29 04:08:53',1,'角色1','标题1','个人','简介1','内容1','2025-11-29 12:08:53'),(2,'2025-11-29 04:08:53',2,'角色2','标题2','个人','简介2','内容2','2025-11-29 12:08:53'),(3,'2025-11-29 04:08:53',3,'角色3','标题3','个人','简介3','内容3','2025-11-29 12:08:53'),(4,'2025-11-29 04:08:53',4,'角色4','标题4','个人','简介4','内容4','2025-11-29 12:08:53'),(5,'2025-11-29 04:08:53',5,'角色5','标题5','个人','简介5','内容5','2025-11-29 12:08:53'),(6,'2025-11-29 04:08:53',6,'角色6','标题6','个人','简介6','内容6','2025-11-29 12:08:53'),(7,'2025-11-29 04:08:53',7,'角色7','标题7','个人','简介7','内容7','2025-11-29 12:08:53'),(8,'2025-11-29 04:08:53',8,'角色8','标题8','个人','简介8','内容8','2025-11-29 12:08:53'),(9,'2025-11-29 04:11:07',11,'患者','用药提醒：设置用药提醒，按时接收服药通知','个人','用药提醒：设置用药提醒，按时接收服药通知','<p>用药提醒：设置用药提醒，按时接收服药通知</p>','2025-11-29 12:10:53'),(10,'2025-11-29 04:11:55',11,'huanzhe','用药提醒','个人','用药提醒：设置用药提醒，按时接收服药通知','<p><span style=\"color: rgb(0, 0, 255);\">用药提醒</span>：设置用药提醒，按时接收服药通知</p>','2025-11-29 12:11:44');
/*!40000 ALTER TABLE `popupremind` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smsregistercode`
--

DROP TABLE IF EXISTS `smsregistercode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `smsregistercode` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mobile` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `code` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '验证码',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信验证码';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smsregistercode`
--

LOCK TABLES `smsregistercode` WRITE;
/*!40000 ALTER TABLE `smsregistercode` DISABLE KEYS */;
INSERT INTO `smsregistercode` VALUES (1,'2025-11-29 04:08:53','手机1','角色1','验证码1'),(2,'2025-11-29 04:08:53','手机2','角色2','验证码2'),(3,'2025-11-29 04:08:53','手机3','角色3','验证码3'),(4,'2025-11-29 04:08:53','手机4','角色4','验证码4'),(5,'2025-11-29 04:08:53','手机5','角色5','验证码5'),(6,'2025-11-29 04:08:53','手机6','角色6','验证码6'),(7,'2025-11-29 04:08:53','手机7','角色7','验证码7'),(8,'2025-11-29 04:08:53','手机8','角色8','验证码8');
/*!40000 ALTER TABLE `smsregistercode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2025-11-29 04:11:40',11,9,'popupremind','用药提醒：设置用药提醒，按时接收服药通知',NULL,'61',NULL,NULL),(2,'2025-11-29 04:11:59',11,10,'popupremind','用药提醒',NULL,'61',NULL,NULL);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(255) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,11,'3002','huanzhe','患者','wqk6xf4x7xeet8p7eqbd5mr2d466b7c8','2025-11-29 04:10:42','2025-11-29 05:10:43'),(2,1,'admin','users','管理员','nbkr9ihjnavkhi9o3wj52gvdau27rkck','2025-11-29 04:11:25','2025-11-29 05:11:26');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2025-11-29 04:08:53','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yisheng`
--

DROP TABLE IF EXISTS `yisheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yisheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yishengzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '医生账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yishengxingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '医生姓名',
  `keshi` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '科室',
  `zhicheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '职称',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系方式',
  `zhuanzhang` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '专长',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `yishizizhi` longtext COLLATE utf8mb4_unicode_ci COMMENT '医师资质',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yishengzhanghao` (`yishengzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='医生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yisheng`
--

LOCK TABLES `yisheng` WRITE;
/*!40000 ALTER TABLE `yisheng` DISABLE KEYS */;
INSERT INTO `yisheng` VALUES (21,'2025-11-29 04:08:53','4001','123456','高鹏','麻醉科','教授','13534567890','口腔科种植牙修复','upload/yisheng_touxiang1.jpg','','是',''),(22,'2025-11-29 04:08:53','4008','123456','韩磊','药剂科','副主任医师','13467890123','骨科脊柱侧弯矫正','upload/yisheng_touxiang2.jpg','','是',''),(23,'2025-11-29 04:08:53','4003','123456','赵宇','病理科','副研究员','13523456789','儿科常见疾病诊治','upload/yisheng_touxiang3.jpg','','是',''),(24,'2025-11-29 04:08:53','4005','123456','郑涛','影像科','主任医师','13434567890','消化内科胃肠镜检查与治疗','upload/yisheng_touxiang4.jpg','','是',''),(25,'2025-11-29 04:08:53','4006','123456','马辉','妇产科','主治医师','13456789012','骨科关节置换与修复','upload/yisheng_touxiang5.jpg','','是',''),(26,'2025-11-29 04:08:53','4007','123456','李芳','口腔科','住院医师','13578901234','皮肤科过敏性疾病诊疗','upload/yisheng_touxiang6.jpg','','是',''),(27,'2025-11-29 04:08:53','4002','123456','张颖','检验科','助理医师','13489012345','眼科白内障超声乳化术','upload/yisheng_touxiang7.jpg','','是',''),(28,'2025-11-29 04:08:53','4004','123456','胡斌','皮肤科','副教授','13478901234','内分泌科糖尿病综合调理','upload/yisheng_touxiang8.jpg','','是','');
/*!40000 ALTER TABLE `yisheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zaixianyuyue`
--

DROP TABLE IF EXISTS `zaixianyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zaixianyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yishengzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生账号',
  `yishengxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `lianxifangshi` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `keshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科室',
  `zhicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '职称',
  `zhuanzhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '专长',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `zuozhenriqi` date DEFAULT NULL COMMENT '坐诊日期',
  `zuozhenshiduan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '坐诊时段',
  `kejiezhenrenshu` int(11) DEFAULT NULL COMMENT '预约人数',
  `guahaofei` double DEFAULT NULL COMMENT '挂号费（元）',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='在线预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zaixianyuyue`
--

LOCK TABLES `zaixianyuyue` WRITE;
/*!40000 ALTER TABLE `zaixianyuyue` DISABLE KEYS */;
INSERT INTO `zaixianyuyue` VALUES (1,'2025-11-29 04:08:53','4001','高鹏','13534567890','麻醉科','教授','口腔科种植牙修复','upload/zaixianyuyue_touxiang1.jpg,upload/zaixianyuyue_touxiang2.jpg,upload/zaixianyuyue_touxiang3.jpg','2025-01-17','下午',14,60,'2025-11-29 12:08:53','2025-11-29 12:08:53','3002','吴敏','39','已支付'),(2,'2025-11-29 04:08:53','4008','韩磊','13467890123','药剂科','副主任医师','骨科脊柱侧弯矫正','upload/zaixianyuyue_touxiang2.jpg,upload/zaixianyuyue_touxiang3.jpg,upload/zaixianyuyue_touxiang4.jpg','2025-01-21','下午',20,35,'2025-11-29 12:08:53','2025-11-29 12:08:53','3006','马军','25','已支付'),(3,'2025-11-29 04:08:53','4003','赵宇','13523456789','病理科','副研究员','儿科常见疾病诊治','upload/zaixianyuyue_touxiang3.jpg,upload/zaixianyuyue_touxiang4.jpg,upload/zaixianyuyue_touxiang5.jpg','2025-01-22','全天',30,40,'2025-11-29 12:08:53','2025-11-29 12:08:53','3003','徐敏','28','已支付'),(4,'2025-11-29 04:08:53','4005','郑涛','13434567890','影像科','主任医师','消化内科胃肠镜检查与治疗','upload/zaixianyuyue_touxiang4.jpg,upload/zaixianyuyue_touxiang5.jpg,upload/zaixianyuyue_touxiang6.jpg','2025-01-20','上午',23,38,'2025-11-29 12:08:53','2025-11-29 12:08:53','3001','胡伟','30','已支付'),(5,'2025-11-29 04:08:53','4006','马辉','13456789012','妇产科','主治医师','骨科关节置换与修复','upload/zaixianyuyue_touxiang5.jpg,upload/zaixianyuyue_touxiang6.jpg,upload/zaixianyuyue_touxiang7.jpg','2025-01-14','上午',22,30,'2025-11-29 12:08:53','2025-11-29 12:08:53','3008','谢伟','45','已支付'),(6,'2025-11-29 04:08:53','4007','李芳','13578901234','口腔科','住院医师','皮肤科过敏性疾病诊疗','upload/zaixianyuyue_touxiang6.jpg,upload/zaixianyuyue_touxiang7.jpg,upload/zaixianyuyue_touxiang8.jpg','2025-01-16','上午',19,55,'2025-11-29 12:08:53','2025-11-29 12:08:53','3007','孙颖','35','已支付'),(7,'2025-11-29 04:08:53','4002','张颖','13489012345','检验科','助理医师','眼科白内障超声乳化术','upload/zaixianyuyue_touxiang7.jpg,upload/zaixianyuyue_touxiang8.jpg,upload/zaixianyuyue_touxiang1.jpg','2025-01-13','晚间',25,35,'2025-11-29 12:08:53','2025-11-29 12:08:53','3004','黄军','33','已支付'),(8,'2025-11-29 04:08:53','4004','胡斌','13478901234','皮肤科','副教授','内分泌科糖尿病综合调理','upload/zaixianyuyue_touxiang8.jpg,upload/zaixianyuyue_touxiang1.jpg,upload/zaixianyuyue_touxiang2.jpg','2025-01-27','下午',18,65,'2025-11-29 12:08:53','2025-11-29 12:08:53','3005','何敏','46','已支付');
/*!40000 ALTER TABLE `zaixianyuyue` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-29 12:44:35
