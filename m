Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D78606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZXulj73m;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gkfaFAS/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4a+JU5E0hWhSQQR8MUaxsv1jvGtJDfS8N/Gv1yNM4uw=; b=ZXulj73mv6c/+V
	i2zS02zX72Gzpr7ZTDiPpO3afh2RwvbGPjEt5KEu77HM17wP1qrUgZIV/wXvpbVpFqadAzP5hg7xx
	1i+Q9o/y36SfthDDanqBfNwZCenAdHnEN6nFqw+uYT97lpGEfKdUQQqXSKHLZ5JEck32iD6IB2qp+
	nQpix1vIFF6Fk7p2XduAnYCHMnVzL3Rz8EXtjEx1CqyxT1Oj9GlS8vzQVjUBmrv9tKCEvWrBbYsk9
	8HVv44lFdx5eM1QSpAsPdagTd2NWBLoAaMBhMcHzVUlr1a0QRSNa67gVpmYT5KrXZrXyfU7YqRtUI
	8Ipu/NzQjRaaLBUStbcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasCO-00000008jSC-2rLu;
	Tue, 08 Dec 2026 10:13:28 +0000
Received: from mail-westeuropeazon11013048.outbound.protection.outlook.com ([52.101.72.48] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasCL-00000008jQg-3NUB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:13:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dLUF2WTA4u+THK7Te9c0SwxRLdSPNZ2fFpkJJbU3DV4YS7WImSjmycAZXk/ylC/wHRTFntmn6R0cpk02yRmLb0wtBLBi++y/i7KAgTnH5LIvN5FxO16XFkjEj778wpdyL/I1jdazxH7W9rvPZMsTdQl7s9yZbKbxiy/QR/qHUTss55rXvbbrI3DSPZoVet/4LkvVveYbVjvbywYde5YXxLwpKKJxXg5hbTF+x+pwpRjrV3Hn/1NHW262xP8oelIwq8MpKNoXLobjEgYKbYT5VD8JgzDkFw+Nc74L7fFSvlkejJ+J4+UTfu4JAmNMe+f1awalfapRM4rEGANiISxNMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4a+JU5E0hWhSQQR8MUaxsv1jvGtJDfS8N/Gv1yNM4uw=;
 b=oLHjmyMfCsnm4MwNucjSZTdnFTUW8u8bs3ZLSLL7+mn8qxtXbn7PpS1Lfj8c/wRs3EJj+TLhAJiqTxF7xY9mYlFeBvhuEae3rb9x50lpcmZ5iINynoX9dxWu7Ipm3NYytGMupGGcOKdJUPcyU5SuvdxyM0Wp1t1WlOElVHjHQLtE50+3hzWWGINTwqmNEasOE1GLAN96iczpUDI55SuHxhyKqOoAR9iaGn5/IoqJ0h+u9dAhSFZRV+b3c0pWCY0czhdmawcf+JJjb14Vp3bCEtUnGK1wNqESvjTEl1jSAc9FggqzBV2suv9dNQyRrR5wgpmhHHbXeJdkSls9mntMAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4a+JU5E0hWhSQQR8MUaxsv1jvGtJDfS8N/Gv1yNM4uw=;
 b=gkfaFAS/tW7LMr6FMNjsfdhsk1YzjcOFhM7vSljsceP0DkYfz1Y2NHQ4KA/xanwjmSvxdjnm9ehnEtdJf+fPkZd3berAwjhp1cSh3GP0oq1c+CcJVjhH+frhydfOMxvirDGsHs2/B4Ppedo0uxdcUPlkoZOeCQERshsynXu9XFPvMr3gIC5grwp8VScOHKSk0D9DPE1IEWTSIh/M0tcdVsEAP6jIYjIG8kNpvPkXArqejto2nJDFzYK8AfyR2Uuzs1cMBTkjQRTjm2hrGEmDrjzglFM7RA5jZ0yfKZ3wlO0QrfMFvLX2+XheBFv8CMMiwA8cSDSBxPKjVLTdXuJOHA==
Received: from AS4P192CA0046.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:658::26)
 by VI1PR10MB7756.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1cc::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Tue, 8 Dec 2026
 10:13:17 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:20b:658:cafe::32) by AS4P192CA0046.outlook.office365.com
 (2603:10a6:20b:658::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 10:13:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 10:13:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:14:39 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:13:16 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 8 Dec 2026 11:13:05 +0100
Subject: [PATCH 2/2] ASoC: stm32: spdifrx: Balance refcount on control sync
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-upstream_spdifrx_patches-v1-2-0bcf1d1b1e8b@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
In-Reply-To: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|VI1PR10MB7756:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e757749-ed2a-4960-2907-08df5513e09c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|261102123227099003|11063799006|22082099003|18002099003|261022105027099003|261021123027099003|56012099006|10067099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 2jSdLOKnyKY7Anfgf0EIWEgHqVISBPgLY4KHh+lWonmn9JGrlppFPKxzeKuxCv5To72vToKnBaZgpq3CXcGZ+qt59hoMJGvym/1Si/RSeOHCck9K+vVr9PN+p2jSGKpnmw2xP9C/k3ymVuIClE0mOIktpJkQZVYTJY/AcbEFft2KXJD6EN4BRBPxB9ts8oFqmlZtSVVFsd9lI1/Pku9vowm/NcvKmxuZu56SRrcSZ24/XUA9EHAebb3bA0aQ/4b6YRi091psqY9ft9LzfwZJMCnS8rOUOcurOXQ/YnRaYeSkCiA5nEdWAkFhAZO7PjEC897QaggnK1kxUHdi+Qu9/8/DQ26uNWFDwlKSJM6bRpqS2Oxzt3jF8ibXWfu7je1P/SrXHlxqCQd2uO4zg2OlL/yJRsqUMhS9rEmIxLiz3yIBzup4k/5UfFTvNqDxgUCocsEFuKQbaXaeIDmFNk67am3r4IbZF7iwY3iNSHubyX8WfvuzP0uA78fRwphsxDzvcAiw0teqF1MqIgzQNgo4gSAswV0M0WYudlVM2/9Osjcvrkzi88eSpcPJcAoLTaa1W9H38FNRSiZFg8bavwXXOSVA8G6z+3dooOiVzj0tvqUqHYWtjIAhntekRN5+tnuRbK4be6soukYR3WFCM526V9OH3t4QxILBX5g2izwuY7AxyXqvkLNLzaRTakn/zLuvja72Ploqh1DedfszO5XDlQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(261102123227099003)(11063799006)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(56012099006)(10067099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: i2qEI6JSBChqjwhuhT6GxctVqT8qFQnHDsS3POzr8BBnuVAeQWQFsLt7sgsNBl1MzB3Q2UN+EspLV/TjtxiUVg0V47soo1BfVpN60s1Fjyw0nCnGyOPL6/w+oX9yDtg9xVlM+iHM5BiVbcuNqnQfxe9uxPtokOVKtUxu2+XORbR+/NnhI5en9fNOZPh5ix7F/wZ8qnvgCeYLsUfdXLS3RxzCLsZz4/RMQt5ikxuz9gM+WaDrQQau+6q0nfnTWCzTTMvzEHjIf/B5Q8o1IF3V36DL3Az995ufZrM+yNXRZFWHg5uOpW0cm4KtX3tw2HDdqfimU+Vg6NLI+5KTO/2iLWcHchV6muwCZ6Tcvtq8lPDDwsVpiaUhZza7aXoHd7ZXp5bg2+J9kxwCUq06/K2H2lbEQ30Aq3j3au6jjegF2P7NNw1S/Y4Up+psYZMyWdc1
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:13:16.9860
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e757749-ed2a-4960-2907-08df5513e09c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7756
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021325_852126_47C215DB 
X-CRM114-Status: GOOD (  11.01  )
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

Take the synchronization reference under the driver lock before
enabling interrupts, so the reference is taken even if that fails.

Route synchronization errors in stm32_spdifrx_get_ctrl_data()
through stm32_spdifrx_stop() to release that reference.

Fixes: 03e4d5d56fa5 ("ASoC: stm32: Add SPDIFRX support")
Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 sound/soc/stm/stm32_spdifrx.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index ff296c25e6b8..c54e910cb734 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -322,16 +322,17 @@ static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
 {
 	int cr, cr_mask, imr, ret;
 
+	guard(spinlock_irqsave)(&spdifrx->lock);
+
+	/* Callers always balance refcount with stm32_spdifrx_stop(). */
+	spdifrx->refcount++;
+
 	/* Enable IRQs */
 	imr = SPDIFRX_IMR_IFEIE | SPDIFRX_IMR_SYNCDIE | SPDIFRX_IMR_PERRIE;
 	ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_IMR, imr, imr);
 	if (ret)
 		return ret;
 
-	guard(spinlock_irqsave)(&spdifrx->lock);
-
-	spdifrx->refcount++;
-
 	regmap_read(spdifrx->regmap, STM32_SPDIFRX_CR, &cr);
 
 	if (!(cr & SPDIFRX_CR_SPDIFEN_MASK)) {
@@ -480,7 +481,7 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 
 	ret = stm32_spdifrx_start_sync(spdifrx);
 	if (ret < 0)
-		goto end;
+		goto stop;
 
 	if (wait_for_completion_interruptible_timeout(&spdifrx->cs_completion,
 						      msecs_to_jiffies(100))
@@ -489,6 +490,7 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 		ret = -EAGAIN;
 	}
 
+stop:
 	stm32_spdifrx_stop(spdifrx);
 end:
 	clk_disable_unprepare(spdifrx->kclk);

-- 
2.43.0


