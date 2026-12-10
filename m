Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A95A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqH0iUsP;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Gm1AYz5h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=; b=MqH0iUsPmS2UEg
	QTWYhnZlzu0zqVbHEL4NGEiWwJ7DQOyJ3x7POcmiKuuKkhoNoZrt8VC2okTKC6lSoEpxLaIlS8IyX
	7XJNtdbrV6XGlyPefFZJNVucoWYt72GSaYGNYK9BX/MM2QcQA0P63kZbg71Y+fg0fVPdonQv9CZ2S
	zJZ9zusakq2sXrQldeixJ2YYV0/VV7XiGjn4P8Ftaa/K+mnkt+k6osrF1Zkr4f5/26CuPzuyw+8Cd
	bhEGcxrcCp6h/WD584cOhncVqVW/nrpdd+TcqJD1tCb/1CYKwOEJm0IoMDxvYUGNJzds5Eio/F3TH
	YSMQuYrbhk7GMxnTBLWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhGf-0000000G1p8-07O9;
	Thu, 10 Dec 2026 16:45:17 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhGd-0000000G1oA-054V
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:45:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xqc73BCmrIX45Qzu7R+fASeaPxxFemtflbD2TKpmBbbBtryJU4erpqSCstlg+BHyWmbqPBeK1bIMKI5VHprZPGkmsw8giu+hlbOT5KFIi/sKjzGn4ZPIsZgXhX1XyATWZqFszAPaPcggmIz8lZw56eAWTIyG/oZCykoLBpFFOqFyjCk+PhAuf2tkbbdopP9Px2WiRGSmu6xzkcngILjmJ1AUXnQP3rOaeuBx4Z2nzYoGrHIt+iRV59w96l9W3dBsLUy+EoIEdSRHbsBKRSmtgcEbX4R2EOArKDhfCPnRU6qzE6ZCuIzSqV7ZkABELMcKcK6vYA6Liu1455vE5fr+7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
 b=bt+HR23S/REmRV9pJ6EdatisgdGwzGtd7f1oVE8fdCSePmZUsbLxbFaROl96Rj/kK/GOcfcaLkTcnRyE0m4YEJJ2ff9okno0EcfshJkkb+OOXx14y/AfJH5kskwkKHbWyOzFEzh/eDziaxP7NmjK/gnlZ50A/gd68CP3nHp8qukpua+TerdfKRrVvyNIn3LxoZoEOrLKZBDqVm+7Yh1uvbZYKknL6nkzrAdfhMxAHhwXs/LrsZTv+V3lI0K9HeynesSfgijJac0tQfAkLQytJwhqoLKKUWLY/7QFUWQZ2Z9dtQhD5vz5mtO6vl89sKuPiKqm1K9p5mWX6bSC+RkUmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
 b=Gm1AYz5hv6FqseoXpvbP3QzLlNTUucHRYHRFvQK27TJBZdVAElqLfrNyzq9MMe6lW6MXq/Ab33Z3rp6fVtssz2JzicszHHsZQozECtmZ6iwyQ6JxsU33X8ah1CVhXlmhh6rHMpDUB8L9QBrcuaJS1z3KyilyYpzYYqh6Y3wdNp/+vyo/u0jY7MOZB5Lw2a2gBiY+VPZbu3p5ahnA0tiGLa0gq8zrYBVPL7gl4GqgYR5FaTDAv5is4v44obGCGsxmbFfO0RvcD4HblabSPPgZx22hu5ZEfU/SqYCN/kkHaimGEJ06DL1fJ2bo/fZUW0Jy/DSrBUk/mtxfhweWjZr6CQ==
Received: from DUZPR01CA0047.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:469::16) by PA3PR10MB9270.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:4da::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:45:10 +0000
Received: from DB1PEPF000509E9.eurprd03.prod.outlook.com
 (2603:10a6:10:469:cafe::3d) by DUZPR01CA0047.outlook.office365.com
 (2603:10a6:10:469::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:45:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509E9.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 16:45:10 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:46:21 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:45:09 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:27 +0100
Subject: [PATCH v3 6/7] mmc: mmci: stm32: fail the probe if the private
 structure can't be allocated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-6-025f882cf760@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E9:EE_|PA3PR10MB9270:EE_
X-MS-Office365-Filtering-Correlation-Id: 07cde823-d48a-4949-d1fc-08df56dcf495
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|7416014|11063799006|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003|56012099006|261026140227099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 8lMolP5lGOzIJMDJTcIhR7RUpS0v9iYItEXQP2ib7oP80fHflRRwxIRefHG2+vMHSNSXyMsTji6mFs95cjzg0HgPViqFe6OtOylBjF3ver8dMCMUqu2AWTC6cKU53Od9wsRaGBzXE0mOgKjrlqy+15u4CtRWBo6uh+hy/Y5vCiysxHtURieG0kYQeL/btaCd0dWFKU9CyCtoVUsdFxljHkYL79nlfmZCsuLXtQEcUzZR2S3VQ0l49nmJ+R1l290LKyIHL3PoeTcpLn+ynA0PHvR3AwmmUXc25gCzd/uMNysw7hwdxZkMGzHZ5RPpg5XSrhw9cH9pGqQorLSYTdaY5I/HqM/xcMxZmpxlf+D6qgvXgo5sUot0F7fhlQuNVgVqMeFSHYlaMT9NKjQfo5FHjW84PmBBOnQD/Mvfaz6wTiB/MhorwREsGpPrJIkq5L5RQzh8CoIrmcsXZZ9cKKZGWtc9A6sSGncb2nJGvBQouchIMpXh8fhuJlGeKW6ggsDV2cggPIdJ58Dm98V5+y0+LZ/EVUw55lJFeBn+RxjXlFX39nv/4XhmSzOnOT/NO7L0BE0IGsy5uHyaCtGJYxRCMZ6jo1BU2zxL4p6exM/0F5ejM3HxxtH86PX2tn6fWJegDj1hb2OxY8Zld8iktRqaYEJlfBcbfFOQ2zq15Wil73PtlNPmFh3GWPVGvj07xQ54IaddPCrf8GMe5U26en3B2g==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(7416014)(11063799006)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003)(56012099006)(261026140227099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hkyWqJUfhFc5hzIj/9ttbVCT2ANVz3q/M3sSUsMkDDWdov3lXTI+Yy8WVnQCSgeney2Li8FfBQ/OmUDtEnsNKjY+1SJEXOS5EfVCIsoelqutTc4RJH7JnnDR9mwK5uPcjhmkBS0MuSLBHKPaBCFL6ojQvtyTzptuQ6W0lMIulS7Rh/RNIgrLtLcXMemM20JB2UMVDFAjwoaQiYOI58/N53LkKXWzu2KxB2yc96lnsmggO10rrqUmPIFpekRX1DKU+8Ad8iVRXE8eoEZ0CFBewyNP8I9gIeg0HgqeCATi4QljTdL0FJ7FNPdE5pxj42x0mvkbab7IfTJE+s309a/TR3t+pU4PKMr9+4AZd2LdWP4owc0Yv0jgpcoNHD3yQjnMb/st4I8Fr/8hbQuk6BbYdV0DnOZ6OpclvFooZ7G50Op7f1TxLitC9iUxIvDfG5Om
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:45:10.4993
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07cde823-d48a-4949-d1fc-08df56dcf495
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E9.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR10MB9270
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084515_064912_508F108E 
X-CRM114-Status: GOOD (  10.34  )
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

When the private structure can't be allocated, sdmmc_variant_init()
continues without the delay block, so tuning silently stops being
available.

Now that the variant init can return an error, fail the probe with
-ENOMEM instead. A missing or unmappable delay block region is still
silently ignored, as the delay block is optional.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index 9c4098ce9b73..322bfe0a0945 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -761,7 +761,7 @@ int sdmmc_variant_init(struct mmci_host *host)
 
 	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
 	if (!priv)
-		return 0;
+		return -ENOMEM;
 
 	dlyb = &priv->dlyb;
 	dlyb->base = base;

-- 
2.43.0


