Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7599606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yh46cEJb;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QLPCNrJr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vuHx05spKY/6xfnmN70QpzaHhVH2yuVGIk0dlUQ7N4E=; b=yh46cEJbY/pgPb
	ftp7X1po3l/qVts5KAaTaZcMoh8C41piZZ3gFwNSBVY/wk6lDb+W6caoGyhMUB1yZFZHYZM5uCGIw
	3SohL2SeKaJItzueXF0kdTWST280OvXf2UBMevXgPoQ4V8ItMNUgiUtjZw6/2+QPhXRx7PbRzhD3/
	9QqFpAlslEAjdrGpEEro1JUjjWJO3JIna35cnbEg318AiAM2xsF8cW0dmoEqIUA2kuPFGSCVCR4q9
	/P+LWzt4XPqTKJIfbrBQDLVnC7vI5EaVgnl5EFGVEN1y0z5ZXqqxXVfxnn/TOympjHqCZF07Ptye6
	loPV1VhdtLOx3XEtegHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2AX-000000015bL-358d;
	Fri, 11 Dec 2026 15:04:21 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2AH-000000015PU-1dYx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:04:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TN7cB4JbxDWRY9WQ6+ygRlbMQqZM2PoaxCcpRqmlpWTge4SXxBSiDJD/VBJ2CvBLblNFaOd9LTEMjDmjQ9BP9GaX/i07U0A1dwCiPhjSfUYETcWmLeK09EyyUS7qzaGODuClvk8ubn+m4i34y03Sev/UCKtH3fpk38HIQfJkBzUKSRWkIP4knr4vghv0vjxMR84vX3KDyDICBFVWpXlqNzYTvBh/UYMx4EKKHmhb30C5/GMtH129k7bFnR5jeGypU/7ycek4f9ZO2TICyHCfHvrU4u6q99TCqur93o+zf4vhy63s14CHxYs6nTw9DRP9zxu9Jtb0XNUggo1EZIj1VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vuHx05spKY/6xfnmN70QpzaHhVH2yuVGIk0dlUQ7N4E=;
 b=sR8y0n2vqRbP1C5KB6agWgVM4RfX8gMFG+ZI9bHMXFn7QiAuOlEU+IJDLTVFybxhmy9tkjEH79Uv7Jbs18grhrqFmpNN1S2HXkjycp9hMoMydZ5WPzK53gL2aUxJat4CvZhEjt0DHcpZ/ZsjF4Q6lQgIjVIluZQNPRcdEq5AO96U1zyOypF8I2DpMlejU64mb/Tx+YB0O91Lqef8TbdkiRi4WJqCTtK36S/frXlVDe9VufWzIxJA3kvcqet8TcQisE0MlQY9jmCXTaglp0oGSEpknJwCQX9HckXn3ndM8SDvI5vppVLm6hRvIgaSTSdj1oNUNbYZ03Lcm4FIid8cpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vuHx05spKY/6xfnmN70QpzaHhVH2yuVGIk0dlUQ7N4E=;
 b=QLPCNrJrF8AYCN1id+OH4r9MXK3CXS5njl07FjUT7EGcQDSMRBpe9pelyme4ifC+8DOpjYD1cWrg3KMzt8DbSexc0eWlfEb9lHUwte/PAUS4eix99F1d84taxYyn3b/WM9ov7gPLnU5iVHUD61xtFmNlctij4KNqOP70VWq9At3tR2z73ut4Wq2sUs9TycRfj2ou1YfDAo+UjjXokHPL2AT+TM2N3q+RXX1MqVojhu6Fo5n6X4p9YLRKD42VFh6NZxn6J3lykPvaiHYQFqDzV/IG/trna8fbqTAm7cP/LsCgQLroVyEu5VliNLJFuuIhEcLNLLU5+hapvPauOKF/MA==
Received: from DUZPR01CA0246.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::12) by DU4PR10MB8712.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:568::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 15:03:58 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:10:4b5:cafe::31) by DUZPR01CA0246.outlook.office365.com
 (2603:10a6:10:4b5::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:03:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:03:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:05:17 +0100
Received: from localhost (10.252.7.191) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:03:52 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Fri, 11 Dec 2026 16:03:46 +0100
Subject: [PATCH v7 3/6] soc: st: stm32mp2-syscfg: register the clock device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261211-ups_mp25_clk_syscfg-v7-3-f7b709d9eb76@foss.st.com>
References: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
In-Reply-To: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797001424; l=2186;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=A22Z0Y2LYAqu2HiDVG7uGr3DEOiiRrYGl1NLK8MfXZ4=;
 b=yDI6T84ayKXD0jt5gRPVJ1ooPfMbs4hNGjIxH5AzuegyPY8NkRWPC01MKQFa5G4IaDlumVud2
 vE2o7MnsMZrAnT6o5gtuUgiySuK3XDq1XGwt7vyXr1IXv5RT84lbr4b
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C1:EE_|DU4PR10MB8712:EE_
X-MS-Office365-Filtering-Correlation-Id: fde5c95e-9d95-43d6-12f8-08df5797fa7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|36860700016|23010399003|1800799024|82310400026|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: EFh6qXidhzjBCt9lmae/lZCsDl/8hhbtvSExVLIew5oH9jWH+AandImziNbqJ5IgATlOuy/K7NorTsTQ95p86qoGoOxtT6ySJmefjNAqpa8wE6iT2J57A8FNIVE3Fnu6aZcU+g77Gt2OI2bH3gv2WY6COoAIGUceoSYHn1V94lJqo3pRvGEd7SSAfGm8Zv5CqJ9jj5MfOQMC4MSiOQty7sPzGofYZKALIhExHoqjryr/sfldAhhoqNF+QrJuvAf/V3mV77pP7spw+o4/C0rLqUkbui7y0E5CVGMYrdv4fpzFhs7bb2cPTpZjJ4mK+FwSVpdB6ckrJbNubSSVkveIDgwcPB8myIoZ3/DsnMibFHV8lvJYBjlYgxbtZRDg6nTcr267FDOX4P6jzIzfIVHSNLIpPD/5BHkNEsXAjatBTNRIONqEBizOVHoP94yD8P+VnjRR2gg9gDJlPX0vcKeFJdNAQU6oD7WRA7UmVid/boBLpohO0W/Bovb3Y91z8Q0CYQItk/N1mFdGtQYpMheHumEMTx26+pUPgkMZwIEYyBy2AnFKjnyZ12VgVWtQUKQHPBqUaARpBGVwjn1A+CnKtmyy6hcx+PP3KJdavOag7G5sZuS0U09ooElxzo95oSXr7UHELDcdKqbSYQfR+65tCP64C+YsfZ6+izuLThnpBAKUvEFnr4CB4i6urPrbhaDf36FZD/rZqAUiQLrO8mp7iA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qiMdp5JagB5j7J+n3Y4F6SpcGsIXhfdQ+hz87bE1Uu0qFCCvL1B8GtHkbH2cei5yRUhbl78AXsUAmXH949zEUP17+uCzaEBmWC+d4UbfjPi0awOCmTojts5eW7Gp6u3+ozNZ4A2hSdnAtwqLMpSKMgR60zYzFhp5asV8XQvpo0jpMxhps0KLyBREWOxgqtWvF5lN3+yAmV9inpZXKVkGm99mhA4RIHKk/gZ6+Qu3ZC0NucskdoI+gEEMGVSiA4EXJugaPgO3XJ9KtWGTGTfvlu0fGedfgLa4Qk5xsOGH9hxrFEt+JyMajP4V2eUkSJkh+Rp9TbvjWXZyBpRKuqLax/Ai/ptbjNRfXB82q+8UBrmSaFJLz2cdmwSxa1hJp8mvQEkaHsmrEgGHXGSgPGywcNCFJzH4pJ1IJ8GIQBVMi0YiYAxVGFLTvKZ0UWlmSdtW
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:03:56.2918
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fde5c95e-9d95-43d6-12f8-08df5797fa7c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8712
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_070405_645601_504FBCF0 
X-CRM114-Status: GOOD (  15.61  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 drivers/soc/st/Kconfig           |  1 +
 drivers/soc/st/stm32mp2-syscfg.c | 20 +++++++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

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
index 770321a4a6f7..f7666ba23172 100644
--- a/drivers/soc/st/stm32mp2-syscfg.c
+++ b/drivers/soc/st/stm32mp2-syscfg.c
@@ -3,13 +3,31 @@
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
+		return dev_err_probe(dev, ret,
+				     "failed to populate child devices\n");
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


