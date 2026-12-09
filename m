Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A00606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fyzBijE8;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DecRQMdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y6nwZAp+/WY/YBBSVpO2pEsFPcrt1/4MRtVvC6bPtWY=; b=fyzBijE8VYTfYxUc5D72CKtCVr
	avAaLJ1C4WpQVQWCtl0MkntAH7E3j95egBiGX5wlapJOpEfEIFYJ29HkrQ9VdjhR5XuMuWlu2cYDB
	HzGBW/0y37CQJKxlEsjTRgRYbu97Hr3u9e7amMiJ9b3RldkliX9YX4WGFTxBxrpgeVkGuLIjZBsOv
	dSVIyo5lf+QsHG9eumlV1o8eYg9mpyHHgGFZelPdZaMyURVR0U4IimNnSUz43ooyDlAAbvmjyT2Pt
	4+GZzugFPk7mWsJr+lHVdQLcvN6h24dsRe9yu9kq8/LwkMhGQMmgREh4hZRoYA2pqTGaiWJBAEuJk
	iY4Ho3mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLkq-0000000CtcI-18By;
	Wed, 09 Dec 2026 17:47:00 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLkk-0000000CtYP-0hzn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:46:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RkMb74ZSfvltHsqbc4AJwn736bSggz7cEFAR6qz9u4rf55DgOkJOtDqrAoxRoH+s+wGsX4W2bOy7Q3hSt7y+76djZY0oJ1nMxlR45SmhpzmO0vltvUo7rSrDsHD4QHx1Mxhu/PRwEFY8FRSCC3iiS+5D+kz+rxudmtMwEob8/db+bqrzP7F3Wk5WqMFvkufJD+SoI1M0bXyeQL+eWrPetPoWQTliDqa6urzEwQBnc94RcF1F0eHAFQ+1cK88Mp36frX5vT8yT0TuBnaINV5aNxff+ltRla7eQ1a+KMW11/1ZBbjHANrwFBuoHlmtvN9PPoCV80Mexiaj+rmOfAhkVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y6nwZAp+/WY/YBBSVpO2pEsFPcrt1/4MRtVvC6bPtWY=;
 b=u/ZCLVGlSULG/mJPCXgAwKeMhgXZ/MCGxIkVzHXV30BsJFF0mzlHYojksc1iiChJ78qA7hDF53oWZfZQUOycgatubPTJ5QFUHKTXeKk4U7l2VNpxiVAVNGErWCAbWEHtZxOjoHV5uwbmJ/BBk1FxhJu3mh4//+Vlwqp1N9auUmZU6WpsS0g2JHOvJXlqWhtx31OPXbnxZXGeG3EbIzNbhQVLXHushr5O5pw7HaCBDy/QnXYwkacnFzM20CKig3N8+Q50W/6HtQBtHhcj8/uyJBFSpXqoW4Sgb69YrofpBX/UV3smtd2sOhxMjYlEWdnEpu/xJz2K5Uhy8KvHSory1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y6nwZAp+/WY/YBBSVpO2pEsFPcrt1/4MRtVvC6bPtWY=;
 b=DecRQMdm3eRqPLa//reAzh8IkyqcJ9rlePaLAd4wL5HsfBjWRnw1P3Be5cG/5ZtFlNtr1eD9/Y2gXY/aI7TklXJFvPa2Ox2o0uoSW7vF6VB3XcfOQRmqZkV4Dv+QiwxkYKcbZ0x630EPWt/svaqEjPzOKzaZEcw9hc61EPiIHXk=
Received: from CH2PR08CA0019.namprd08.prod.outlook.com (2603:10b6:610:5a::29)
 by BL3PR12MB6641.namprd12.prod.outlook.com (2603:10b6:208:38d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 17:46:44 +0000
Received: from BN3PEPF00022BC8.namprd05.prod.outlook.com
 (2603:10b6:610:5a:cafe::14) by CH2PR08CA0019.outlook.office365.com
 (2603:10b6:610:5a::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 17:46:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BC8.mail.protection.outlook.com (10.167.248.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:46:41 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:16 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:15 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:46:11 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: <netdev@vger.kernel.org>, <kuba@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
	<radhey.shyam.pandey@amd.com>
CC: <michal.simek@amd.com>, <linux@armlinux.org.uk>,
	<linux-arm-kernel@lists.infradead.org>, <shubhrajyoti.datta@amd.com>,
	<daniel@iogearbox.net>, <andybnac@gmail.com>, <git@amd.com>
Subject: [PATCH net 4/4] net: xilinx: axienet: Fix teardown after a failed resume
Date: Wed, 9 Dec 2026 23:15:54 +0530
Message-ID: <20261209174554.547951-5-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC8:EE_|BL3PR12MB6641:EE_
X-MS-Office365-Filtering-Correlation-Id: 0863b1ee-419d-4819-9a04-08df561c6201
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|7416014|82310400026|18002099003|22082099003|261026140227099003|261022105027099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003|261028144727099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 7k5Or3VBekuV22RuqafTulvZecphQvPdZs6SdBVLxCT0XncPh4Q5X2HKB4iYuv62sTtuRLDPZDlVyJcicrrGyG7f3ho2hY+373VHMbA9/ZeD7BHgvUAaBo+jrWNx9/Wy5JQwhCqYskDn6EFYhRSk0sOW1m7vBlhpX5U5CQoozohtt2IQZiJpXg+pkPzo7xtUrIUitDflPHHVa8XqCGzTUZZ9nImVf1yHKWI6QYKdx1FC3ML/iI6tgxxEBQ4LWZYwEpPacW4hhpPzTTUrjjzv/hJpcDv5KwY6TsiKYnfOgi4iFVaK4WFreNasLi0t0L4MRXUnRfiUOGbgz/BrZiQn2Z9SM4evHB+AAzVYFNLTtsuAvs8WK7YqM0JZ5HZtAjJJPjgjcTqlMTTPROq/13bORrXsL6ZEYCKTh+sAp0y/DwM5X30UnG9jf2CdHyThetmkLUQr8G3JauswhusLw0/Qk5V3YOBBVjv0U9or8AvmnfvF11irDoeyqJBfrpmq/lFj8jCgTleEEIfkPyNU3yAvzUVBhTPaB80iMvKQG5bT8Glxcb3pKM3A9jgl3gDIBTB4EPWdaOQj6SA96SNKfYcVdZwP1ZwW+tRvkIKr4E/RDo9B31HMKoI6aHqfyoVJfQ2prQ4ipvnLwSN3l44FkGR0gCRZuRmF68sSgBV0Kb8X6VXrHYJpcQAejOC9qSkTNk1FevFewH1rynfkN/I4DL6fKg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(7416014)(82310400026)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8ZF3vSLnpqX6fXmmBUdH2PSmokK4uFi3WWx+4AOO4QociqilXUEUa3dg2P4xFEYnsGfrgfJY2kqo9d9EEjzsbAvqe4zvgGqAoYfRZlOuwNUIxv2yPQN9wv0RWD1syL941snL5ZmKd1XNiQYcoWIc8WZKs8FABGXsD245IvBayi4YUY8O47Ty6bZwkKzpMWgJdaE+Sm0eUJye2cZ1RNZUkOtJY56uTis1VaJae+FIqhz0vtqE2qeiO3ypQWul1JAKRsYChVTUJzVrhwJWSeGYg4g2Uirw759+k8ZgEgM7JAcg9YyfO6QTxzuhYjJPq5yhXnJ13sun3uC/viOhAVyMOnYvrXzxMmWPjCLhHeKNK/lPdNtaQzBEQtstk2b4JpC4W+N4jIkGHzWl/gyB7dmPHnKwrPzYAq9wBLBaryiV8FBvPdbC74BOveQz6g5xT4qw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:46:41.2823
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0863b1ee-419d-4819-9a04-08df561c6201
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6641
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094654_214005_59D44028 
X-CRM114-Status: GOOD (  20.27  )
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

axienet_resume() calls axienet_open() directly, ignores its return value
and reattaches the device, which stays IFF_UP after a failed open. A
later ndo_stop then tears down resources that open never set up or has
already unwound. On the dmaengine path it releases the DMA channels a
second time and frees the skb rings twice. On the non-dmaengine path it
calls napi_disable() on a NAPI instance that is already disabled, which
never returns, and free_irq() on interrupts that were never requested.

Propagate the error, and drop IFF_UP with dev_close() before reattaching
the device, so that the stack does not transmit on a datapath that is
gone and the interface can be brought up again later. dev_close() calls
ndo_stop, so track whether open completed and make axienet_stop() a
no-op otherwise.

Fixes: a3de357b087e ("net: axiemac: add PM callbacks to support suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet.h  |  2 ++
 .../net/ethernet/xilinx/xilinx_axienet_main.c | 30 ++++++++++++++++---
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet.h b/drivers/net/ethernet/xilinx/xilinx_axienet.h
index c63d99686d0b..0bb77072f384 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet.h
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet.h
@@ -526,6 +526,7 @@ struct skbuf_dma_descriptor {
  * @stopping:   Set when we are about to stop the device: makes @dma_err_task
  *              a no-op (legacy DMA path) and fences RX descriptor
  *              resubmission in axienet_dma_rx_cb() (dmaengine path).
+ * @datapath_up: Set while the resources allocated by ndo_open are live.
  * @tx_irq:	Axidma TX IRQ number
  * @rx_irq:	Axidma RX IRQ number
  * @eth_irq:	Ethernet core IRQ number
@@ -607,6 +608,7 @@ struct axienet_local {
 
 	struct work_struct dma_err_task;
 	bool stopping;
+	bool datapath_up;
 
 	int tx_irq;
 	int rx_irq;
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index d3924ff22707..63bcbbfdec92 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -1774,6 +1774,8 @@ static int axienet_open(struct net_device *ndev)
 			goto err_phy;
 	}
 
+	lp->datapath_up = true;
+
 	return 0;
 
 err_free_eth_irq:
@@ -1810,6 +1812,17 @@ static int axienet_stop(struct net_device *ndev)
 	struct axienet_local *lp = netdev_priv(ndev);
 	int i;
 
+	/* When axienet_open() fails on resume, the device is still IFF_UP and
+	 * axienet_resume() closes it through dev_close(), which lands here.
+	 * Open has already unwound everything, so there is nothing to tear
+	 * down: doing it again would stop a phylink that is not connected and
+	 * free interrupts and DMA resources that no longer exist.
+	 */
+	if (!lp->datapath_up)
+		return 0;
+
+	lp->datapath_up = false;
+
 	if (!lp->use_dmaengine) {
 		WRITE_ONCE(lp->stopping, true);
 		flush_work(&lp->dma_err_task);
@@ -3285,17 +3298,26 @@ static int axienet_suspend(struct device *dev)
 static int axienet_resume(struct device *dev)
 {
 	struct net_device *ndev = dev_get_drvdata(dev);
+	int ret;
 
 	if (!netif_running(ndev))
 		return 0;
 
 	rtnl_lock();
-	axienet_open(ndev);
-	rtnl_unlock();
-
+	ret = axienet_open(ndev);
+	if (ret) {
+		netdev_err(ndev, "failed to reopen device on resume: %d\n", ret);
+		/* Drop IFF_UP before reattaching, so that the interface can be
+		 * brought up again once whatever made open fail is resolved.
+		 * Reattaching while still up would also let the stack transmit
+		 * on the datapath open has already torn down.
+		 */
+		dev_close(ndev);
+	}
 	netif_device_attach(ndev);
+	rtnl_unlock();
 
-	return 0;
+	return ret;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(axienet_pm_ops,
-- 
2.25.1


