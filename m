Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E09606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aOYwYr/e;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VsLK8lXO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RRnAV/xqDj8ouN0WOs54arnsqzdFC1JaQxZdn/UfwAU=; b=aOYwYr/ewQRsM2
	U5O2l1GpDe6RRX0SMhTLzVyR4XXHM1FcPgSPPAc7I6+0QhvsTC/SfRhGP/4UqdQnt5SQF9ueDF5ta
	atXf4kN0bV9Fz6vaaF260hQIH34Wpb/ydZvvFsM6ZndQrXHZLfw89qcu6EuhZGRcurln07Q49iHEP
	xmQSdSdbqikdfywJexA+cS78Rde5oX8aiOE6L+TigyCnMnUtOz3hJWWUU9J8zwK4y+mV6uvNFH4GA
	/QV5CTNhppamAFkrJ1RPAXPl/7LWiBiV4n0akqukSjpWC1AwF2fM04wjCduhR4ZiV0qSz4K4FLEVf
	VVlnXrw7SWgH8R9EfUrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP8B-0000000HFNV-13rB;
	Fri, 04 Dec 2026 08:59:03 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP7u-0000000HFHy-0MMb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:58:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fgEL2BmrqiQp8oIlGo8UdVwMWZ3PfO//SqGwoKpvXIJMSctSwhcCg8HDF9ZM1U4xebahfKtAMxjJWV5k/1vlKQtTSzt2l/giBHwGJZu7FU+uAd+SFShw7R/jzRF419PEhgpoM1KwUat03ilTluIVJ1vyp17JS9UOUSaygVt+YUdOZDEHeqeyfHtC6f6/YRG7QxRhSCd3ieNjN6xiu6v6oot3HIjI6f5O5+IjUfTdvBLLVz9m1dMCtSxTLoeWa0sinc5DbN5UpQVwgx3c+lqrVKNsEtPqTkZbqxuE647lkavPjmumCrnunknoTC4Vqa1fPsZNvaaFepDGezKX5NhZQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RRnAV/xqDj8ouN0WOs54arnsqzdFC1JaQxZdn/UfwAU=;
 b=jk0k+L+6KWj2o/zZwJmo9Vqm01P82HSWj7sb2XLjVujtRMuhZiy1aD88Ln8qkR2HQYu5KX+v4IY7BxqK1DrDbXY0oG/rTkTfRs0O5m2IpUPbbJspeseZxNbddAMw8XjAeoFRMCN7mOtyOxwfXskBL/O8UY/eobQ5WdFVH/hPQQtl/2yfCS2xaQbSi5FRGhpqxFOP/pwjz0Ipuxr6u9HLlaaX2J9CCF+H2aCuhAfeimZxSWpyKny/HtOfbS2yMzX8v6crJZhQjWK5ZZugHHTbG3mrbAd5Djrfq7rbHj9ciNNC8BkhTKCeARz9j5kgbvnySK6GsXxcK7Hfpv1+jKm85A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RRnAV/xqDj8ouN0WOs54arnsqzdFC1JaQxZdn/UfwAU=;
 b=VsLK8lXOnPoujO93d3Hx+51hLhv01JfvOZRWoft5lxE4iP1jBaeYQVpL1EVz48JkVgXXTcf/rRv5hqIqvxL16Oy3/8KzoLhk70IVDPZ9kuAHgzprC6ovocDzsBBgRA6kt75UEp5AauF6AVZIHHJ2f8J4FCk73z1Vm/6at/BYYMk=
Received: from DM6PR03CA0083.namprd03.prod.outlook.com (2603:10b6:5:333::16)
 by LV9PR12MB9760.namprd12.prod.outlook.com (2603:10b6:408:2f0::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:58:41 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:5:333:cafe::42) by DM6PR03CA0083.outlook.office365.com
 (2603:10b6:5:333::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:58:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:58:40 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:40 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:39 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 02:58:35 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Fri, 4 Dec 2026 14:28:20 +0530
Subject: [PATCH v8 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
In-Reply-To: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>, Michael Tretter
	<m.tretter@pengutronix.de>, Harini Katakam <harini.katakam@amd.com>, "Shyam
 Pandey" <radhey.shyam.pandey@amd.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <dmaengine@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Golla Nagendra
	<nagendra.golla@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796374702; l=2066;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=euTO/3HW2Hk7CL3Q232uclRXRCObl94ygR12i8P4mLs=;
 b=8BC2pLb+ViKc/UskHoHKZJbScT6Y4KMtXMDFo5dGM+dP5t3narGgnkM8Il2iBrysfJVuxMOrg
 hq2QfyQyDp6DJDC/csQujShrePiwDtVi4JE+27h3zb/XrIV+y5Mo11d
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|LV9PR12MB9760:EE_
X-MS-Office365-Filtering-Correlation-Id: ba568417-f14b-4923-df9e-08df51e4caea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|7416014|376014|36860700016|23010399003|6133799003|11063799006|22082099003|18002099003|261026140227099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: OV6rNfyq+i5BYdG28NZY2B4vb+CSut5evrbW03Eey0lrO+lEDjmsSZBuEF3hrtS+iXtbezERQJmdTpMymHXquWxJVVAE8F77rqH1SsozHWm3LVgPa95OX3BE/pEZQEQGdXr5LpRE3uIjHSeIxjdKToqf/RIeAfI3ho6wNQtivOMaLDARWQDvPW0akNp2sGrMi6PFYQQieniwPODa9fu8ab5//+fy/xIIYPyv4gRWR2McK4ALNgkkHrNUdndbhsQPNlw+JVPChuYc4QoGJ9xyxDCRj5YQQHPUohEKmYomQVVXXCI7WViLSwOgsVNfy2cnG8TFnBLS3JXMd22z8xbFMK8orUXWOAfjGh91d71uGkxno+IydAVbIzSOQMmhhUpaFT5iTD1a08MVKRAtuJaP+5JZV+gx9/+kY5OLjRLgKw0r/8fgaQafkK36qULu1cjzRAVClMXtuXvLrENgwdcbqJaEh3K/Y7DtcOfpNjCw+jEnnFZ9yoQYrutLUmJ50HHG/Q5LKhGqUW+9JBpnZ7jBV5nufc0p8j/gYmfhgxxrEfWnqEpIHlHqDzCKaSTg2Ol8WhBVOSSm6x6sTqr6rhKd10dcgUDe3dDFdRE9qzyk/pc+0/C+KjRYtqzwW2Hv0jL1mIw0sv3/FHC0BwiftZo1ss+jbioAgbiwXxW7qmH3LOO1E2fYqhBzeSTFBK/w0H54MbPVqEIjOwDnsc4NEDy6tQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(376014)(36860700016)(23010399003)(6133799003)(11063799006)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7f/WF4aVlqO/tAuS1SODBjFBa4bX4YVs4oMSiFQcdLGuQYkIhAkvVkLj9pSMX5o313o9YT/NadBMEWNGTeK7HzA+JsnGjIkfMOczyESoSVLLaOh1/ZPzyzymLgCQLhcV+AyuNO0ZHtLeLRWkGwEIHJmR/VKPN3ZuOhEldhMb4tTGSiyVAn4t7sSYum2P7vm4G5w1fDjVl+qke5XOfho2Nnf2Yvs8jCKhCdg5oqpdUKmo0C999hbkvznvx5U4NaoT9Y/lhRYEmDki7IfBYhD27otJQms64fpmW8MxWvC2cZ+e/GrTwwZkl9maBWTlc6TN4U70u/HAwgf5LaO19GVADfblHzhABfHn6F1PcRsqTouvUhhIw54xNRkSfiJEKTLRR2ez3dULEAQrdi/LkZbYt6u+nOYJzfwFwYh4jNu+a0orF+FXYcDLxbq+ZKok1dKN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:58:40.7871
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba568417-f14b-4923-df9e-08df51e4caea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9760
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_005857_192976_F6632F19 
X-CRM114-Status: GOOD (  14.93  )
X-Spam-Score: -2.3 (--)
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

Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
channel. Trigger a reset pulse during probe using
device_reset_optional().

The binding requires resets for Versal Gen2 and Versal Net and forbids
them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
path serves all three, use device_reset_optional() to reset the channel
when a reset is described while allowing legacy devices to continue
probing.

Remove the generic dev_err_probe() from the zynqmp_dma_probe()
channel-probe failure path to avoid duplicate error reporting and to
preserve the original deferred-probe reason set at the actual failure
site in zynqmp_dma_chan_probe().

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f972..044e853f7724 100644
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
@@ -1140,10 +1146,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
 	}
 
 	ret = zynqmp_dma_chan_probe(zdev, pdev);
-	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
+	if (ret)
 		goto free_chan_resources;
-	}
 
 	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
 	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);

-- 
2.43.7


