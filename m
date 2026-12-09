Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA2D606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gvuj4AH8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gxcddrQC;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OKjE7Iux
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=; b=Gvuj4AH8icL6fH
	4W4WIE0pv6FEygW6jeV/aE41gexNGak5QsIIULnF75cGf7tqnftm4jnVsCu0IoisbLlAaZ8/kzTiR
	HnzyVYusPMHLpUqfmw4VxFAY6iRRP1bFh/28j41i6cLCNM2S7Q+pi8lQLiKnAH+O4VeL1RxvdIdfT
	KJFRSHso42Y88hHeogTDAMBqlXt4kx38QKj1MqkQohnFxToAio/ZMTm+XaJQQox7c15FR989C+mdw
	8rxs6/AH9SalaNOJLN05qli+BqcKoV7u14+TqH5BbN3YxEj2Zk1vPxoCGFrD1Y8icQyGNwM2uJjoh
	ymlG6gew0pJKj+PslR3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKlY-0000000ChPy-1Plg;
	Wed, 09 Dec 2026 16:43:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKlX-0000000ChPD-2Nf2
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 16:43:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=CC:To:In-Reply-To:References:
	Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=; b=gxcddrQC4rnwMZ7gVr/rqgkVaF
	tkAx7VA7gIcqRKPmNC00c2L3xsVbHZYZi4L7liVQEsYTj1cwdNv167q7YDAzAWobk7eQWfawCunjT
	PqIpkj+qKuo+Tj13lhboLkN7FOWmjCz0N/G028pzCwzA6XOGQx+0qCUG+UGEJtMfuZsNdd/vBAIdh
	irYTu22mPvVOBlJmnHRdzRBHqWqbqKbNdnlO5XHxIcGAPhxqIeFNMSMt1OyK+qDn8rNdGz+y8drVI
	nf26qJ6wKO2ZgRYRC0pT3nD9euewuhMa1cWKlvR/j9xKEMq2eLBI9dSe42xQH6BxE2c16AwgHAtSm
	jlanAIKQ==;
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKlT-00000000uDH-2Mfm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:43:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V7+b4WyWzzgtynatg5ZycxWQY41Gt+g4Xal4c138tZhkBycXT2QH0+bQ0NCkUAyXP6L2FUSLJy5hIMsFSu8wzpeibuztGpkdpmIlVnMjHYyXrmE+4547kfG2cwJtQsFRyJ5xoyAF7ftHsEALO+WJ43rXuAKp5kby2ejg2QaMHqnZe58wNBAR51x3dKVF4VYSn9yRQL9ToTW3rIuLGFDfzFztAg/2rjJD7mw6VSoYkD78Lz7gAwEpNaKSKpcVqssO04LXE6LqCw/H2n/2TMWrAdPAHCYRY8Xb2bMQsqKeKK+9o1l3vVvL8mDSEdbEQnifbEmmzCF337COjb+kFVCbog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
 b=C2xUAU/Ma71GwtP0MK8YHrozbZ3hW8D3V1XWD9DHPoxlqhbPJK7DglAQ5XhpAciJi4lNAIBMLVeBB4hZSNRX72GUy9ET0GKCOZk7w2m+IN7yatGOPYBO2ejtnLUk0Kn/mtqD68XWL4pZniQQ7oywfzEMO7h1L+aShZ/WU86JT23WLElIKGnThOty3CRyVA3UN9i3K0+rCjdjm0Wnkvb8wJAcPKvBadN6BANUKn9/SdKDSdkpZQP1dJgEGjYpck+ini+J8X9xX0NVyxNpYKZRhRdz7In0GABf7rccadVstffBSlsdTFeIxCpdB9YRm72XaY8OjFf7eDFrUCKAkedsaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
 b=OKjE7IuxtLFrjoZYRTBXGt4ArJ7olydHztGIp4ZHbNBsAFHAWeBawBk1rPqiRiPvlhCIXYyWAB43rVomOF4f+rP2OhWbCoutww1kDalKZ7AgkkF08qRVb5bESrcLjH6nVi4PXHQrfht37+LXUCx7oatCxBwZ/z4eOCkVNDEciQIpMNDT6xkr4fNFb/6IlL5zJFbZNJOVqJtDN7FeQPxDKPAKLJ6CA9SDDZUxVsTdBoX7PU/BEom8tsqj5nZz84oz1h0KwyjEAJJR+TiWmaPeYvNgZ+EtLwET5M2kdfWYkCiXEXS1mvUpvdbWyUdqVVSmETBNBWbZc5w5IlwIpURBUw==
Received: from PR1P264CA0183.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:344::10)
 by VI0PR10MB8306.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:231::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:43:26 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:102:344:cafe::50) by PR1P264CA0183.outlook.office365.com
 (2603:10a6:102:344::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:43:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:43:25 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:44:36 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:43:25 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Wed, 9 Dec 2026 17:36:31 +0100
Subject: [PATCH v2 5/6] mmc: mmci: stm32: fail the probe if the private
 structure can't be allocated
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-5-590a8679074c@foss.st.com>
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|VI0PR10MB8306:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cbdc349-63d8-494e-ee68-08df56138bce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|7416014|11063799006|261009223027099003|18002099003|22082099003|261026140227099003|10067099003|261022105027099003|261028144727099003|56012099006|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: PZ3QWuID8sgMkTQM95yjU8p6az2/91Mb/HT4/64dCiaf6U3ZjRVOcztTaVzwSejStoBcLjqpIj52R0Gvm7y/KPX7753OHUU9Z8WPrxrLpj13zttSstG9awXb3zExv2Mmdxr8qG9ZFAr9ol4r0rv1taHlZeW6RbExTt2B1M7UDiwNPQ7Wj32u4jsnMenf15nNU59Evs6+nJ9PwuG33e/Okn0MaxnBZ3zZBlLQM2h3WD35tGpH2mVlv3U/88QC2Na4AZQziP6zl61GIMJ7IGrT9rWoTiIJ4Y/HdD2QKtDL6hpk+IA1SiZM5ASLmINCU5VgWaGFzZxUX3QdYfSAzx/JcPa+XF28R2aorbddAIiryafIz4f1ABBkrqRpsSiPUi/oW40vptZBWP/FpyuWv1PKe2SrA2/KFmlavjSJPFQzZdGV6oKsrz+XcWtalDXMRNvYzwyKvRf2Y7zINgypGvgNk0FP6yYdIOAaxr+BpYNFngAsAbt3AO5NlzemMjeEcWls7Cg02uNvsGaHNcTthBzimyVZsY3rP8ag0cwpEbbJ4JUatW9dUkZqTnG5u+CXN/EG9GcSQqxGizyM+BQk8wy8dEsVK6Ncm37XS4QDGZ6bkorw/SoFw1/KRHajMEMuOJ+SpHeDYBTpiLqSYHhSuLRFuJHOZOxFQSkL2SeM1L26QeIB54I+EZttnXqwHmmi2o/kib1Pz91rKVo4LJiB4BEhOA==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(7416014)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261028144727099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SUCrdAcb0vilEqYRCDHGPMgNs12xTiO77RSq7a++u1i/DGu+EDJAXBLkoWHt7G2N0NQ5RS0Q574yNPunmZ+ImEko3GUljDmlXRnU4T6WuIYjY7Yov75pWAuPZ5GHTLwD5Q7EImlTFv78KB1O8aLOngJfvTuqc8K8OqCWabXfq1rLlOXne7nl17fKqhWOxhqxCeJPIUv/jESC02f/0POwCAkq0Ly9m6+uooNRXDe4HudtzU4PzSMiJUwqd5kVXanqWOsQA1xRwYEIgtv3sii7xo2LNdidqFWihxc8WVKWEm5SlLEYuo1d7ttPqqFn0RiQKpo7V5XZJ0Fhy9k5DDxnGl6O6MZzakivmb11BrtvfFFVhnj4s1L4k8RItyj/eYg4ODsf55HydpXtMYXZiwCKMHxZfZJZpPhmCqV6P7cjmAS7nYbEg5+fj6+7IIK4lzTV
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:43:25.9110
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cbdc349-63d8-494e-ee68-08df56138bce
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8306
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_164336_317736_137EE37B 
X-CRM114-Status: GOOD (  11.66  )
X-Spam-Score: -0.2 (/)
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


