Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E76E606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gbq2pRen;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zbaXSe63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6NakgijA2i1kCddrswuM2e3miug/4HyUojbD1JsGzT4=; b=gbq2pRenQtlEqsInYX0q0U14te
	8w5HfXCfhfLVZbw2EVlJkaMKWVzm5aIHsQ/pzH6BRvJk15QVYumH3Bob/2WcBwkkFYMcSiquyLP45
	meegU4c9P4ND4SNHExfuKK9Hy0cqD5t1dYZmdYYGJUCmvDg5rFNtk9YB4ZjwSBENOjvlehgITGDAF
	kvCIRrVxL2l7A4mpnbWCErjXpRRd1284l1xOEMG9znwlJiIh/Zch5lv3mq+gCaElWepyJia+f2dck
	DSpbjhmyUsEmHATMA5Zdq2obBMVJ6I4+qkgqxAl5fLohQmbjNMWuBgsTTnnBPMS7z55wSN434NBGG
	cdiGzvOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAa3-0000000GiA1-2Cj0;
	Thu, 17 Dec 2026 12:27:31 +0000
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAa0-0000000Gi8z-3mDu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:27:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EB+F/zRd5feHNKyJvczf5f1SGOn9/9i5O8JlEouhTl1757iXlPrDKYeloWcZrd5Ouqo2WXGgLZunZHLOx6FTFS9cEZOMrSnPcLeRpi8xRTdiPsmHyDfZlZvkqlNQt1GMg1F2F5FP9C0URwz88FxDuj/Wbhl8Xm7E9POm8/etV3IPNY8FY0TT8FMKLh3w+tClL1PPIZHZTyyIapbkVJ5DOIaL8syzruKWaX2+iG4dasiuKKJpw2NB9vDsFtq5pAMlVqUQzpcNv5mW0HEAmy2SaOyfuzIc020OQ7D19StL7Qsh6acSz8/6WgTsC4Q/qSmka0z4ET8r8Wqw8PszTtXWrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6NakgijA2i1kCddrswuM2e3miug/4HyUojbD1JsGzT4=;
 b=RcUEJwqbpLCaDLJxR25uZK+01CMnUNWuQRrtAvRTzxOma0k/Il28EeLdtGJAw3zd0a8X77Ln3W9COIDSEubU62OoXYIpxZWE2mqc6ch+JT8/7hbTJEOMeSmikGKXzkmMCmBJA7HS+zoA7kusn34wJ/3jdIMHyBVIPWKaG3WjDbU0x6a+EgopMvA6e7PWJKTsxWdzQMo32yizph1qxTb+UXZG/+7uYK3rC6VgFwbwkxk90U9hicBQ7wWgvDe2MZKTVSpOLCAV4PT5IPq8CnUIn0zxEZmffYSuuZZ9zoHIbpz1BWjDEv8xyzwJWmXUWlVt/f+eeEv5Cnm/3kPKfK+Z3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6NakgijA2i1kCddrswuM2e3miug/4HyUojbD1JsGzT4=;
 b=zbaXSe63qGWlnHZrBhkYhgDgo2N/RqcQsctSDLXfEnsbvwyz2tQ6uFCZL9NT6D5ADZMDMoVZn+VuT6jIUpr9ilWCFTkPe5mKXQPqJAfGfnHcKZmm1zeEqEWh6wrFy9JilmJP91xMz7+a71z2vWTKHXLfscFPEKBWHL1lckgsywc=
Received: from CYZPR17CA0024.namprd17.prod.outlook.com (2603:10b6:930:8c::8)
 by MW6PR12MB8998.namprd12.prod.outlook.com (2603:10b6:303:249::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Thu, 17 Dec
 2026 12:27:23 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::9d) by CYZPR17CA0024.outlook.office365.com
 (2603:10b6:930:8c::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:27:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E85.mail.protection.outlook.com (10.167.247.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 06:27:20 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 06:27:17 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>, "Shubhrajyoti
 Datta" <shubhrajyoti.datta@amd.com>, Daniel Borkmann <daniel@iogearbox.net>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on ndo_open failure
Date: Thu, 17 Dec 2026 17:57:04 +0530
Message-ID: <20261217122704.3807004-4-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|MW6PR12MB8998:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a8f909e-cf22-4d6b-c9a6-08df5c39197c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|1800799024|36860700016|261009221727099003|5023799004|11063799006|261021121427099003|261009223027099003|261009223327099003|261009221227099003|261022105027099003|261009220027099003|261021123027099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: m3OwWhHq7E11k0Z02fR+kQDbE7aEIHJbO+e+xtb7gYiZgFL3uAkSugnulJeqCUzY23/mwG9jMicFmifik2xRV4hhZdWObukfHk4I7NLxHlfZC9/HcFLxJ3NjGHK15NelmUBJR62Wbq61VcxRmn3LYb4pheG7L6NHHSH//5uBRnRNhcjEUaUVsmQSMPGqN0fWX38Ss1IRn/CF8J+CIA6Hp5ZfJWp2xUMBMsPGbBnV+YNaVT7ie9iONUZcpsp412BCp7WWIdQn4curUUlDTU+RY5Aw4wiMWuztrIGk1jQ7xr6kY/V6dEvuvtHCoNbLDi4GRcDiri6UJwtSUVVDxhpjNlYj0iD01tI0IQ89X2xXYjRi/FPQeJCLWp6ZJ9TW896yCBADWV2MFlMBJafY8FkV8bXqnulyiFrKVk+wkyQW0llahjcruBqk/TdLJv7kJECs+LImw2Ve9rbdi9d2eOKVm+sluLZeuZxFZTblaX5Q+A73Qv7fLU/5jbIDTMecWCH8LEgkwDFd8viPKiSDToqbw1Q+AXph9bw6ycGlEZ/C7rjSY7B2y0FPUJZ9h0rRD41NWNvGWokaPxEtpL4r3Lt3tEMYYUatjAe05xZOnq/oRBzHcz/44bDXBQic6/1PlikRRrCwL6v2iPO5umsM6tmE2k6Wjb8CpPFGpE3I9lOR0aGFU1Tnq9oKt8eBysSRi/yruZupZ8UbUv2pDA295wJ9Rw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(1800799024)(36860700016)(261009221727099003)(5023799004)(11063799006)(261021121427099003)(261009223027099003)(261009223327099003)(261009221227099003)(261022105027099003)(261009220027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lhZoH1acmexnxpk1Ysq60lCUk0Bx37GVhwh1GJVlssy7GKhLvRlPacc9QG9jkx9qA4nydEC+jg9bSU6lCBmm+r1B4rWP9jta2cslqaVcONs+uZCGnscpj8dIoledFaiWjz9ye6+eGbPs+xFkQ9mka9hwWn/YmfRfKmAaPaX1A+ta3y9sxJFD9iWnIAVA5ZPCEFSCOiKHAI5dt1y/cOF6fjfbKJR9IwxOr+fdwYbtsBQBqRJKazL8KE2PVNoOH3to8txbO+JuMCZmfQQsAaHRgVg/hG0S5pN4/c0Mjoxu2AdUNKll0lJXu/EfxQI7c86JSJhh3kTHbvbQF9ZbkEYSiLJi8aXVryAs9E7Oc1+7j+QmJ3VctndyyxadsAOVhbgOOvVvydd2+2IoC4mM0CZaEOBFbml+TIfbDTqXMC1X5X5afMKKa7WCbPdAQjxnsWPz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:21.9491
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a8f909e-cf22-4d6b-c9a6-08df5c39197c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8998
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_042728_943167_6EBABAE7 
X-CRM114-Status: GOOD (  14.70  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the non-dmaengine path, axienet_device_reset() allocates the
descriptor rings and RX buffers and starts the DMA. When
phylink_fwnode_phy_connect() or axienet_init_legacy_dma() fails after
that, axienet_open() returns without stopping the DMA or freeing them.
The DMA keeps running on buffers the driver no longer tracks, and the
next open overwrites the ring pointers, leaking the old allocation.

On both paths, axienet_device_reset() also enables the MAC transmitter
and receiver and, when the core has an interrupt, its error interrupt.
No error path disables them again, so after a failed open the MAC keeps
receiving with nothing to service it.

Add an error label that undoes axienet_device_reset(): on the
non-dmaengine path stop the DMA and release the rings, then disable the
MAC transmitter, receiver and interrupts. The MAC is disabled last
because the core reset in axienet_dma_stop() enables the transmitter
and receiver again.

Fixes: 8a3b7a252dca ("drivers/net/ethernet/xilinx: added Xilinx AXI Ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index e43bbfd2b0fb..877bb3d891e7 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -1748,7 +1748,7 @@ static int axienet_open(struct net_device *ndev)
 	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
 	if (ret) {
 		dev_err(lp->dev, "phylink_of_phy_connect() failed: %d\n", ret);
-		return ret;
+		goto err_reset;
 	}
 
 	phylink_start(lp->phylink);
@@ -1784,6 +1784,15 @@ static int axienet_open(struct net_device *ndev)
 	cancel_delayed_work_sync(&lp->stats_work);
 	phylink_stop(lp->phylink);
 	phylink_disconnect_phy(lp->phylink);
+err_reset:
+	/* The core reset in axienet_dma_stop() re-enables the MAC TX and RX */
+	if (!lp->use_dmaengine) {
+		axienet_dma_stop(lp);
+		axienet_dma_bd_release(ndev);
+	}
+	axienet_setoptions(ndev, lp->options &
+			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
+	axienet_iow(lp, XAE_IE_OFFSET, 0);
 	return ret;
 }
 
-- 
2.25.1


