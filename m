Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1676606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KAMduLte;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JkDPr8oh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BFQsG5vk8237jAc2Lx/sksg8z7wkni/5RLRlaivC8qc=; b=KAMduLteWLiBPy
	kwMSpAY2q2LJlO14d8ABbCwOwRXWOSPN9SWgj2dCZfApoyg+9FtchyrHGM6Lua8lw6bwMk10KQ71s
	eL7NsSmf8GjbpV3hp1/neaynJQEStvAhHafqqZBmcZSQNSQmdrR8n9aA1s8Cm4ScWWcpgkDlpT+lZ
	SgxYZ+wqhD9xM8RisGtYFqmXD4KfA7+aJMspuqQj8wyo5xVoy4aiVqlOyyNoLEZeTysql2cnnuMoZ
	+v54VlYNm0i54yFNYTm91TuWxp02/oX6jEh9gihOkjWbkWn6D3JiPvMNNGr4T4EQpjuajiCyCnUDs
	L4MQZNeWXHj1o0VUO1Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJr-000000072Bd-1EM0;
	Tue, 01 Dec 2026 08:34:35 +0000
Received: from mail-francecentralazon11013020.outbound.protection.outlook.com ([40.107.162.20] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJc-00000007253-1oNk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:34:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=txbokNQvoiFILxWOaEGvCaNR4bcRd5B8mzZpT3thFbfejNgjv5z+4/9r0deIKhvdqOoo5EgIXB4WN8809vAAfpuQvyM67+1jgCnjMyWY407u7AnQuvpgLde+g4LOWJEgo77TC68cBLOwlXJj3V09EX2E9IuDLiEDy551AabPvrVQdgOzgHcTFbK2MbzIXYzVbtLjJgFEY4iUPJOqEjcHPOopoRe2MCQFjCVpEngsoIEp5Oy/cynBt3DIfFSRlgxNEFoE9B6x58l1sacyGD0BYZ5KYFhty+FGorrJ7cGsnp3zU6ainv6O9T3mOqZ+wWnyvFo+8GCKydEcDCFzeGhSLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BFQsG5vk8237jAc2Lx/sksg8z7wkni/5RLRlaivC8qc=;
 b=EFl6VOW3C4p+rfctuptpNjfduuhp4Jt+iNZh70tTdEjseHd55CRhmoLl3jeTX1HX22TD8TZ1Vc3BqUs7Mm+XWd3JDY8wnw+FMZg9S2QsqorT/O0sRlazPGUxU3JASs9n+YPNBvGpLjuOB3ys2myiEurrGgHUOnHlkbPydAnYnKNUWevmV/biNlJEpbS/XOQJORfosVTdKWEJ79hgtGEkmnIbRzEUNxCe5meN0+l1GXQRIs8NqzoJzIXho5KyUss0cXVn3YYcpSiU6T/JN1GNkQWMHFHVRKv3tw5kcGhu1+pW6WKTt5lWWqj2lHl8jMb3XHebmu2CiMfDtNXv8Rc42g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BFQsG5vk8237jAc2Lx/sksg8z7wkni/5RLRlaivC8qc=;
 b=JkDPr8ohTdhVk8aVQjPjBbcahySOHZAQ2at9/4RxOTpm2PkqJCD6aaEzunL7Hef8bLqc1vAQNXibchtIvuJ8PgIY3y7/6lUYmrQ13JYoAQlNHhwXNfbmqznipLbpA5MCr4BQ56BzfhU/sva2AjpaO7HS2st9AlwnVsKWug7lTxwTfn54+BruPC+03ba6wcVDdpWWOsYGvawgYcKbC9mMw7p23yU39evv5ml9kIb7jkLAPX+RzG599UjoIGP6qI0ggpiJqaBB0NTLneS2qz8gnRTOOJdMIPTv/j/OjPFPM5BGKLvVMP47Iy7Jf6iASpFeJSxT4N3tJXB3ma/IveGmuw==
Received: from DU2PR04CA0266.eurprd04.prod.outlook.com (2603:10a6:10:28e::31)
 by VI0PR10MB8693.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:23a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 08:34:13 +0000
Received: from DB1PEPF000509E9.eurprd03.prod.outlook.com
 (2603:10a6:10:28e:cafe::16) by DU2PR04CA0266.outlook.office365.com
 (2603:10a6:10:28e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 08:34:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E9.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 08:34:12 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:35:22 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:34:03 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Tue, 1 Dec 2026 09:33:49 +0100
Subject: [PATCH v5 3/5] soc: st: stm32mp2-syscfg: register the clock device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-ups_mp25_clk_syscfg-v5-3-aaf559bf6c15@foss.st.com>
References: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, <amelie.delaunay@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796114040; l=2056;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=O1kWwNVBah9i/YXn8z+KBowoC4qAs6UWQNzlosVucSY=;
 b=BYkIAnjhz3wVX11C34SA85bmFIKFX167vUfw3JOJ67OLor0ULrfawJ2qc1J1vUGYjJxNSpK4G
 dSVZAiEB/CIC7tFnAum2tL2sPLyY2U7+sLw/toaCYUMO2RBfAtNLDn/
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E9:EE_|VI0PR10MB8693:EE_
X-MS-Office365-Filtering-Correlation-Id: cb00e091-d23d-46e3-46a9-08df4f85e0b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|7416014|23010399003|1800799024|82310400026|921020|10067099003|56012099006|11063799006|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: j+ajquy3QV9yWsxa+fH5veygHvZW4YE+mevYRd9EEC5R+LdLOVpHPx5JNcFsZGW/WsmeYFQ0aF6Q/ezmSwTc23oMHq5yLxBOTo8KcZM3TUfC7G7rMEdjby66U2LRJql8YUw/7iaAkRRBO9ykztQdRtMTvEAodXWoimwokJ5/MNd4MSxEUn3hxvpu3LOFArYUkoTAuoePwoZOqQaSYJF3M71m3Ramil/c8Z/Xfchu4i3SIvzYtfwygx8ZdBgHDPeA3XsL3bpjrq0j2tshyQmekXnlk9UZwhEyTwo0AQZGL7E2iAzBO0I02MTdTB4jisFYFhGieXXiulOsib9Mg2KjpFWQW8qTnYf98xVu2lsTSqM6sXT/mTCWahb0wSPLKM6ZykCQNfhm87ZvmAnH4v4Dqb44txdHjlRFjt/S+iYaQocGJHnW37sVzr+cJctWYCrAjcWQEpAX0YPG0IoIjMeuoViJ72MCXEQCYb8rb/ECmkekG82C1AK8HcAuis85LBWTXoiOf+N1caa7UQtjrqJqjQf421h04hNJkJyHLuGxJrOXxdRAacJwG6cGzgFhP8HuEXWf551sQVS6G6yOIkyiKPNknwgO6L7jsT2klrCKbGzPJj+N4oW7EZqqAUdVd0H2ansdI6F6jTMyRnd1KJS7uZbDgjSccBpPKqZrNDwPF8oLAn/WQIqwWatNb8mbskDVXpOL56/iZss40TCoKIdyzcgoizDOdXDL72RMYRmGaMzrI3dz2Iz/WuQ3A86rwxer
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(7416014)(23010399003)(1800799024)(82310400026)(921020)(10067099003)(56012099006)(11063799006)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eb4hsYnzqpRE0LwRs+h8wgAjerT/WyypVSXkpyHJSPC1ug62iwErQ0/pg57rCrLlQEqIPjSk9UZlF7X2+lYm8PwH/y4NrjWwrpZkEUP5Qu4m+LTUtje0LtFxzgz3D7iTELUU1qhtmxM9LIMCzr0y6WJ5dVTH+Zp4MBanW0rit0ubfJuyIFwrLda2sZICpbSj3C032K+JzGkNm+4FBr5q6dqNmVp/smp2SizZLemJKOYqkdZMpK4LT8/7xhWw1WOA9prQyPO81c2C+0S1pq/35VCr9HDrjmW8J9/uvvLyzq7oNVMwJ8AYzSqgB34sU+hrYeLDDJZ0CYI2/dDCwFVwAngH/m1JM+49z/Sra5axpbOiHIWrNbMQVOWU/HVxj8STNKW/uRvQvmO1yPDin09vQNI6a927kTyj5SqPiGjTUsSLFLec0nrMt/nDJ2vS4GXA
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:34:12.8132
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cb00e091-d23d-46e3-46a9-08df4f85e0b7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E9.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8693
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003431_219387_B51EE6BE 
X-CRM114-Status: GOOD (  15.17  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dario Binacchi <dario.binacchi@amarulasolutions.com>

The STM32MP23x and STM32MP25x SYSCFG provides the LTDC pixel clock mux,
whose driver is an auxiliary driver since the SYSCFG node is bound to
this driver.

Create the auxiliary device for the clock driver.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
[gabriel.fernandez@foss.st.com: create the device on STM32MP23x too]
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 drivers/soc/st/Kconfig           |  1 +
 drivers/soc/st/stm32mp2-syscfg.c | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/st/Kconfig b/drivers/soc/st/Kconfig
index 2a9d6a77be45..62bbe8c63238 100644
--- a/drivers/soc/st/Kconfig
+++ b/drivers/soc/st/Kconfig
@@ -5,6 +5,7 @@ config SOC_STM32MP2
 	tristate "STM32MP2 SoC family support"
 	depends on ARCH_STM32 || COMPILE_TEST
 	default ARCH_STM32 && ARM64
+	select AUXILIARY_BUS
 	select SOC_BUS
 	help
 	  If you say yes here, you get support for the ST STM32MP2 family
diff --git a/drivers/soc/st/stm32mp2-syscfg.c b/drivers/soc/st/stm32mp2-syscfg.c
index 770321a4a6f7..f77f41e38d97 100644
--- a/drivers/soc/st/stm32mp2-syscfg.c
+++ b/drivers/soc/st/stm32mp2-syscfg.c
@@ -3,13 +3,30 @@
  * Copyright 2026 Marek Vasut
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 
 static int stm32mp2_syscfg_probe(struct platform_device *pdev)
 {
-	return devm_of_platform_populate(&pdev->dev);
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	ret = devm_of_platform_populate(dev);
+	if (ret)
+		return ret;
+
+	/* The LTDC pixel clock mux needs the SYSCFG clock inputs */
+	if (!of_property_present(dev->of_node, "clocks"))
+		return 0;
+
+	if (!devm_auxiliary_device_create(dev, "clk", NULL))
+		return dev_err_probe(dev, -ENODEV,
+				     "failed to register the clock device\n");
+
+	return 0;
 }
 
 static const struct of_device_id stm32mp2_syscfg_ids[] = {

-- 
2.43.0


