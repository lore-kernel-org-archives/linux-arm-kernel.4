Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E6E606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KjitSaM8;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O0ggAVtH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QneoAKvEd74okKTeSHbl7pmZIB6VaMzGpK2eip2ENHk=; b=KjitSaM8YWtwK7R4i08dbGRkwe
	qkguTJLhATPwz36Esk8/yHNfyy4qW3Db55Zw3qLcHm/d9bg8uUjq2qKId+w37amyZ2z+vdB7ofBS2
	BM0E6CfPWW/bch21Bfwnq0uBzQSsimJdH9zGpGwVWGpgLFAPJ/Tr7zQDjaZYKy7WQBD/Rl7zq6zn4
	wtzibkHzaP3i6SNtcSQnr4V2kTHppBQb08RhVVwhmixXlo4rx8ZMZoZvGNP1Tf2SxvFkZovpqlPFM
	9EMo0Yrd6DRN75AQ5X83oA9goNHq49NN2PViN26urZ7DaLOp3Jg8wg9Z+DSikQo+mU+CNVgaXqLCK
	bpVUchYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLkm-0000000CtaD-0imS;
	Wed, 09 Dec 2026 17:46:56 +0000
Received: from mail-northcentralusazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c105::5] helo=CH5PR02CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLki-0000000CtXD-2P2d
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:46:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RJtoKUf1NIhmZQx+2ESCSiBLihZie0yIFpjuWUoD5YWOLVvoZkjqZVQuSbsfSksrpwYCwpXSoaqKtmacQ4Abrb7O3+rvmmhYbRhDkrCczoFpSAjZfPOoIFeNeslSCW+J8E97yS0ItFt7b5e98Klf8I/e7Ecj4096dpE6lXlDzK8ggTHDm154KhR3FhvSibZ0fE0gB2Yg9Cz9cd+T9ZWV+AoUwuxKF3hZ/SqV1Fhf34elKhG/nyvbclOLW6enXohs36BtRBsEw71zWEXKsBPsfji3ox4iATsfeuvtOICZDYc0xERjLILtr2mMC+vENLaUBnk0gswZU+sK6iJjz72apg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QneoAKvEd74okKTeSHbl7pmZIB6VaMzGpK2eip2ENHk=;
 b=Ing0C1wt6UVQQtbWwIIlGysdptkvKZvjDKGQjAN5Nb1ACtwm84i8qiZftFkOxwP/yi9NnYWlRDI8mScYRLIZMltAEa6/vW15QXi0tpp4pHKFGdlD3xXQyK1Q85bDCCtRqA6XgBgmTg5vG0vHCFAODZuakiwHE4WibWA3TcJdJuoHib74FSou4T37ife28gPvXZrUu4fb019MzEKx4EYD76QTO4CohZuBf8DzZlgrMAZ7c8sn4tZZFR7Nc5gam0Y2X2gwqas3Hsu2Y62AzXJgJA1uiFRZDoYIcQ1AdjDKaLu5yhispB6hxVBuPep+eXcM48p0QNbT/JWCU9iddznkdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QneoAKvEd74okKTeSHbl7pmZIB6VaMzGpK2eip2ENHk=;
 b=O0ggAVtHBhli0Wip9Tm7jarMjcSqq9tatuSSI6xkMiCheN5Uuw3INIjd6PCpyR+OfTyu8dSQ03J2VV35IMH5fDUoRy5uurUc+757Fo96Xs6wmS9BJ/2NGHHKnvDG1kNEXtnbqhhBbEUlWu2J1r2WEIzJREjQq758Y2/XGaW8NRw=
Received: from CH2PR08CA0018.namprd08.prod.outlook.com (2603:10b6:610:5a::28)
 by IA0PR12MB7508.namprd12.prod.outlook.com (2603:10b6:208:440::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:46:40 +0000
Received: from BN3PEPF00022BC8.namprd05.prod.outlook.com
 (2603:10b6:610:5a:cafe::a2) by CH2PR08CA0018.outlook.office365.com
 (2603:10b6:610:5a::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 17:46:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BC8.mail.protection.outlook.com (10.167.248.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:46:40 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:11 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:11 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:46:07 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: <netdev@vger.kernel.org>, <kuba@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
	<radhey.shyam.pandey@amd.com>
CC: <michal.simek@amd.com>, <linux@armlinux.org.uk>,
	<linux-arm-kernel@lists.infradead.org>, <shubhrajyoti.datta@amd.com>,
	<daniel@iogearbox.net>, <andybnac@gmail.com>, <git@amd.com>
Subject: [PATCH net 3/4] net: xilinx: axienet: Unwind reset state on ndo_open failure
Date: Wed, 9 Dec 2026 23:15:53 +0530
Message-ID: <20261209174554.547951-4-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC8:EE_|IA0PR12MB7508:EE_
X-MS-Office365-Filtering-Correlation-Id: ab4e4f47-6fd7-4aab-f75d-08df561c6167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|7416014|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261009223327099003|261009221227099003|261009221727099003|261009220027099003|11063799006|5023799004|261009223027099003;
X-Microsoft-Antispam-Message-Info: xD04yPdeFrMFzAuA14O6RxJxo4+yt1rBEcpi3gdoy3Qv3G++m5K+XNb5m7qT8y3+0HaoNZD8qU8PAC9N1Ca9AaXNBXKSV/1ETEla8RQpNfiHShRfcILcfpPIq6mmTIViaIs3mWOle7kos99bt0tEtw8VW5pyp+BB6Ttsq7UIQh1akLrPE8ElZlriKFGq7JNbkVY2FmhADgZgFCD86P7Hl98mZ4f2nKYrnZJTZlAEFNuEu6LLaAwZAS8hODVvPuJPiw+BEi4vWPCot2bt6SFBuD/31ypGN56KdMWa1H4SOxn/8bO5IxPsu2TeR9iL3DsuDpeV3WrHdhlVdejO2gqdYwo6Bx97rtGZ9TJkD5GX/Zr03OQD26Dm61Z0SR6maywoGC7lO+DhR0K64HY4MUUZeSW9TVXHj915kf/t5D64wGCEIjvwg3VFbfewJ3cyEpvPh9Tg185m6jtznyz2XwnQ1nEITHmeLOYzMXB5n5XtzXLD4w6gcfhAXktnDyYvBSK9sF7Ub3GPE423Z8N8hltS+KezYzcca3w9Hwlqpt3bMLSY4nW7OtcaAqlSml2uL6MygebDiwyRtuZ9t0IzcSA0RKCAyYBuU4nVRG0SunmA2HG49Ow3b2iHI7isFy9FaGYhcbvXkRYo0trT76964wKJa1V1pJFiIdcsl2tpYIPEPh3LbmLs/oDLdZWr7KmjrvHKOO+fgjvPJOFH9Rc3GyNrIA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(11063799006)(5023799004)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RW2gdr6BOqGnDe2HxgJcDXk7C/UnD2TdkmZQ6e1Rrm9y8kC3IgXED9DXR23CgOKv/sCHJi4Tf0Q4JEmDd6OPNmvceSp+jHNRMhdCWUxNq45QpkVDhvRG1uNLyapOQ4nqFQ5qlTCRUzgNtDIt6L5ZYrGjGE6tvgJt0aP113MiKQkKbt/5MZY2cgqmNn0XtvPGF6/C4UXCfZJZV0cl+lveEqLymvaaBHcxt8Iy48GrSelluCw6udRxcU1+JQiE0yEURz+bgJmDfH8HNrfh//EvWdnLXg5st8Wq0dzd6QEwsXuEhHZueZE7SXD0mv+3FkclU2t8PLKRUVPIT8IwLDcJb20ybdMLVm0qAIcKQPvD/qkvcA++d6n7LL6+Xvu8yfKM7KPyHdnQulkec/VYMvm2SxAG1Gt3dxF2SwIZmhyCca5zFIwl8l9P68u02dY8WnxR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:46:40.2207
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab4e4f47-6fd7-4aab-f75d-08df561c6167
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7508
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094652_616908_7E955F46 
X-CRM114-Status: GOOD (  14.36  )
X-Spam-Score: -2.9 (--)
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

Add an error label that undoes axienet_device_reset() the way
axienet_stop() does: disable the MAC transmitter, receiver and
interrupts, and on the non-dmaengine path stop the DMA and release the
rings.

Fixes: 8a3b7a252dca ("drivers/net/ethernet/xilinx: added Xilinx AXI Ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index e43bbfd2b0fb..d3924ff22707 100644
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
@@ -1784,6 +1784,14 @@ static int axienet_open(struct net_device *ndev)
 	cancel_delayed_work_sync(&lp->stats_work);
 	phylink_stop(lp->phylink);
 	phylink_disconnect_phy(lp->phylink);
+err_reset:
+	axienet_setoptions(ndev, lp->options &
+			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
+	axienet_iow(lp, XAE_IE_OFFSET, 0);
+	if (!lp->use_dmaengine) {
+		axienet_dma_stop(lp);
+		axienet_dma_bd_release(ndev);
+	}
 	return ret;
 }
 
-- 
2.25.1


