Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6397F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JF5HOAHV;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=n7oh93OZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JiDGUvuCduJghKCMZ/wit9rh1F6SqrEb9KvKkmcfMYc=; b=JF5HOAHVMZnl/m
	7dFa06R2PiN1IG1ng8iJ8zBHU7MVva1SMQuR1eKZa+UESEyIISlw6mKWMa+CYQ6i73qX8xunMK3d8
	cO1ox+Cf3Rg9N6pot0YbLmT3mXkVKzKDb5nXdgdGRGkS08z19pMpWc7fbmq138812cuAcyt7ZcgdK
	PY1V1YJxBV/IittrXvKzdRi83lV3EmUpDnx4xwbt1QLwXqkY2Jls8erau3hTlNt2lM9ZU5EmQ/0x0
	mSGsE4ZGXn5NG2Ucye5F9t0JrXdAU+lpXOS9MCKBbH1rRGg30CVbcLxEqxcVEbzqRcvbc/pnQUSc4
	rjm8Z0Sqy7TWpx+nVcMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTau-00000000SPU-0TZr;
	Fri, 04 Dec 2026 13:45:01 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaJ-00000000RvE-3nMQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:44:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+QuBWDD7OQdMmFmavd8y1wdJqeOP5h1UIpMAhTTUvf+G09u4z7Zw1QdUIb7qOxn1mYRra804sGV57wPKowQ6ZAwE8gdC+GVolGO3XUqr1QaI/cusi6kE6/2a0G68Mr5tU2zEN8mbtZqekkdQRCPHjiQqnfF3qFP7f2s7F06f7fbWWhB8ppOXhUIZeejET8OSK0BeM2U/2Frg/tKDeN3lvhRoR9XMZ/bURJHHyebx24jMBJNgkDitKbw/E9FZAJ/vLGT4rw4Nmqev/It6xAcdkL808r5k+K8e0NbNvtfizw2ABt2GnH5cGUnMLaSUMdGa0nS6pi+y/esvZ1MckcGjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JiDGUvuCduJghKCMZ/wit9rh1F6SqrEb9KvKkmcfMYc=;
 b=JwWEsSbd7QufNKs2iaTJ7Je9xHwSUbt7T2RvlhJwDUqkwLPs5mqExPd7NLGR8ZElw3JWa9BhVZlFAagII19SQhYvpzFztIausVBiC9Z2gj6tUWLQ8dOxiN/6lt4x2tRn6Kg6CK0qVOpMTdrlRbmyzttZ06eQhqZDj/sryCKIkC0wD9F3A2NVWEVvEoa7JuZnUsBfmkZ36CeqUllvnSutyMLfkVDbOLRo8Q78+efPtdEv+BLBMQDzfvpyP7QQCbCeh5W+5uJmEanoBwvssfIgdXrAGrjGLkIGxRaWbbdfE3Im/Wysf4JxYKcF3eZDKMuQ6E6/GDE08JzulVr2hQh7Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JiDGUvuCduJghKCMZ/wit9rh1F6SqrEb9KvKkmcfMYc=;
 b=n7oh93OZ5R7UXkSAzFrVJ/8bysn6qrOXGFx12G2cR2PB/KRZug7gF7Zmq8P+lZtk9rJc4h6qNlvTdiYHds1OAoYYdR6vtOhsdVxPkphWL5gXDpM0BRe8XnJtz81UZnAWdeeACD6NJFN/DOE5rCAoIYaVDOoh4C/SX+KEakMw3oouA2LjYpxwU4C6idYaeRRVYR7oCUWA4L15y7WJPIcoXEjs/9/6Jv+Qf2Ltuc8TJRCwSR2aIGWwdWNH0m3m7iMrdfpcPh7kCSyZ2LQdJPjq0M12GlF7pB4C07cFjhU5XoKkqYNERDZ+NFaeHC/qXxZi/h8UG52i41uJDQ03n82lZQ==
Received: from DU2PR04CA0063.eurprd04.prod.outlook.com (2603:10a6:10:232::8)
 by PA1PR10MB8432.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:440::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:44:17 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::42) by DU2PR04CA0063.outlook.office365.com
 (2603:10a6:10:232::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:14 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:53 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:47 +0100
Subject: [PATCH v2 05/11] media: uapi: st: dcmipp: add description of ISP
 stats & param buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-5-73b25e8961d7@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|PA1PR10MB8432:EE_
X-MS-Office365-Filtering-Correlation-Id: 2509a926-f1e4-4757-ce5f-08df520cb120
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|261021121427099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: PtAxxwq/oZduWOfAfbJBVpJhcCpFoMfL1dI5fRGueHsdKmTjg5uPKtX1mQ8V1VkabWIM11WKkjvRDu3fKbHZFo2eQu3Fh+XwGWNlv2ATvtRFEf52A8UzLwQE2qUjta4iZ6vwi172r/wNcfKYlqShLPiVLKDwBHNkiGgV7FfAFa4T0c0VyGb1pSqrQA5n4qLvvT+hptCBzwjInUxPN8j29CpHZtHeV2tLP0KpUo5X9Hh4I4dXlPYgoxLm7GAtOzoUnmJ5FLTkFB9W76Xy5WE8au+RVhfJTFptJMGars/Cu5r6Vjwy3ZoIUhcy3stKjDKU7zEGYDgOLi0ndtkfCdGhT8JY+Kq6R6THLujqf2/aE43PIS+pzrCRBy7JinksVZuSLanewUvCsUQ/3vbnQUAeQB61g9aiQxxjLvH8+HW9kqMCvFd/sIaiDKtO9l3E3K5M493j4KX573JfJ2Xw0KEMFRl8jwd+ayJOJ+NlJiZlOmM45V9Qef7AWyWSvLADSi2W3TYJnZTKMouC/POwlVeb+biUTEygIV7Q6tg1/ZxU5JQSCM5ysvJzVHA4BMWEcSDUUVKeq2nxhfD0/AVYrI8PkmpaM3k8ZAHEwItqEzscD0flhNz+p4UkZs44sIdsp9V5zYwYlsLTqj+HzOqdwjtjYZvUQgWcgVyBK5MQBrrvB9dJQJI88JOqqNE86vBgAhtY39grAqYz22YLGKWtodjpUg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HL8ZTClGMXjAyQ/oaX1Jn8ZKOYpcyn7GBAD842BT2dfXIdUDPchvKbCDaU8WS8kb9mNzlZTE658JApeJEON2KP/fvCXA/CcMOE7Zw6ayO872w+PVyS9CKo8e+JjkkGGCJVBQMHezSWyajFC0b16dGXYszXqOg9+REWHJi9yNkWmibufC9JTpbqjWFwHkYQYC5InfqJxFt5ChhGlOf5nq4grrr1kS+D91+N9eeRuRRPbjJxU355oTLIkycVvcD5k2UaECfIQsgBErtsULmdorZ6LNsfoZDwtWUI1hp0rqDoxqd59JuB9KP2BU/jTc/24yZ873tI1a+sJeVLXIsggLHGWLX4CRssNn8AI60YzObbsxFkLyvuAZL5knSNnH5m8qDNeSOHp5L90O41Vut5+LASvhbXDc4QRMGOWBsqNvkIwGRO+NL9VSAeqH89iUcwbx
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:17.3490
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2509a926-f1e4-4757-ce5f-08df520cb120
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8432
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054424_155151_84CD26EB 
X-CRM114-Status: GOOD (  14.14  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce structures used to control DCMIPP ISP as well as gather
generated statistics.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 MAINTAINERS                                 |   1 +
 include/uapi/linux/media/st/dcmipp_config.h | 313 ++++++++++++++++++++++++++++
 2 files changed, 314 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..cbf3d071801e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16953,6 +16953,7 @@ F:	Documentation/devicetree/bindings/media/st,stm32-dcmi.yaml
 F:	Documentation/devicetree/bindings/media/st,stm32-dcmipp.yaml
 F:	drivers/media/platform/st/stm32/stm32-dcmi.c
 F:	drivers/media/platform/st/stm32/stm32-dcmipp/*
+F:	include/uapi/linux/media/st/dcmipp_config.h
 
 MEDIA INPUT INFRASTRUCTURE (V4L/DVB)
 M:	Mauro Carvalho Chehab <mchehab@kernel.org>
diff --git a/include/uapi/linux/media/st/dcmipp_config.h b/include/uapi/linux/media/st/dcmipp_config.h
index ad8d146820ea..d833ebe31d1c 100644
--- a/include/uapi/linux/media/st/dcmipp_config.h
+++ b/include/uapi/linux/media/st/dcmipp_config.h
@@ -10,7 +10,320 @@
 
 #include <linux/types.h>
 #include <linux/v4l2-controls.h>
+#include <linux/media/v4l2-isp.h>
 
 #define V4L2_CID_DCMIPP_PIXELPROC_GAMMA_CORRECTION_ENABLE	(V4L2_CID_USER_DCMIPP_BASE + 0x0)
 
+/**
+ * enum stm32_dcmipp_params_block_type - STM32 DCMIPP ISP parameters block types
+ *
+ * Block types to be used in &v4l2_isp_block_header.type of the blocks of a
+ * &struct v4l2_isp_buffer (parameters) queued on the isp-params device.
+ * Except for the DM and STAT blocks, each block can be enabled or disabled
+ * using the V4L2_ISP_PARAMS_FL_BLOCK_ENABLE / V4L2_ISP_PARAMS_FL_BLOCK_DISABLE
+ * flags. A disabled block may only contain its header. If none of these flags
+ * is set, the block is configured and its enable state is left unchanged.
+ *
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_BPR: bad pixel removal
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_BLC: black level correction
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_EX: exposure control
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_DM: demosaicing filters
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_CC: color conversion
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_CE: contrast enhancement
+ * @STM32_DCMIPP_PARAMS_BLOCK_TYPE_STAT: statistics extraction
+ */
+enum stm32_dcmipp_params_block_type {
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_BPR,
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_BLC,
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_EX,
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_DM,
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_CC,
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_CE,
+	STM32_DCMIPP_PARAMS_BLOCK_TYPE_STAT,
+};
+
+/**
+ * struct stm32_dcmipp_params_bpr - bad pixel removal
+ *
+ * @header: block header
+ * @strength: strength (aggressiveness) of the bad pixel detection (0-7)
+ * @reserved: reserved for future use, must be set to 0
+ */
+struct stm32_dcmipp_params_bpr {
+	struct v4l2_isp_block_header header;
+	__u8 strength;
+	__u8 reserved[7];
+};
+
+/**
+ * struct stm32_dcmipp_params_blc - black level correction
+ *
+ * @header: block header
+ * @blc_r: correction on the red component
+ * @blc_g: correction on the green component
+ * @blc_b: correction on the blue component
+ * @reserved: reserved for future use, must be set to 0
+ */
+struct stm32_dcmipp_params_blc {
+	struct v4l2_isp_block_header header;
+	__u8 blc_r;
+	__u8 blc_g;
+	__u8 blc_b;
+	__u8 reserved[5];
+};
+
+/**
+ * struct stm32_dcmipp_params_ex - exposure control
+ *
+ * @header: block header
+ * @shift_r: red component exposure shift (0-7)
+ * @mult_r: red component exposure multiplier
+ * @shift_g: green component exposure shift (0-7)
+ * @mult_g: green component exposure multiplier
+ * @shift_b: blue component exposure shift (0-7)
+ * @mult_b: blue component exposure multiplier
+ * @reserved: reserved for future use, must be set to 0
+ */
+struct stm32_dcmipp_params_ex {
+	struct v4l2_isp_block_header header;
+	__u8 shift_r;
+	__u8 mult_r;
+	__u8 shift_g;
+	__u8 mult_g;
+	__u8 shift_b;
+	__u8 mult_b;
+	__u8 reserved[2];
+};
+
+/**
+ * struct stm32_dcmipp_params_dm - demosaicing filters
+ *
+ * @header: block header
+ * @edge: strength of the edge detection (0-7)
+ * @lineh: strength of the horizontal line detection (0-7)
+ * @linev: strength of the vertical line detection (0-7)
+ * @peak: strength of the peak detection (0-7)
+ * @reserved: reserved for future use, must be set to 0
+ *
+ * The demosaicing block enable/disable is controlled by the
+ * dcmipp isp subdevice depending on formats applied to it.
+ * This only controls the filters applied when enabled.
+ *
+ */
+struct stm32_dcmipp_params_dm {
+	struct v4l2_isp_block_header header;
+	__u8 edge;
+	__u8 lineh;
+	__u8 linev;
+	__u8 peak;
+	__u8 reserved[4];
+};
+
+enum stm32_dcmipp_isp_cc_clamp {
+	STM32_DCMIPP_ISP_CC_CLAMP_DISABLED,
+	STM32_DCMIPP_ISP_CC_CLAMP_Y235_U240_V240,
+	STM32_DCMIPP_ISP_CC_CLAMP_YUV235,
+};
+
+/**
+ * struct stm32_dcmipp_params_cc - color conversion
+ *
+ * The matrix coefficients (@rr, @rg, @rb, @gr, @gg, @gb, @br, @bg, @bb) are
+ * signed 11-bit values in 2.8 fixed point format in two's complement.
+ * The added values (@ra, @ga, @ba) are signed 10-bit integers in two's complement.
+ * Bits above the 11 (respectively 10) bits of a value must be set to 0.
+ *
+ * @header: block header
+ * @clamp: clamp configuration (from enum stm32_dcmipp_isp_cc_clamp)
+ * @rr: row 1 col 1 value of the matrix
+ * @rg: row 1 col 2 value of the matrix
+ * @rb: row 1 col 3 value of the matrix
+ * @ra: row 1 added value of the matrix
+ * @gr: row 2 col 1 value of the matrix
+ * @gg: row 2 col 2 value of the matrix
+ * @gb: row 2 col 3 value of the matrix
+ * @ga: row 2 added value of the matrix
+ * @br: row 3 col 1 value of the matrix
+ * @bg: row 3 col 2 value of the matrix
+ * @bb: row 3 col 3 value of the matrix
+ * @ba: row 3 added value of the matrix
+ * @reserved: reserved for future use, must be set to 0
+ */
+struct stm32_dcmipp_params_cc {
+	struct v4l2_isp_block_header header;
+	__u32 clamp;
+	__u16 rr;
+	__u16 rg;
+	__u16 rb;
+	__u16 ra;
+	__u16 gr;
+	__u16 gg;
+	__u16 gb;
+	__u16 ga;
+	__u16 br;
+	__u16 bg;
+	__u16 bb;
+	__u16 ba;
+	__u32 reserved;
+};
+
+/**
+ * struct stm32_dcmipp_params_ce - contrast enhancement
+ *
+ * @header: block header
+ * @lum: 9 elements table of luminance enhancement (value 16 is neutral)
+ * @reserved: reserved for future use, must be set to 0
+ */
+struct stm32_dcmipp_params_ce {
+	struct v4l2_isp_block_header header;
+	__u8 lum[9];
+	__u8 reserved[7];
+};
+
+#define STM32_DCMIPP_ISP_STAT_PROFILE_FULL		0
+#define STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_PRE	1
+#define STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_POST	2
+
+#define STM32_DCMIPP_ISP_STAT_AVG_FILTER_NONE		0
+#define STM32_DCMIPP_ISP_STAT_AVG_FILTER_EXCL16		1
+#define STM32_DCMIPP_ISP_STAT_AVG_FILTER_EXCL32		2
+#define STM32_DCMIPP_ISP_STAT_AVG_FILTER_EXCL64		3
+
+#define STM32_DCMIPP_ISP_STAT_BIN_COMP_R		0
+#define STM32_DCMIPP_ISP_STAT_BIN_COMP_G		1
+#define STM32_DCMIPP_ISP_STAT_BIN_COMP_B		2
+#define STM32_DCMIPP_ISP_STAT_BIN_COMP_L		3
+
+/**
+ * struct stm32_dcmipp_params_stat - statistics extraction
+ *
+ * @header: block header
+ * @left: left start (in pixel) of the statistics area
+ * @top: top start (in pixel) of the statistics area
+ * @width: width (in pixel) of the statistics area
+ * @height: height (in pixel) of the statistics area
+ * @profile: statistics capture profile (STM32_DCMIPP_ISP_STAT_PROFILE_*)
+ *	     FULL: average and bins, both pre and post demosaicing
+ *	     AVERAGE_PRE: average only, pre demosaicing
+ *	     AVERAGE_POST: average only, post demosaicing
+ * @avg_filter: filter excluding pixels from the average computation
+ *		(STM32_DCMIPP_ISP_STAT_AVG_FILTER_*)
+ * @bin_comp: component used for the bins extraction
+ *	      (STM32_DCMIPP_ISP_STAT_BIN_COMP_*), L being the luminance
+ * @reserved: reserved for future use, must be set to 0
+ *
+ * A width and height of 0 (together with a left and top of 0) select the
+ * whole frame as statistics area.
+ * The statistic block is always enabled hence ENABLE/DISABLE flags
+ * are ignored.
+ */
+struct stm32_dcmipp_params_stat {
+	struct v4l2_isp_block_header header;
+	__u16 left;
+	__u16 top;
+	__u16 width;
+	__u16 height;
+	__u8 profile;
+	__u8 avg_filter;
+	__u8 bin_comp;
+	__u8 reserved[5];
+};
+
+/**
+ * union stm32_dcmipp_params_block - all the STM32 DCMIPP parameters blocks
+ *
+ * @header: common header of all blocks
+ * @bpr: bad pixel removal
+ * @blc: black level correction
+ * @ex: exposure control
+ * @dm: demosaicing filters
+ * @cc: color conversion
+ * @ce: contrast enhancement
+ * @stat: statistics extraction
+ */
+union stm32_dcmipp_params_block {
+	struct v4l2_isp_block_header header;
+	struct stm32_dcmipp_params_bpr bpr;
+	struct stm32_dcmipp_params_blc blc;
+	struct stm32_dcmipp_params_ex ex;
+	struct stm32_dcmipp_params_dm dm;
+	struct stm32_dcmipp_params_cc cc;
+	struct stm32_dcmipp_params_ce ce;
+	struct stm32_dcmipp_params_stat stat;
+};
+
+/* Maximum size of the data[] member of the parameters buffer */
+#define STM32_DCMIPP_PARAMS_MAX_SIZE				\
+	(sizeof(struct stm32_dcmipp_params_bpr) +		\
+	 sizeof(struct stm32_dcmipp_params_blc) +		\
+	 sizeof(struct stm32_dcmipp_params_ex) +		\
+	 sizeof(struct stm32_dcmipp_params_dm) +		\
+	 sizeof(struct stm32_dcmipp_params_cc) +		\
+	 sizeof(struct stm32_dcmipp_params_ce) +		\
+	 sizeof(struct stm32_dcmipp_params_stat))
+
+/**
+ * enum stm32_dcmipp_stats_block_type - STM32 DCMIPP ISP statistics block types
+ *
+ * Block types reported in &v4l2_isp_block_header.type of the blocks of a
+ * &struct v4l2_isp_buffer (statistics) dequeued from the statistics device.
+ *
+ * @STM32_DCMIPP_STATS_BLOCK_TYPE_PRE: average & bins before demosaicing, only
+ *	reported with the FULL and AVERAGE_PRE profiles
+ * @STM32_DCMIPP_STATS_BLOCK_TYPE_POST: average & bins after demosaicing, only
+ *	reported with the FULL and AVERAGE_POST profiles
+ * @STM32_DCMIPP_STATS_BLOCK_TYPE_BPR: bad pixel count, always reported
+ */
+enum stm32_dcmipp_stats_block_type {
+	STM32_DCMIPP_STATS_BLOCK_TYPE_PRE,
+	STM32_DCMIPP_STATS_BLOCK_TYPE_POST,
+	STM32_DCMIPP_STATS_BLOCK_TYPE_BPR,
+};
+
+/**
+ * struct stm32_dcmipp_stats_avr_bins - average & bins statistics
+ *
+ * @header: block header
+ * @average_rgb: average value of the R/G/B components
+ * @bins: 12 values histogram (only valid with the FULL profile)
+ * @reserved: reserved for future use
+ */
+struct stm32_dcmipp_stats_avr_bins {
+	struct v4l2_isp_block_header header;
+	__u32 average_rgb[3];
+	__u32 bins[12];
+	__u32 reserved;
+};
+
+/**
+ * struct stm32_dcmipp_stats_bpr - bad pixel statistics
+ *
+ * @header: block header
+ * @bad_pixel_count: number of bad pixels detected in the frame
+ * @reserved: reserved for future use
+ */
+struct stm32_dcmipp_stats_bpr {
+	struct v4l2_isp_block_header header;
+	__u32 bad_pixel_count;
+	__u32 reserved;
+};
+
+/**
+ * union stm32_dcmipp_stats_block - all the STM32 DCMIPP statistics blocks
+ *
+ * @header: common header of all blocks
+ * @avr_bins: average & bins statistics
+ * @bpr: bad pixel statistics
+ */
+union stm32_dcmipp_stats_block {
+	struct v4l2_isp_block_header header;
+	struct stm32_dcmipp_stats_avr_bins avr_bins;
+	struct stm32_dcmipp_stats_bpr bpr;
+};
+
+/* Maximum size of the data[] member of the statistics buffer */
+#define STM32_DCMIPP_STATS_MAX_SIZE				\
+	(2 * sizeof(struct stm32_dcmipp_stats_avr_bins) +	\
+	 sizeof(struct stm32_dcmipp_stats_bpr))
+
 #endif /* __UAPI_DCMIPP_CONFIG_H */

-- 
2.34.1


