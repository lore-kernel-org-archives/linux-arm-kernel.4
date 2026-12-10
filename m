Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9A9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yi/3pUrh;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SWw940b9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=; b=yi/3pUrhR4nUzG
	J6u1UVSE5zGfcd1n7QmXvM80e4wkAl6FH08zfs1eJuUQc9Gnsav4Q3SKhRtc5peAVT9bud1gocywS
	w+S+nNQkfcyvFUwXwulLopy1o3kB19T2x0kp7xRfnsqzPqjLYmz9x8mFTF+f7nBStanlxlLdLUL2H
	hC3swH0DwTMh7LkvYcWi7MTvULkshJ//ucAt/ZnVepB1lyhkSPNFgeT+kt7FPec1hIT5BeEWbu1yN
	ZH3VExQoFlG0ALgSkwAzvsDe1xXp7TwuPe/yhFvbvtcq6UnamCUPz7PK13SFPgyfuPkC3R8/6Gm3q
	1qEb2c39A1WkWPQxS+fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhG1-0000000G1Zg-2oHc;
	Thu, 10 Dec 2026 16:44:37 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhFz-0000000G1Yi-03Xr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:44:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=URyHtllzhvvtErv/FuFry74CA7CkqCiWqq98iOKT5thP5Y9tNvifccuKXF7hQoVwBult0lW9LWjbNItDAU8ECFXVyyhSQ201FxlZlr63s2+jYz/3K7KTnSW/sjt9/qFzGVZFACl6zkq7xfsgU1OiDk+LwnBtYul2icdvktPyn4fuON1Wok4nVuXy3+HH+PWAOBwodZdbY15MDz2nyccWYp/DW5o2c4fH8Eb7HYvFYnskEHMOsqF8zvD6WGVyycWPH6FzF1VoEmVvgg6QT7DqgJXWzYdbC/NbeaMWgLYksJQU2ki5x2ScHITR5U4qafhjOEYBrwTSQpHV3CIJfWvdwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=NVQ5Kfi7/Gz/daHywT4VvgRnBrha39dcnNsYSbKAj7StL3yrDR3ZdJuFscMQK8QSWpTphRWuL3P05lR3oQnxhr++ajFAyXTkcW6gEuq41QD6bHEI0YjOjm+H0HoJANWmJHT5uUoTg+WHEDBsI8f0mhARu+zZ7GOFItVpMtdVIaJQhH+XctjpSMRGwZppd8HqlutSWTwg+LgD7OHLQaY37Sv9r8OGwWdk884AnADTzNl0pSBD+JWNL8fWKNvyUjjtqVQzyvAos2aZhF5qT7uCIDfTu/cgghrPMwn2J/rRHno31PAqGVhu8cInRvfXL8UqTRsjvafCwfn0n/TDw4tzeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=SWw940b9DddcijFlrTCYpe0YVVmdqC9Py3Dfl28X8ek/rCxLsvWmROv4f10BWMnC2rPnM009bnuk3vY2sNsyk6VT4p4LrQK/X/3/yZ6JdQadgdz3e+kUiaNpEIylrtD1vlub4dchTmjCROTxElrUY1mLwLWk/91pcBzWSRB9JB72Rr9148pKi9wx2VlXOgtoOSWIbReR0j3O+saXCGM7xhb4oGcMcKL3d60Aw+rR5HC16AGkXRmDFgu3VvgOHht2rckaOMU56pybzK9usD0xAPqTcl5XZmwKioEIqkMXU12VhDCb5SL/dYGujap3HxN1QIQTB5GlxTg9D2+Cp3KWMw==
Received: from PR3P251CA0004.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:b5::16)
 by AM7PR10MB612027.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:185::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Thu, 10 Dec
 2026 16:44:29 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:102:b5:cafe::3d) by PR3P251CA0004.outlook.office365.com
 (2603:10a6:102:b5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:44:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 10 Dec 2026 16:44:29 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:45:23 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:44:11 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:25 +0100
Subject: [PATCH v3 4/7] mmc: mmci: stm32: introduce a private structure for
 the SDMMC variants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-4-025f882cf760@foss.st.com>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-a1972
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C1:EE_|AM7PR10MB612027:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b3c41de-0a05-496f-c4c8-08df56dcdbf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|261022075727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: mypfICT5gDwvHAvEWS3NEAM044NnYh2sPLsgKoogTpe7rdwY1Jl8iTn5hht5SHb9QUfCZnfBdwRmIYmIoGlvhL6EfxXKHg+A9BSDW0HRewxnwCd/WwVIYsWDzQXsjiJBO8XyxvwrfQh05h10p3nowWtKu1ONX8Bn/Zfv2ZTvcktv+ovJzU37NjaC9mHRqO/NiihHCHNa6TUyE9mHk9oeAO8lnmgXNnlG4wusO/zjxiH9h2kL/eQByR/EsNfxD+T38Zt11vxeFrHrNnwrJsOLq34FhUmUqRwK0vbXs2rszZhgkjynA0lBWV8f9N/GCuM52D+DlxQjREwlIeBtBmGpaWYQWxVmN5TyJ9jzTBqQlIo4qm2xct5ado3/Mor456fP0cZNA15VDnnZ7lJVVceuasw3LyV6mFiv/j9lKedSBSPPW22keNWDEG2iWWqkYPpHKeXi1OR23iJn/nEcBrb5sIoNR7g9G9hgdDqtsV6apC7fBRpkFWBaP3VIQp0QI0woV5HQMkGIDjxgJyEyhHnS0GK2ymB3wihlPl6246IWJp7247jqhARUN+h5CYVZDzvl9AhfhklXk8a2nqyRinQ6p6TgIRq5bs/G2hbDxVdqVlRz+FDD6u4dmPMBrwep7zHDj0UqDgQw/T5dCXpjaxBkV33bZmk3fye5eYQFidw5ly/XPLyr9jqr/YOf7PoMo3qxRgbMR42OUDYPlmcotUBpWg==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yNagoLL5XhLcKXJBlNLAmvBS57DXTLTJqKxlHk2UzB+EzTldC9LhuAd0OS2r5/HMHbxY3+NgDKED6yP+iCHVROWTpr1DaurP2g3r2hmf3S4mL9Bxeh4Qp2DgzoD66r2wS5PDpjyKlmoWUooRB7Rso4/NzfYJjU7NwLIrhuwRXXHLHVOUUSzvf2m8QM9osF5eallNpfFxRjL6T+O0d2UabVO71KjZKHqYxg/lCne2kSggJ3QEMnNLRJ5vY0QiG3iJGK8Kti7bWs+rZzzaActHY8xJ4psA7Zg1hQiUUu/dMxKUKban+cig7lFQxwAdBCs3FQcOtjFozVB0ad1pv0xK1F2q2CpGQj61xBU85h46ABbXNDlyQBfP2H2H7mVHrt4exqL/EbnqbruNUArZUa+UUuYt1wAz0a0Jllz8exlkSAmXR57wDxC+iNBBjLWmAcHF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:44:29.2042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b3c41de-0a05-496f-c4c8-08df56dcdbf8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB612027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084435_076431_81531495 
X-CRM114-Status: GOOD (  12.47  )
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

The delay block data is currently stored directly in host->variant_priv,
which leaves no room for variant specific data unrelated to the delay
block.

Introduce a private structure embedding the delay block data, and access
the latter through a helper, so that further variant specific data can be
added without touching the delay block users. No functional change.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index a50dc58336de..2e5135fcd326 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -79,6 +79,17 @@ struct sdmmc_dlyb {
 	struct sdmmc_tuning_ops *ops;
 };
 
+struct sdmmc_priv {
+	struct sdmmc_dlyb dlyb;
+};
+
+static struct sdmmc_dlyb *sdmmc_get_dlyb(struct mmci_host *host)
+{
+	struct sdmmc_priv *priv = host->variant_priv;
+
+	return priv ? &priv->dlyb : NULL;
+}
+
 static int sdmmc_idma_validate_data(struct mmci_host *host,
 				    struct mmc_data *data)
 {
@@ -361,7 +372,7 @@ static void sdmmc_dlyb_mp15_input_ck(struct sdmmc_dlyb *dlyb)
 static void mmci_sdmmc_set_pwrreg(struct mmci_host *host, unsigned int pwr)
 {
 	struct mmc_ios ios = host->mmc->ios;
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 
 	/* adds OF options */
 	pwr = host->pwr_reg_add;
@@ -504,7 +515,7 @@ static int sdmmc_dlyb_mp15_set_cfg(struct sdmmc_dlyb *dlyb,
 
 static int sdmmc_dlyb_mp15_prepare(struct mmci_host *host)
 {
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 	u32 cfgr;
 	int i, lng, ret;
 
@@ -578,7 +589,7 @@ static int sdmmc_dlyb_mp25_set_cfg(struct sdmmc_dlyb *dlyb,
 
 static int sdmmc_dlyb_mp25_prepare(struct mmci_host *host)
 {
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 
 	dlyb->max = DLYBSD_TAPSEL_NB;
 
@@ -587,7 +598,7 @@ static int sdmmc_dlyb_mp25_prepare(struct mmci_host *host)
 
 static int sdmmc_dlyb_phase_tuning(struct mmci_host *host, u32 opcode)
 {
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 	int cur_len = 0, max_len = 0, end_of_len = 0;
 	int phase, ret;
 
@@ -633,7 +644,7 @@ static int sdmmc_dlyb_phase_tuning(struct mmci_host *host, u32 opcode)
 static int sdmmc_execute_tuning(struct mmc_host *mmc, u32 opcode)
 {
 	struct mmci_host *host = mmc_priv(mmc);
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 	u32 clk;
 	int ret;
 
@@ -737,21 +748,23 @@ static struct sdmmc_tuning_ops dlyb_tuning_mp25_ops = {
 void sdmmc_variant_init(struct mmci_host *host)
 {
 	struct device_node *np = host->mmc->parent->of_node;
-	void __iomem *base_dlyb;
+	struct sdmmc_priv *priv;
 	struct sdmmc_dlyb *dlyb;
+	void __iomem *base;
 
 	host->ops = &sdmmc_variant_ops;
 	host->pwr_reg = readl_relaxed(host->base + MMCIPOWER);
 
-	base_dlyb = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
-	if (IS_ERR(base_dlyb))
+	base = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
+	if (IS_ERR(base))
 		return;
 
-	dlyb = devm_kzalloc(mmc_dev(host->mmc), sizeof(*dlyb), GFP_KERNEL);
-	if (!dlyb)
+	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
+	if (!priv)
 		return;
 
-	dlyb->base = base_dlyb;
+	dlyb = &priv->dlyb;
+	dlyb->base = base;
 	if (of_device_is_compatible(np, "st,stm32mp25-sdmmc2")) {
 		dlyb->ops = &dlyb_tuning_mp25_ops;
 		dlyb->min_freq = 100000000;
@@ -760,6 +773,6 @@ void sdmmc_variant_init(struct mmci_host *host)
 		dlyb->min_freq = 50000000;
 	}
 
-	host->variant_priv = dlyb;
+	host->variant_priv = priv;
 	host->mmc_ops->execute_tuning = sdmmc_execute_tuning;
 }

-- 
2.43.0


