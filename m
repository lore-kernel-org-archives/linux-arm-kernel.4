Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9620D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pHiD7HQG;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N47DwFTo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BhaENBYL2owATlOKO6rPV5ERQ5UPESTwB3xJzAA03Bs=; b=pHiD7HQGlh8LoX
	wk90obwZy417P+TQucIMjk5fZtCwqYQ0+7B/Mg+O68uynxeIH8D4VVsRlXcKWF5+32SxtGu7CEkUC
	f5+HsIvCf6dyqqt9tETSTr5yIus+ZQV0p5He0LD2TTqp1bJFPMMGgoPwg8MWd1HXTzAVvCI7cHtMK
	sn+T51a+7dNv00EZckoQEVc9uo5sxOxV3dOhVCyoezXm2/4BGEV3V1o7RnixetKr9GOT8vTtM239X
	2hDV1YrQsP1DKFo5qK2Ay/sp/dGF5QHZ/Q2B5bJoT82O1QE0TnscEWyAp4ecr+z8HYriVbZimsOba
	nezGXaoZHYye9zlHa+Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1Q3-0000000DlfH-3aFV;
	Thu, 03 Dec 2026 07:39:55 +0000
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1Q0-0000000DlcL-1V86
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:39:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RMUOTRf0b31UyMz3V/f6ETYlaNiLtL4NCYdznQ0+ipGozgeGmDVPRHOOYTPgDXDpKfoUCG5VZWKeWqcJ5CPdzLkIKO5Vq8K0ybY2EyPeHHAtLC7GPDipDqHu5K5qBGpixB8CyXNFlVYht1U/M6yM44+x4pyUswHe8FXW+aoEZkLVxrTiMmg0OapzFs87/NKEIkgePQjxguLZusuVdMoVutcl6uGBe+0PVHGADk8zJ14BBk0QNq4UN44HuNSfoyhQVlZZ0YxtF3ntRgt94FxfWU8bQId+SiYlJvQa/yedgF6jiuWuNSlVBcVE98ZXPRq7umxB7erHUHe66ZpMmAFu8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BhaENBYL2owATlOKO6rPV5ERQ5UPESTwB3xJzAA03Bs=;
 b=vRuwMlRmjEj5fS0XY6EQ44jHI8ZuHLFfTAY7y95ehmWLuUJ90kuZbuXeedQaUDkx9sMdhrQRPZRFduuyrRlcOrtXIRr7iz4AU9agAjiX611AeHhMvqsdZ30JPIqvAarESP6PW9bm8M7bM3waxGUzeQj2FbjvXQPvMM9EcTw4wS39yi1wG1ZiLk6pdoN/RCrwtfjUHxP9ZN6HYVouiKUcv0jYVgAu7bJyhKwGfjcRZN3y62uCJmFBlTkjDenV7oxJsaj3ytjbiuXSaxerWifiDvKj1ufKIF+1N1TIiCyxrt9wg9ocxTVXv6Qx26f9uD+UHtOMPqoZNpBSpuLfJA7aQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BhaENBYL2owATlOKO6rPV5ERQ5UPESTwB3xJzAA03Bs=;
 b=N47DwFTohvmXpYTyrvKD1D1utaZY5U+VDRUnph5o+QuisGFErTF+cU63gAsQze6r+lBUnIHyiRXtJqpHrxa2CFp4ge89lPZUuB6/bm5gFt0e1DH4uhBh0UkhCx9AF4opm5/szQhc6KV+1xTWCGbNgobUbRUeJoio21NxQfwOU+U=
Received: from CH0PR03CA0201.namprd03.prod.outlook.com (2603:10b6:610:e4::26)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:39:44 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:610:e4:cafe::8b) by CH0PR03CA0201.outlook.office365.com
 (2603:10b6:610:e4::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:39:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Thu, 3 Dec 2026 07:39:44 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:39:43 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:39:39 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 3 Dec 2026 13:09:23 +0530
Subject: [PATCH v7 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-v7_reser_series_adma-v7-3-ed9378a63f70@amd.com>
References: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
In-Reply-To: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>, Michael Tretter
	<m.tretter@pengutronix.de>, Harini Katakam <harini.katakam@amd.com>, "Shyam
 Pandey" <radhey.shyam.pandey@amd.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <dmaengine@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Golla Nagendra
	<nagendra.golla@amd.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796283565; l=1693;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8dGwdYzUNqz0rTYcYTOq5Rt0woK31AYHF/nKdoyq1TY=;
 b=AFRSwCbuvEoP7cB8rflG1ZxvbGHRWI08OdXZ/bReT5sNi1hziqrXmdfjcmXT0Apkgy6WsEWKe
 EITN4OVUmmsBpKC/bJYQ9+T2MJ4MBdIUach8l2lZVzT8yspGdDfwuy9
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|MN2PR12MB4143:EE_
X-MS-Office365-Filtering-Correlation-Id: cf4bdd73-ff87-4ef3-8d32-08df51109937
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: hczYHRvACtiMiPCvOcJX2l5z3tjvsZKl38DM2OsMxT/v+7I77+StUxIlcPWOTaM/5eMBQSwa2lNO3f4kgDmDKEW0U0t2sm5VF3pMglcZ3p/VJmF3PNnuAc3xqK1d8Plny8Amc5OwgglFaac5dmDZmopQ3uZwC7BSFphLWmyx9lF5QJCu5wWAP0doyezbJ4UO7zDytjm6LHtUXxIYBLHHNSwa1vwNN+Jftm0ZrYtz/k6lXKsjOwLkH4RizDD8rz19DmDiEam7zDjL2D83YEO1LrKw/Cfyn9QYaXBG9z/uqcjKTB7BXzs1izxgNq5QPFxKRH1hsJ+oTWBBANIyOnbvkvmUj812h8vUh9ZVnq2dbJkyPDhVt4GwCUPiFwtrBfIIUFPxkOrPJWWUG5zphop4irkEPiKqFyoEOWrgs7l6eM0hArzgo/j9/RaFc7v2bNpnR7u+/+lAk/A1kVSUsfM9jc2M5ccf2w//Y+DiltXk12LYtjmDbLXdUXn9I31GYdujG38UPoPGr9ilT7i66EBe1MLrcYwHMQCXQtbAwlR+egllSJhEsXTHm5seWfwN0mcDa4oYmWyP3P3SgnVfRooUlL3TOocW1o8FUpK/7JUhHpHDk16WdsfteLJqjKhV0UcBkE8QYIyeBH+/75GFKDeOAV8Zf6OCHLVPGj9E1CvgT6sdjAUHTjAaLzN9w3YGe01/o8jNL7wBX5FOgCZo/EVp+g==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Mq6v3uhi9HtQKFpXDGnHkAMI3PWjaw0CthAIXo+gTzNLUzaY8uEZLNvfmDIGeklI3i08w4zGHzN/2WL2RDkD9cwxkiI5iFMWwA4VCqC5TwJ+IsZGiTluR9BOew1GgY4Pzv/4kNhE/goD5WbmJcELrY9pF/ttyS1fz89TJN+PvaH/98AA1MM92vuhZVfS+GlXbTSOVSJNmQQ31ZsD1RBtSTdBELQn1RrDgKJxy+1r4goNa34UIsSKVjVQdoj7Y/eW7rF2ixp9LN1an33zImj8IychVt5rQYrj5CyQXwq46NlrkC2i0UnsEWcbvwDcamTkYpkRDQrfxwnk+dzW2F0EUjMIyvRoj16V/8wm/fA+3sM6lt+iuKtpJWOvHa4tjbze1AnhcQ99IhWQ4nNzHkUE630yb4hPe7WkAUzjNaSOyh3/fgw+2ewvRYPtQLYQKg8b
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:39:44.0314
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf4bdd73-ff87-4ef3-8d32-08df51109937
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_233953_852293_7962D3BA 
X-CRM114-Status: GOOD (  12.88  )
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

Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
channel. Trigger a reset pulse during probe using
device_reset_optional().

The binding requires resets for Versal Gen2 and Versal Net and forbids
them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
path serves all three, use device_reset_optional() to reset the channel
when a reset is described while allowing legacy devices to continue
probing.

The binding's per-compatible reset requirements are validated by
dtbs_check, so duplicating the compatible-specific check in the driver
is unnecessary.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f972..07c3d3d54536 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -19,6 +19,7 @@
 #include <linux/clk.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/pm_runtime.h>
+#include <linux/reset.h>
 
 #include "../dmaengine.h"
 
@@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 	if (IS_ERR(chan->regs))
 		return PTR_ERR(chan->regs);
 
+	err = device_reset_optional(&pdev->dev);
+	if (err)
+		return dev_err_probe(&pdev->dev, err,
+					     "failed to reset channel\n");
+
 	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
 	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
 	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;

-- 
2.43.7


