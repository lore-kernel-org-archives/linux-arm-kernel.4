Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B28606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=onx97HC5;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K3mMtmft
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LJsB5AomkVKjJs2qrckhniB2KQLUVPN5p6Z+1RluDqk=; b=onx97HC5z3600IhIRRCH4bttvu
	ytmDLbtCQSkM0jTsxVycP1uYM+GTsoQIL5po5pohiuvWh4sMarvq0KOEGYv9zJCfFFdW7+YQGqdiy
	uDBNCcr5rJrWT/71MVurEO6io0UaFHcCrBq2AtV+fHnI3Y8smNKWOtHO7tK+stWpXAJtVm9HXxVBJ
	oMYs+SaCpEq9bRufMBLnUa7qSI0FWxEFAwFadjMqjp+DLR97eAd3hyoBtbJZE7BrkJK7AvDAiDS9D
	RWwElDxyoUrCG8uFwYHwczcftRfi2ZhdG7kmHNw2kq3nL8KtHKbuPTz2FWpS/DtmWOlOmwixHWfZg
	/6LOAe1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5oa-0000000FwTI-2epG;
	Thu, 17 Dec 2026 07:22:12 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5oK-0000000FwJQ-30ah
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:21:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D+ltYrn1AcWWUnDre7rXTF5IS17dhQ0Ny1I6mwatFkl5iP1rATaRBjhW1drgz4R6zzXgniz3orF42ITbb24nuoYeUjxX41ASYETAlcOjCDhxqvnmgrFMULxa2EDemMKqhDA7qVI9660BJJ/PrdxeQptoNBK4fGcyctkVMaoONvDdR3XfxMZkBueCXz9Ezsvvlh0HujHTz/p991iJ/HX7cSLuT/Lk9kUcmhUYjxUhI+kkpr0lRqIH0C/MAfh6tSnZy9wZyfpkys4rHPSuKivvHACo++cdl7yXrZjdcueIF+tQS7XoUL09N+1vilsAKlG7UT4EVDg5qfF/a/9vn5QPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LJsB5AomkVKjJs2qrckhniB2KQLUVPN5p6Z+1RluDqk=;
 b=HUdpypFm2/Kujt3XjfN5ckINh2ZYrCgzZqxAN3+8UmJIwk58o4K+H1Kaa5de7eL4arbrp13rRmcgw7h9YZ7KKVGz8x3nw9Fy4XBwmPHGH1TA8A204jgHfk99x7ad6NAwbcHr9pQRyq574ivRtnDNahBmk6VkdBivvcUwMn9ubSQzyqO0RhcuD8iEHru480bOHGnsrvAp9XE4QS7UlsTWp5QSzE9BmffwjYPxAirPBsY/66CAtmFIYPm9pPMR6lS9QzsInXf1VL5HBDypYkiLoaWs0K0tE2LpayEmpIV15J4+CJu4YTjc2FxqApeMCdzhlbjCrN+sx2mgwE9h5E8Phw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LJsB5AomkVKjJs2qrckhniB2KQLUVPN5p6Z+1RluDqk=;
 b=K3mMtmftV9z4OwLqF1ywISKyGKfvgbK+tdCOfvXXDEazr1Ov6zQxCdByKc65OvQ2xBrW6GbQyHbyBPOyRJz738s7KPFvKcpBrjVRFNs3ftwIXqcJYMucnwuQaGlhDlesFXa5ZnEU8MqIcOIc1o694GarJetn6jfASd2ys3/lTwY=
Received: from CYZPR10CA0010.namprd10.prod.outlook.com (2603:10b6:930:8a::23)
 by PH0PR12MB5630.namprd12.prod.outlook.com (2603:10b6:510:146::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 07:21:44 +0000
Received: from MWH0EPF000D894D.namprd05.prod.outlook.com
 (2603:10b6:930:8a:cafe::9e) by CYZPR10CA0010.outlook.office365.com
 (2603:10b6:930:8a::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 07:21:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000D894D.mail.protection.outlook.com (10.167.249.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 07:21:43 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 01:21:41 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 01:21:37 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>
Subject: [PATCH net-next v6 5/5] net: xilinx: axienet: Add statistics support for XXV ethernet
Date: Thu, 17 Dec 2026 12:51:14 +0530
Message-ID: <20261217072114.3620317-6-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217072114.3620317-1-suraj.gupta2@amd.com>
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894D:EE_|PH0PR12MB5630:EE_
X-MS-Office365-Filtering-Correlation-Id: fa4a8fa8-906f-4ad0-4c12-08df5c0e6723
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|22082099003|18002099003|10067099003|261021133027099003|261009223027099003|261102123227099003|261021123027099003|261026140227099003|261021135927099003|261022115727099003|261021130227099003|261022075727099003|261028144727099003|261022113327099003|261022105027099003|261026135527099003|261021121427099003|261026121527099003|261026130827099003|10063799003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: qucwmpXZsJmrBIJiL41/lJthNlwQ4aqqqw9VDPFCH4oskuEpl5EtcLEqUO8vetsUbLGgz4VVE+64NFr6FMpfH2TBPnW07dPtq0EG8Kj6fbunDHniSkFBlLpOkb8sAPR2D9EQONl+OaVId3uU5tIqbZFMpKakTBSXbVs/EptCYM5JF+aRFpor1DDT+tE0IuhQHVnSfa3Xz+gUMfg6Y5M7QdsnGslpt+EqyjYKp6PRodMrk+iwgKKK/RMQ7G8RwVCuHdmDU5cs3vfgWsJpERuEwQbED8Zo2UMf80pKXfDO/eeFXi1xPuTLD4tve38Cy99PZKj/aMXyJcYjxBQUdM3RSpFCPhAcnfeSDe2fXNn+9L48w6yBrsupbUKVPHBnqnchog8iZEKWoIedXe2zJTN6Mioat4p0mS2hUWSMJoJgbCWvLLknqgwixZbK4HOzlAtlO6wwUnDI/70wqHQKVT3tKYFMHD63ZCgug7EuoqMiMgQyBn6Cl9gmTj7MxVvRU7jwardc5VX8PFQlzN9KZ6IrCDCp+A51m0Xa2NPqC/OvaDlP+RBZmTDqLjCTPEPO1/uvetWtTxQ5nx5Gw8CELSwn613boZa6fZsHxLfUhtGgpxB/ccuFkfG8eII2JiZCUdCfjmRXHK2FB6l3AiOPVh4y4d9wnDp7YU6H1YyQHuAwAS9+3KBtVZXa4BJGN5w/Hwka+9RcOuUuw1RpreU7SgJ49Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(261021133027099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021135927099003)(261022115727099003)(261021130227099003)(261022075727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026135527099003)(261021121427099003)(261026121527099003)(261026130827099003)(10063799003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nrMsG3Zl5c6K/erRUR1zRE6XtgCEUesQo1MhSnzYUVfNT9/Mc+EXK6kY00PAh89R7G2wOWXNQtZeubO2WKYTlPsO9mexw1novu+XDi9epOS5IZ9cmdq278wr5JgTUalufXEFDySsSl+AzqWLqQImfW044iVDvoMtwmKxdlp08n5ubImcl72D/sz7qcI96pXA5J5Q1u4APZ0zWsU4x2HmIPPRyjofxkJ7YL7z1RsqKc8BC2dvrv85m+KcdmbHP7QXEGBlRDkLB098mWLsN3RCLmmbkKRZI4FPfumpte16sa6mP7LIeNnHD4m+w7OYtBfUCzZm5Dw6gyfgsidCtgRPdCUaSPDix2DC+cNxdPoVvYBLjzdGvOaMrAvJhcaMAJ0/HqEHZVm0EZJlobYUI2b0iiy/9F7jYHTdeVwyQ6PN9u1Tv+0vs4dhQUOZe9mzslhI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:21:43.8727
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa4a8fa8-906f-4ad0-4c12-08df5c0e6723
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D894D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5630
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_232156_935389_18CD60E8 
X-CRM114-Status: GOOD (  25.64  )
X-Spam-Score: -3.4 (---)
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

The XXV statistics counters are clear-on-tick (PG210): writing TICK_REG
latches the accumulators into the readable registers and clears them.
The driver adds each latched interval to a software total, so no delta
against the last reading is needed. The registers hold unknown data
until the first tick, so mac_init() drains them before RX/TX are enabled.

Feed ndo_get_stats64() and ethtool -S, pause, MAC and RMON statistics
from that total through the axienet_config ops. The hardware has no MAC
control counters, and the per-size counters are not wired up yet.

The counters are an optional build option, and no register reports
whether they are present, so XAE_FEATURE_STATS is set from
"xlnx,has-statistics-counters". The drain and the periodic stats work
are gated on that flag, and the work is not started on a MAC without
counters.

ndo_get_stats64() may run in atomic context, so it only copies the
total. The periodic work and axienet_stop() latch the counters. The
ethtool callbacks latch them while the interface is up. The 48-bit
counters saturate, so they cannot wrap. The work interval becomes a
per-MAC field: 1G keeps 13 s for its 32-bit byte counter, and XXV uses
1 s so stats64 lags by about a second.

Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet.h  |  17 +-
 .../net/ethernet/xilinx/xilinx_axienet_main.c |  42 ++-
 .../net/ethernet/xilinx/xilinx_axienet_xxv.c  | 314 ++++++++++++++++++
 .../net/ethernet/xilinx/xilinx_axienet_xxv.h  |  58 ++++
 4 files changed, 421 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet.h b/drivers/net/ethernet/xilinx/xilinx_axienet.h
index cac31dca3975..a69ae3014de1 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet.h
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet.h
@@ -520,10 +520,11 @@ struct skbuf_dma_descriptor {
  * @reset_in_progress: Set while we are performing a reset and statistics
  *                     counters may be invalid
  * @hw_stats_seqcount: Sequence counter for @hw_stat_base, @hw_last_counter,
- *                     and @reset_in_progress.
+ *                     @reset_in_progress and, on XXV, @xxv_stat_base.
  * @stats_lock: Lock for @hw_stats_seqcount
  * @stats_work: Work for reading the hardware statistics counters often enough
- *              to catch overflows.
+ *              to catch overflows. On XXV it also latches the clear-on-tick
+ *              counters for ndo_get_stats64(), which cannot latch them itself.
  * @dma_err_task: Work structure to process Axi DMA errors
  * @stopping:   Set when we are about to stop the device: makes @dma_err_task
  *              a no-op (legacy DMA path) and fences RX descriptor
@@ -550,6 +551,9 @@ struct skbuf_dma_descriptor {
  * @rx_ring_tail: RX skb ring buffer tail index.
  * @rx_submit_lock: Protects RX ring resubmission vs teardown in dmaengine path.
  * @xxv_ip_version: XXV IP version.
+ * @xxv_stat_base: Software accumulators for the XXV clear-on-tick counters.
+ *                 Serialized by @stats_lock and published under
+ *                 @hw_stats_seqcount.
  * @axienet_config: MAC-type specific configuration and operations.
  */
 struct axienet_local {
@@ -604,6 +608,7 @@ struct axienet_local {
 
 	u64 hw_stat_base[STAT_COUNT];
 	u32 hw_last_counter[STAT_COUNT];
+	u64 xxv_stat_base[XXV_STAT_COUNT];
 	seqcount_mutex_t hw_stats_seqcount;
 	struct mutex stats_lock;
 	struct delayed_work stats_work;
@@ -662,8 +667,11 @@ struct axienet_local {
  * @phylink_set_caps: Callback to set phylink MAC capabilities
  * @pcs_ops: phylink PCS operations for this MAC; required when @internal_pcs
  *	     is set, as the PCS is registered without a further NULL check
- * @stats_update: Callback to latch/accumulate the periodic MAC counters, or
- *		  NULL if the MAC has no periodic statistics counters
+ * @stats_update: Callback to latch/accumulate the periodic MAC counters.
+ *		  Only called when XAE_FEATURE_STATS is set, as the counters are
+ *		  an optional part of both MACs
+ * @stats_period: Interval of the periodic statistics work, in jiffies. It
+ *		  must be short enough that no counter wraps between updates
  * @get_stats64: Callback to read MAC counters into rtnl_link_stats64
  * @get_ethtool_stats: Callback to read MAC counters for ethtool -S
  * @get_strings: Callback to fill the ethtool -S statistic name strings
@@ -698,6 +706,7 @@ struct axienet_config {
 				 struct phylink_config *config);
 	const struct phylink_pcs_ops *pcs_ops;
 	void (*stats_update)(struct axienet_local *lp);
+	unsigned long stats_period;
 	void (*get_stats64)(struct axienet_local *lp,
 			    struct rtnl_link_stats64 *stats);
 	void (*get_ethtool_stats)(struct axienet_local *lp, u64 *data);
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 7d6f875d410e..3a6e5ef0f107 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -637,14 +637,17 @@ static void axienet_refresh_stats(struct work_struct *work)
 	struct axienet_local *lp = container_of(work, struct axienet_local,
 						stats_work.work);
 
-	if (lp->axienet_config->stats_update) {
+	/* Gate on XAE_FEATURE_STATS as axienet_stop() does: a config installs
+	 * the hook unconditionally, but the counters themselves are optional,
+	 * and on XXV the registers are absent when they were not built in.
+	 */
+	if (lp->features & XAE_FEATURE_STATS && lp->axienet_config->stats_update) {
 		mutex_lock(&lp->stats_lock);
 		lp->axienet_config->stats_update(lp);
 		mutex_unlock(&lp->stats_lock);
 	}
 
-	/* Just less than 2^32 bytes at 2.5 GBit/s */
-	schedule_delayed_work(&lp->stats_work, 13 * HZ);
+	schedule_delayed_work(&lp->stats_work, lp->axienet_config->stats_period);
 }
 
 static int __axienet_device_reset(struct axienet_local *lp)
@@ -652,7 +655,16 @@ static int __axienet_device_reset(struct axienet_local *lp)
 	u32 value;
 	int ret;
 
-	/* Save statistics counters in case they will be reset */
+	/* Save statistics counters in case they will be reset.
+	 *
+	 * The XAE_FEATURE_STATS blocks in this function read the TEMAC
+	 * statistics registers at XAE_STATS_OFFSET, i.e. they assume the 1G
+	 * counter layout. This is safe because __axienet_device_reset() is
+	 * only reached on the non-dmaengine path, which the
+	 * non_dmaengine capability restricts to the 1G MAC. MACs that use their
+	 * own statistics mechanism (e.g. XXV, which is dmaengine-only) never
+	 * execute this path.
+	 */
 	mutex_lock(&lp->stats_lock);
 	if (lp->features & XAE_FEATURE_STATS)
 		axienet_stats_update(lp, true);
@@ -1791,8 +1803,11 @@ static int axienet_open(struct net_device *ndev)
 
 	phylink_start(lp->phylink);
 
-	/* Start the statistics refresh work */
-	schedule_delayed_work(&lp->stats_work, 0);
+	/* Start the statistics refresh work, unless the optional counters
+	 * were not built in and there is nothing to refresh.
+	 */
+	if (lp->features & XAE_FEATURE_STATS)
+		schedule_delayed_work(&lp->stats_work, 0);
 
 	if (lp->use_dmaengine) {
 		/* Enable interrupts for Axi Ethernet core (if defined) */
@@ -1867,6 +1882,19 @@ static int axienet_stop(struct net_device *ndev)
 	axienet_setoptions(ndev, lp->options &
 			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
 
+	/* Final snapshot after RX/TX is disabled. A frame still in flight when
+	 * the enables drop can be counted after this tick, and is then dropped
+	 * by the drain in the next mac_init().
+	 * Gate on XAE_FEATURE_STATS rather than the stats_update hook: a config
+	 * always installs the hook, but the counters are optional in both MACs,
+	 * so only probe_init() knows whether they are there.
+	 */
+	if (lp->features & XAE_FEATURE_STATS && lp->axienet_config->stats_update) {
+		mutex_lock(&lp->stats_lock);
+		lp->axienet_config->stats_update(lp);
+		mutex_unlock(&lp->stats_lock);
+	}
+
 	if (!lp->use_dmaengine) {
 		axienet_dma_stop(lp);
 		cancel_work_sync(&lp->dma_err_task);
@@ -3064,6 +3092,8 @@ static const struct axienet_config axienet_1g_config = {
 	.phylink_set_caps = axienet_1g_phylink_set_caps,
 	.pcs_ops = &axienet_pcs_ops,
 	.stats_update = axienet_1g_stats_update,
+	/* Just less than 2^32 bytes at 2.5 Gbit/s */
+	.stats_period = 13 * HZ,
 	.get_stats64 = axienet_1g_get_stats64,
 	.get_ethtool_stats = axienet_1g_get_ethtool_stats,
 	.get_strings = axienet_1g_get_strings,
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
index 7ee6bccfb4bb..8a0f96410843 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
@@ -8,9 +8,12 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
+#include <linux/ethtool.h>
 #include <linux/iopoll.h>
 #include <linux/netdevice.h>
 #include <linux/phylink.h>
+#include <linux/property.h>
+#include <linux/string.h>
 
 #include "xilinx_axienet.h"
 #include "xilinx_axienet_xxv.h"
@@ -68,6 +71,66 @@ static const struct axienet_option xxvenet_options[] = {
 	{}
 };
 
+/* PG210 statistics-block offsets indexed by enum xxv_stat. Each entry is
+ * the 32-bit LSB register address; the corresponding MSB is at +4.
+ */
+static const u32 axienet_xxv_stat_offsets[XXV_STAT_COUNT] = {
+	[XXV_STAT_RX_TOTAL_PACKETS]	 = XXV_STAT_RX_TOTAL_PACKETS_OFFSET,
+	[XXV_STAT_RX_TOTAL_GOOD_PACKETS] = XXV_STAT_RX_TOTAL_GOOD_PACKETS_OFFSET,
+	[XXV_STAT_RX_TOTAL_BYTES]	 = XXV_STAT_RX_TOTAL_BYTES_OFFSET,
+	[XXV_STAT_RX_TOTAL_GOOD_BYTES]	 = XXV_STAT_RX_TOTAL_GOOD_BYTES_OFFSET,
+	[XXV_STAT_RX_PACKET_BAD_FCS]	 = XXV_STAT_RX_PACKET_BAD_FCS_OFFSET,
+	[XXV_STAT_RX_INRANGEERR]	 = XXV_STAT_RX_INRANGEERR_OFFSET,
+	[XXV_STAT_RX_MULTICAST]		 = XXV_STAT_RX_MULTICAST_OFFSET,
+	[XXV_STAT_RX_BROADCAST]		 = XXV_STAT_RX_BROADCAST_OFFSET,
+	[XXV_STAT_RX_UNDERSIZE]		 = XXV_STAT_RX_UNDERSIZE_OFFSET,
+	[XXV_STAT_RX_FRAGMENT]		 = XXV_STAT_RX_FRAGMENT_OFFSET,
+	[XXV_STAT_RX_JABBER]		 = XXV_STAT_RX_JABBER_OFFSET,
+	[XXV_STAT_RX_OVERSIZE]		 = XXV_STAT_RX_OVERSIZE_OFFSET,
+	[XXV_STAT_RX_PAUSE]		 = XXV_STAT_RX_PAUSE_OFFSET,
+	[XXV_STAT_TX_TOTAL_PACKETS]	 = XXV_STAT_TX_TOTAL_PACKETS_OFFSET,
+	[XXV_STAT_TX_TOTAL_GOOD_PACKETS] = XXV_STAT_TX_TOTAL_GOOD_PACKETS_OFFSET,
+	[XXV_STAT_TX_TOTAL_BYTES]	 = XXV_STAT_TX_TOTAL_BYTES_OFFSET,
+	[XXV_STAT_TX_TOTAL_GOOD_BYTES]	 = XXV_STAT_TX_TOTAL_GOOD_BYTES_OFFSET,
+	[XXV_STAT_TX_BAD_FCS]		 = XXV_STAT_TX_BAD_FCS_OFFSET,
+	[XXV_STAT_TX_FRAME_ERROR]	 = XXV_STAT_TX_FRAME_ERROR_OFFSET,
+	[XXV_STAT_TX_MULTICAST]		 = XXV_STAT_TX_MULTICAST_OFFSET,
+	[XXV_STAT_TX_BROADCAST]		 = XXV_STAT_TX_BROADCAST_OFFSET,
+	[XXV_STAT_TX_PAUSE]		 = XXV_STAT_TX_PAUSE_OFFSET,
+};
+
+/* XXV (PG210) counters exposed via ethtool -S. Only counters that have no
+ * standard uAPI are listed here; the totals include errored frames, so they
+ * are distinct from the good-frame counts in rtnl_link_stats64 and the
+ * IEEE MAC statistics. Every other XXV counter is reported through the
+ * dedicated stats64, pause, MAC and RMON callbacks instead.
+ */
+static const enum xxv_stat axienet_xxv_priv_stats[] = {
+	XXV_STAT_RX_TOTAL_PACKETS,
+	XXV_STAT_RX_TOTAL_BYTES,
+	XXV_STAT_TX_TOTAL_PACKETS,
+	XXV_STAT_TX_TOTAL_BYTES,
+};
+
+static const char axienet_xxv_ethtool_stats_strings[][ETH_GSTRING_LEN] = {
+	"RX Total Packets",
+	"RX Total Bytes",
+	"TX Total Packets",
+	"TX Total Bytes",
+};
+
+static u64 axienet_xxv_read_counter(struct axienet_local *lp, enum xxv_stat stat)
+{
+	u32 off = axienet_xxv_stat_offsets[stat];
+	u32 lsb, msb;
+
+	lsb = axienet_ior(lp, off);
+	msb = axienet_ior(lp, off + XXV_STAT_MSB_OFFSET);
+
+	/* MSB[31:16] is not part of the 48-bit counter. */
+	return ((u64)FIELD_GET(XXV_STAT_MSB_MASK, msb) << 32) | lsb;
+}
+
 /* PG210 v3.2 adds the GT status register (STAT_GT_WIZ) and bit 0 of
  * STAT_RX_STATUS. GT_RESET_REG exists on every revision.
  */
@@ -88,6 +151,13 @@ static bool axienet_xxv_ip_is_v3_2(u32 ip_version)
 static void axienet_xxv_probe_init(struct axienet_local *lp)
 {
 	lp->xxv_ip_version = axienet_ior(lp, XXV_CONFIG_REVISION_OFFSET);
+
+	/* The counters are an optional part of the IP (PG210 "Include
+	 * Statistics Counters") and nothing in the register map reports
+	 * whether they were built in, so trust the devicetree.
+	 */
+	if (device_property_read_bool(lp->dev, "xlnx,has-statistics-counters"))
+		lp->features |= XAE_FEATURE_STATS;
 }
 
 /**
@@ -178,6 +248,12 @@ static int axienet_xxv_mac_init(struct net_device *ndev)
 		    FIELD_PREP(XXV_RX_MAX_LEN_MASK, lp->max_frm_size) |
 		    XXV_RX_MIN_LEN_DEFAULT);
 
+	/* Drain pre-open counts now that GT reset-done is complete and RX/TX
+	 * are still disabled, so statistics start from zero.
+	 */
+	if (lp->features & XAE_FEATURE_STATS)
+		axienet_iow(lp, XXV_TICKREG_OFFSET, XXV_TICKREG_STATEN_MASK);
+
 	lp->options |= XAE_OPTION_FCS_STRIP;
 	lp->options |= XAE_OPTION_FCS_INSERT;
 
@@ -331,6 +407,231 @@ static int axienet_10g25g_clk_init(struct axienet_local *lp)
 	return 0;
 }
 
+/**
+ * axienet_xxv_stats_update - Latch and accumulate XXV hardware counters
+ * @lp: Pointer to the axienet_local structure
+ *
+ * The XXV statistics counters are clear-on-tick (PG210): writing TICK_REG
+ * latches the internal accumulators into the readable STAT_*_LSB/MSB registers
+ * and clears the internal accumulators. Each post-TICK read therefore returns
+ * the count for the interval since the previous TICK, so software accumulates
+ * those intervals into lp->xxv_stat_base. A last-counter delta (as used by the
+ * free-running 1G MAC path) is not needed.
+ *
+ * ndo_get_stats64() may run in atomic context, so it cannot take @stats_lock
+ * and only copies @xxv_stat_base. The periodic statistics work, the final
+ * snapshot in axienet_stop() and the ethtool callbacks are the latches.
+ */
+static void axienet_xxv_stats_update(struct axienet_local *lp)
+{
+	u64 counter[XXV_STAT_COUNT];
+	enum xxv_stat stat;
+
+	/* Latch the clear-on-tick snapshot and read the counters outside the
+	 * seqcount write section, so only the accumulator updates run inside it
+	 * and the reader retry window stays short.
+	 */
+	axienet_iow(lp, XXV_TICKREG_OFFSET, XXV_TICKREG_STATEN_MASK);
+	for (stat = 0; stat < XXV_STAT_COUNT; stat++)
+		counter[stat] = axienet_xxv_read_counter(lp, stat);
+
+	write_seqcount_begin(&lp->hw_stats_seqcount);
+	for (stat = 0; stat < XXV_STAT_COUNT; stat++)
+		lp->xxv_stat_base[stat] += counter[stat];
+	write_seqcount_end(&lp->hw_stats_seqcount);
+}
+
+/* The ethtool statistics callbacks run in process context, so latch the
+ * counters before reading them rather than returning the last snapshot taken
+ * by the statistics work. Only do so while the interface is up: before the
+ * first open the readable registers hold unknown data until mac_init()
+ * drains them, and after a stop axienet_stop() has taken the final snapshot.
+ * The callbacks run under RTNL, so the state cannot change underneath.
+ */
+static void axienet_xxv_stats_refresh(struct axienet_local *lp)
+{
+	if (!netif_running(lp->ndev))
+		return;
+
+	mutex_lock(&lp->stats_lock);
+	axienet_xxv_stats_update(lp);
+	mutex_unlock(&lp->stats_lock);
+}
+
+/**
+ * axienet_xxv_get_stats64 - Fill rtnl_link_stats64 from XXV counters
+ * @lp: Pointer to the axienet_local structure
+ * @stats: Output rtnl_link_stats64 structure to populate
+ */
+static void axienet_xxv_get_stats64(struct axienet_local *lp,
+				    struct rtnl_link_stats64 *stats)
+{
+	unsigned int start;
+	u64 tx_hw_errors;
+
+	do {
+		start = read_seqcount_begin(&lp->hw_stats_seqcount);
+		stats->rx_crc_errors =
+			lp->xxv_stat_base[XXV_STAT_RX_PACKET_BAD_FCS];
+		/* Both in-range length errors and frame-too-long (oversize)
+		 * frames are IEEE 802.3 length errors, so fold them together
+		 * into rx_length_errors; rx_over_errors is reserved for receiver
+		 * FIFO/ring overflow, which the XXV MAC does not expose.
+		 */
+		stats->rx_length_errors =
+			lp->xxv_stat_base[XXV_STAT_RX_INRANGEERR] +
+			lp->xxv_stat_base[XXV_STAT_RX_OVERSIZE];
+		stats->rx_errors = lp->xxv_stat_base[XXV_STAT_RX_UNDERSIZE] +
+				   lp->xxv_stat_base[XXV_STAT_RX_FRAGMENT] +
+				   lp->xxv_stat_base[XXV_STAT_RX_JABBER] +
+				   stats->rx_crc_errors +
+				   stats->rx_length_errors;
+		stats->multicast = lp->xxv_stat_base[XXV_STAT_RX_MULTICAST];
+		tx_hw_errors = lp->xxv_stat_base[XXV_STAT_TX_BAD_FCS] +
+			       lp->xxv_stat_base[XXV_STAT_TX_FRAME_ERROR];
+	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
+
+	/* Fold the HW TX error count into the software tx_errors seeded from
+	 * dev->stats by the caller. The XXV xmit path bumps dev->stats.tx_errors
+	 * for frames dropped on pad failure before they reach the MAC, while the
+	 * HW counters only cover frames the MAC actually transmitted; the two are
+	 * disjoint. This runs once, outside the seqcount retry loop, so a racing
+	 * stats update cannot make the accumulation re-add on retry.
+	 */
+	stats->tx_errors += tx_hw_errors;
+}
+
+/**
+ * axienet_xxv_get_ethtool_stats - Copy XXV counters for ethtool -S
+ * @lp: Pointer to the axienet_local structure
+ * @data: Output buffer sized for ARRAY_SIZE(axienet_xxv_priv_stats) u64 values
+ */
+static void axienet_xxv_get_ethtool_stats(struct axienet_local *lp, u64 *data)
+{
+	unsigned int i, start;
+
+	axienet_xxv_stats_refresh(lp);
+
+	do {
+		start = read_seqcount_begin(&lp->hw_stats_seqcount);
+		for (i = 0; i < ARRAY_SIZE(axienet_xxv_priv_stats); i++)
+			data[i] = lp->xxv_stat_base[axienet_xxv_priv_stats[i]];
+	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
+}
+
+/**
+ * axienet_xxv_get_strings - Copy XXV ethtool statistics name strings
+ * @data: Output buffer for the statistics name strings
+ */
+static void axienet_xxv_get_strings(u8 *data)
+{
+	memcpy(data, axienet_xxv_ethtool_stats_strings,
+	       sizeof(axienet_xxv_ethtool_stats_strings));
+}
+
+/**
+ * axienet_xxv_get_sset_count - Number of XXV ethtool statistics
+ *
+ * Return: Count of XXV hardware statistics reported via ethtool -S.
+ */
+static int axienet_xxv_get_sset_count(void)
+{
+	return ARRAY_SIZE(axienet_xxv_ethtool_stats_strings);
+}
+
+/**
+ * axienet_xxv_get_pause_stats - Fill ethtool pause frame statistics
+ * @lp: Pointer to the axienet_local structure
+ * @pause_stats: Output ethtool_pause_stats structure to populate
+ */
+static void axienet_xxv_get_pause_stats(struct axienet_local *lp,
+					struct ethtool_pause_stats *pause_stats)
+{
+	unsigned int start;
+
+	axienet_xxv_stats_refresh(lp);
+
+	do {
+		start = read_seqcount_begin(&lp->hw_stats_seqcount);
+		pause_stats->tx_pause_frames =
+			lp->xxv_stat_base[XXV_STAT_TX_PAUSE];
+		pause_stats->rx_pause_frames =
+			lp->xxv_stat_base[XXV_STAT_RX_PAUSE];
+	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
+}
+
+/**
+ * axienet_xxv_get_eth_mac_stats - Fill IEEE 802.3 MAC statistics
+ * @lp: Pointer to the axienet_local structure
+ * @mac_stats: Output ethtool_eth_mac_stats structure to populate
+ */
+static void axienet_xxv_get_eth_mac_stats(struct axienet_local *lp,
+					  struct ethtool_eth_mac_stats *mac_stats)
+{
+	unsigned int start;
+
+	axienet_xxv_stats_refresh(lp);
+
+	do {
+		start = read_seqcount_begin(&lp->hw_stats_seqcount);
+		mac_stats->FramesTransmittedOK =
+			lp->xxv_stat_base[XXV_STAT_TX_TOTAL_GOOD_PACKETS];
+		mac_stats->FramesReceivedOK =
+			lp->xxv_stat_base[XXV_STAT_RX_TOTAL_GOOD_PACKETS];
+		mac_stats->OctetsTransmittedOK =
+			lp->xxv_stat_base[XXV_STAT_TX_TOTAL_GOOD_BYTES];
+		mac_stats->OctetsReceivedOK =
+			lp->xxv_stat_base[XXV_STAT_RX_TOTAL_GOOD_BYTES];
+		mac_stats->FrameCheckSequenceErrors =
+			lp->xxv_stat_base[XXV_STAT_RX_PACKET_BAD_FCS];
+		mac_stats->MulticastFramesXmittedOK =
+			lp->xxv_stat_base[XXV_STAT_TX_MULTICAST];
+		mac_stats->BroadcastFramesXmittedOK =
+			lp->xxv_stat_base[XXV_STAT_TX_BROADCAST];
+		mac_stats->MulticastFramesReceivedOK =
+			lp->xxv_stat_base[XXV_STAT_RX_MULTICAST];
+		mac_stats->BroadcastFramesReceivedOK =
+			lp->xxv_stat_base[XXV_STAT_RX_BROADCAST];
+		mac_stats->InRangeLengthErrors =
+			lp->xxv_stat_base[XXV_STAT_RX_INRANGEERR];
+		mac_stats->FrameTooLongErrors =
+			lp->xxv_stat_base[XXV_STAT_RX_OVERSIZE];
+	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
+}
+
+/**
+ * axienet_xxv_get_rmon_stats - Fill RMON statistics and histogram ranges
+ * @lp: Pointer to the axienet_local structure
+ * @rmon_stats: Output ethtool_rmon_stats structure to populate
+ * @ranges: Set to NULL; the PG210 per-size packet counters are not wired up
+ *          yet, so no histogram is reported.
+ */
+static void axienet_xxv_get_rmon_stats(struct axienet_local *lp,
+				       struct ethtool_rmon_stats *rmon_stats,
+				       const struct ethtool_rmon_hist_range **ranges)
+{
+	unsigned int start;
+
+	axienet_xxv_stats_refresh(lp);
+
+	do {
+		start = read_seqcount_begin(&lp->hw_stats_seqcount);
+		rmon_stats->undersize_pkts =
+			lp->xxv_stat_base[XXV_STAT_RX_UNDERSIZE];
+		rmon_stats->oversize_pkts =
+			lp->xxv_stat_base[XXV_STAT_RX_OVERSIZE];
+		rmon_stats->fragments =
+			lp->xxv_stat_base[XXV_STAT_RX_FRAGMENT];
+		rmon_stats->jabbers =
+			lp->xxv_stat_base[XXV_STAT_RX_JABBER];
+	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
+
+	/* PG210 has per-size packet counters, but they are not wired up yet,
+	 * so report no histogram.
+	 */
+	*ranges = NULL;
+}
+
 const struct axienet_config axienet_10g25g_config = {
 	.jumbo = true,
 	.sw_padding = true,
@@ -344,4 +645,17 @@ const struct axienet_config axienet_10g25g_config = {
 	.get_regs = axienet_xxv_get_regs,
 	.phylink_set_caps = axienet_xxv_phylink_set_capabilities,
 	.pcs_ops = &axienet_xxv_pcs_ops,
+	.stats_update = axienet_xxv_stats_update,
+	/* The 48-bit counters cannot wrap (PG210), but they clear on tick and
+	 * ndo_get_stats64() only sees what this work has latched, so keep the
+	 * interval short.
+	 */
+	.stats_period = HZ,
+	.get_stats64 = axienet_xxv_get_stats64,
+	.get_ethtool_stats = axienet_xxv_get_ethtool_stats,
+	.get_strings = axienet_xxv_get_strings,
+	.get_sset_count = axienet_xxv_get_sset_count,
+	.get_pause_stats = axienet_xxv_get_pause_stats,
+	.get_eth_mac_stats = axienet_xxv_get_eth_mac_stats,
+	.get_rmon_stats = axienet_xxv_get_rmon_stats,
 };
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h
index 6206f5870e64..258b69a7a30e 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h
@@ -35,6 +35,36 @@ struct axienet_config;
 #define XXV_STAT_RX_VALID_CTRL_CODE_OFFSET	0x00000494
 #define XXV_STAT_GT_OFFSET		0x000004A0
 
+/* XXV statistics counter registers (PG210). Each counter is a pair of 32-bit
+ * registers; the MSB register is XXV_STAT_MSB_OFFSET bytes above the LSB.
+ * MSB[15:0] holds counter bits [47:32]. The upper half is not part of the
+ * counter and must be masked off before the value is accumulated.
+ */
+#define XXV_STAT_MSB_OFFSET			4
+#define XXV_STAT_MSB_MASK			GENMASK(15, 0)
+#define XXV_STAT_TX_FRAME_ERROR_OFFSET		0x000006A0
+#define XXV_STAT_TX_TOTAL_PACKETS_OFFSET	0x00000700
+#define XXV_STAT_TX_TOTAL_GOOD_PACKETS_OFFSET	0x00000708
+#define XXV_STAT_TX_TOTAL_BYTES_OFFSET		0x00000710
+#define XXV_STAT_TX_TOTAL_GOOD_BYTES_OFFSET	0x00000718
+#define XXV_STAT_TX_BAD_FCS_OFFSET		0x000007B8
+#define XXV_STAT_TX_MULTICAST_OFFSET		0x000007D8
+#define XXV_STAT_TX_BROADCAST_OFFSET		0x000007E0
+#define XXV_STAT_TX_PAUSE_OFFSET		0x000007F0
+#define XXV_STAT_RX_TOTAL_PACKETS_OFFSET	0x00000808
+#define XXV_STAT_RX_TOTAL_GOOD_PACKETS_OFFSET	0x00000810
+#define XXV_STAT_RX_TOTAL_BYTES_OFFSET		0x00000818
+#define XXV_STAT_RX_TOTAL_GOOD_BYTES_OFFSET	0x00000820
+#define XXV_STAT_RX_UNDERSIZE_OFFSET		0x00000898
+#define XXV_STAT_RX_FRAGMENT_OFFSET		0x000008A0
+#define XXV_STAT_RX_OVERSIZE_OFFSET		0x000008A8
+#define XXV_STAT_RX_JABBER_OFFSET		0x000008B8
+#define XXV_STAT_RX_PACKET_BAD_FCS_OFFSET	0x000008C8
+#define XXV_STAT_RX_MULTICAST_OFFSET		0x000008E0
+#define XXV_STAT_RX_BROADCAST_OFFSET		0x000008E8
+#define XXV_STAT_RX_PAUSE_OFFSET		0x000008F8
+#define XXV_STAT_RX_INRANGEERR_OFFSET		0x00000908
+
 /* XXV MAC Register Mask Definitions */
 #define XXV_GT_RESET_MASK		BIT(0)
 #define XXV_TC_TX_MASK			BIT(0)
@@ -42,6 +72,7 @@ struct axienet_config;
 #define XXV_RCW1_FCS_MASK		BIT(1)
 #define XXV_TC_FCS_MASK			BIT(1)
 #define XXV_STAT_RX_BLOCK_LOCK_MASK	BIT(0)
+#define XXV_TICKREG_STATEN_MASK		BIT(0)
 #define XXV_GT_RESET_DONE		(BIT(0) | BIT(1))
 #define XXV_MAJ_MASK			GENMASK(7, 0)
 #define XXV_MIN_MASK			GENMASK(15, 8)
@@ -55,6 +86,33 @@ struct axienet_config;
 #define XXV_RX_MAX_LEN_MASK		GENMASK(30, 16)
 #define XXV_RX_MIN_LEN_DEFAULT		64
 
+/* XXV (10G/25G) MAC statistics counters, used to index xxv_stat_base[]. */
+enum xxv_stat {
+	XXV_STAT_RX_TOTAL_PACKETS = 0,
+	XXV_STAT_RX_TOTAL_GOOD_PACKETS,
+	XXV_STAT_RX_TOTAL_BYTES,
+	XXV_STAT_RX_TOTAL_GOOD_BYTES,
+	XXV_STAT_RX_PACKET_BAD_FCS,
+	XXV_STAT_RX_INRANGEERR,
+	XXV_STAT_RX_MULTICAST,
+	XXV_STAT_RX_BROADCAST,
+	XXV_STAT_RX_UNDERSIZE,
+	XXV_STAT_RX_FRAGMENT,
+	XXV_STAT_RX_JABBER,
+	XXV_STAT_RX_OVERSIZE,
+	XXV_STAT_RX_PAUSE,
+	XXV_STAT_TX_TOTAL_PACKETS,
+	XXV_STAT_TX_TOTAL_GOOD_PACKETS,
+	XXV_STAT_TX_TOTAL_BYTES,
+	XXV_STAT_TX_TOTAL_GOOD_BYTES,
+	XXV_STAT_TX_BAD_FCS,
+	XXV_STAT_TX_FRAME_ERROR,
+	XXV_STAT_TX_MULTICAST,
+	XXV_STAT_TX_BROADCAST,
+	XXV_STAT_TX_PAUSE,
+	XXV_STAT_COUNT,
+};
+
 extern const struct axienet_config axienet_10g25g_config;
 
 #endif /* XILINX_AXIENET_XXV_H */
-- 
2.25.1


