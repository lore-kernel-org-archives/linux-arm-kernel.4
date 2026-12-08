Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B697F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B0X1jhzQ;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jyZXPpXE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j1s0GP+j3XJQkfg0quID9s7C4zx/B0xYfy8Jz2E1IfY=; b=B0X1jhzQ+QKtZX
	NiAGqYJvHdaNSy+xne88zfF52/lzfhiJr236jiZ5OX1UcsH3UCOptbNjv3gMV9c7Q8MCRrvPdA2/F
	usRmGMayTrUitQIXlH1jBdvMD9tpITP7/5lvw5EVrecX3vSJf2wtIdkZUuWxM4AsY6N2g2l4//ga9
	f4GrdbhGvF6HvjLIreKlhTLNj5ziv6YXOltw7bRRVAF4M1VlbketvGf7Fz6ksbNpSZgWmE5IchOQw
	M/ilv9DtHijUwqtQqV2xnx+927rrCmi36fZfEncAOUO6xljhTg+Tj9r2tXNU6D+Lrco7RUpFMPOQ/
	Tae29DfSEMSdsMmvDf2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxyd-00000009aMg-3OzN;
	Tue, 08 Dec 2026 16:23:39 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxyb-00000009aKI-0fmK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:23:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xl0TbGYm1gAnxFIPPKZ0I7kEuSHUGTFYhiDAlxdtWnW82gXwg6efZMkhp8sMVW2jNf/Hd/YUyaUsm1FX4w0PjsZWbhfn7ABvbJcqLG7MmsdPytgycmQo8G8/X5l+kOfdz8D1ffikb2pG+428uGIRMNfl+ISUH/Db9j7wlW/xdrI55Zjc2FTe+cyp1KyyDw8nPyxFzVdvw7JNo2VShfZyxkDObafwJw82YiHnI9fE9EzZriRjdzRDouQOWiLoaFzMPRwoAqiiqjIyyx1ZcxszJGcSRPLVJ0EGblMJygSc7UqhIFNceJzrvqCnOwF+PJl+vLV93K7OZsV6hVD0KWJSEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j1s0GP+j3XJQkfg0quID9s7C4zx/B0xYfy8Jz2E1IfY=;
 b=Fcu+7BrEEpL8TqCrxAPyCMwfARqlcZnz1mZVEOwCnPCWibcBtbtiyJCrpFYxcV0Oi6FIP6S0dipE9n8ywy86DdwnAEtcRG1BcwuZLGMoeViJkkM252B7zhz7BjBa1z9qDWU5YbaB1xaA3kePEEovAaXMHulvXmO+Qb8GuvB+Q6WRf8e8pr93MkJh5jgqLNHQbEZ/r1qHJFzyzfem3Mi1a4Vp2X7PKR3B7H/3rUhB7xj1m/rDCdw3EivptABWmMc/5P4neBCxQcLmOUixB99dyyLngtgAfMYeBMc+cy3PA77bKWUwizZbMSygApDqj6W1//200DXdli32zyfmowwP8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j1s0GP+j3XJQkfg0quID9s7C4zx/B0xYfy8Jz2E1IfY=;
 b=jyZXPpXEWhDwczBTd2uXVcXpBnO+ti5R3yqag/R8djHX5OmGg2MZurFl8ATZtEq9b1MJOGxVJsvKbDNdtl5fyKuaQU+m+5IcnRh0yZpxXXGcuoBIIVzEt6X16uymKM26lyCs9AmxpapqkYfJ7mRSO8OzhoTR40hTAgzorEV8cQvIJew8lFhZYoVgG0WR0iEwpHCuY7NLRnjFptsfbZgkADmw002XUid6s6RCbllmgvN4UuvxOtK9YutoSZWIj1sJ9EPWkPAoBCWN1a5c6KmTYEC75EEYvsIBK11W17pdKctV1FJXbCqh1Kyc0VbYgTIsbfGeP+sqItudHhRXQnE4sQ==
Received: from DU7P251CA0006.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:551::7) by
 DB9PR10MB6424.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d8::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 16:23:27 +0000
Received: from MAD0EPF000008B9.eurprd04.prod.outlook.com
 (2603:10a6:10:551:cafe::66) by DU7P251CA0006.outlook.office365.com
 (2603:10a6:10:551::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:23:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008B9.mail.protection.outlook.com (10.167.241.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 8 Dec 2026 16:23:27 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:24:49 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:23:26 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 8 Dec 2026 17:23:13 +0100
Subject: [PATCH v2 1/2] ASoC: stm32: spdifrx: Stop control DMA on setup
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-upstream_spdifrx_patches-v2-1-a99668ea19f8@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
In-Reply-To: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>
CC: olivier moysan <olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Olivier Moysan
	<olivier.moysan@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B9:EE_|DB9PR10MB6424:EE_
X-MS-Office365-Filtering-Correlation-Id: 1263b451-1104-4d80-f44c-08df554796f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: uY/ynfpIA4pWgOhssnas97ZY9Vp6WdaMBVShoxz3+/Us7sHEFKtVoKbdhatJ8ouuGFgw+wWvJT6q8PICupPYjltFxbLJ1Tm5gFQ8FPsLK4+bAWR6S64mJShpA/6mDTiSCLyee7ceof+6w2eE0SDuUZKhSXg5Qa6tL18/grQ0981lcOcf1RHbIHL4SZtxpx7CvnZEVErG1pAQTtT8UweFKqCOV354XFmRokNlHccErMk4c3Ci07a/K+KGAbG4GRx1ALxmtL6dpratZrlzPfYFG+O0xPoM/dP6taCP2ph78uL0yL5Rw/20wYMYzZBQU6NwJIGEFQO9zQmQz5FuYPUKFZOlHvw8Ao07wRL4IGs7QuOlj/3KovGtDi1LB9VeRvH8NY2h9gGCd6XuKSZ3Df59ydcOe19z8A7XtsDXZgKHGzHZKL9kld3QmM/i/3Zgb6U5Sfmzr5Glt5Ds1d6R+PCDbgvIp+vMaOOUY9dZjXXaae6NqUtQRw/6MNyj6q1thYCvXHRdCqPhfXLqGL6X9kgNk/mRMLX6QR1T4FD5kp4DERxjOfZAVGIciRT8iVdaCrcPi322G3RDhwio99Zx2HrN/JQPvcIcmxzNa4xD0K8SGsNQS/kr+fsQyRvvBuGevIG5rfcFv+E//aab+hvMfZqme+3yxYDF/IAzIBcDsgscfmN+i8rMfPAyXwgmOo6cMc4pxkIE35RoCTu3DJP0ilSVZg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mH6Ib5oWew4xE54kzAElnk68P4ArH/80v3y7n4Ci6mJYKhAHI+KaQXR8ccY5/SAIXCTYgXnXe5+K2ohERSGowOjru6XZ17FQ0fhNRGfCxzXgRemo6BxKEWFIw0vDdmeeEOVg+T3ACXZeMKDFYkaOJalIixf3xuVORb/3AUQEjtdwMhEyw7pOH+0HwLHqbawHuOopBs0+1sxzjAGQIqoz+N9fUcfmJ9evJXDcw6HhqZFHK0lK7phq9to50s5m3KsOWn2jaNzSgtdPVZO2nkcYznO+4AHCPJLAwHB7NwhcYmjo452fdz6lxANiB5v+9uWZ3sSRl/4q9yyoPSLrAGDgMwiWsFGGt98ts3ymyLWjAvghx0B+dxfKz+qxW1ejeO5F3FECPQAg5/3zDOeMzn5OuO/Q+FJSseXUwbMO2ECCGmZRMJijshWpDq1FZ165v4UF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:23:27.2717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1263b451-1104-4d80-f44c-08df554796f7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B9.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6424
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082337_501112_6FDA15D4 
X-CRM114-Status: GOOD (  11.98  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Starting the control DMA before enabling kclk leaves a transfer pending
if clock enable fails.

Enable kclk before starting control DMA. On exit, stop the DMA before
releasing kclk.

Once control DMA has started, terminate it synchronously on every exit path.
This ensures that no transfer or completion callback is still running when the
driver releases kclk.

Fixes: 03e4d5d56fa5 ("ASoC: stm32: Add SPDIFRX support")
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 sound/soc/stm/stm32_spdifrx.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index f594634c07c4..59088e7159ff 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -315,7 +315,7 @@ static int stm32_spdifrx_dma_ctrl_start(struct stm32_spdifrx_data *spdifrx)
 
 static void stm32_spdifrx_dma_ctrl_stop(struct stm32_spdifrx_data *spdifrx)
 {
-	dmaengine_terminate_async(spdifrx->ctrl_chan);
+	dmaengine_terminate_sync(spdifrx->ctrl_chan);
 }
 
 static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
@@ -463,16 +463,16 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	memset(spdifrx->cs, 0, SPDIFRX_CS_BYTES_NB);
 	memset(spdifrx->ub, 0, SPDIFRX_UB_BYTES_NB);
 
-	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
-	if (ret < 0)
-		return ret;
-
 	ret = clk_prepare_enable(spdifrx->kclk);
 	if (ret) {
 		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
 		return ret;
 	}
 
+	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
+	if (ret < 0)
+		goto clk_disable;
+
 	ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_CR,
 				 SPDIFRX_CR_CBDMAEN, SPDIFRX_CR_CBDMAEN);
 	if (ret < 0)
@@ -490,9 +490,10 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	}
 
 	stm32_spdifrx_stop(spdifrx);
-	stm32_spdifrx_dma_ctrl_stop(spdifrx);
 
 end:
+	stm32_spdifrx_dma_ctrl_stop(spdifrx);
+clk_disable:
 	clk_disable_unprepare(spdifrx->kclk);
 
 	return ret;

-- 
2.43.0


