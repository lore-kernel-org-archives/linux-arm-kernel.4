Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBB960A2614
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KFJ14RRV;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GLYzAo4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sAiS3bWe1ktsI7a4OFQGMxNIykAUXatCQWTejKvagjw=; b=KFJ14RRVCq4NQF
	ArDHLetJmwLv9Ep5RW+uxK59X64R5GjPFr4iXSDKyZqp8BoipFeMBfzizYpXLBMAEIpKUHAUi+qGM
	U6YegJsQZ0Pvvxv9kF6qiMHrAjmBiuj4QStVQ6TPHZ0dBi0ha+5+BJ+kp4bkOHKPVHTL/1V93w5gy
	QnfzBEx2DwUmTamw8rYI3B2sk3/DUMCOnPBK5LLeXZ+N2wyRw9X3mn+6OpMehJAXcwf/SrD9C/zTd
	NyUrGTPCzi8TrpczUcp9jkbpU6wwEreiIcpoXBHOd03HPxlr3pOG87V0NWWiTz8+NO8xX+gLvVR6B
	3qrRrcQgV/6yY+enixLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtLs-0000000EhNX-48Nd;
	Wed, 16 Dec 2026 18:03:44 +0000
Received: from mail-southcentralusazon11012034.outbound.protection.outlook.com ([40.93.195.34] helo=SN4PR2101CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtLi-0000000EhJ0-2O1G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:03:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KqWNdtZbMVnXus0r8oQmXWoKaUhEZ6OfMLOAgTYloJhDv88wDwUbCjgKbZghIHEcwDP2xNfiJrhnotGW3hHrmVBDtQ6+s43BozP+MdTpPIj9eRaf0sE3DDaSx527qPYdmMwbYAybSwak1FrMtTOp6401nhEt7tFP+oGBjcbSe08Fu7UJ6ukPoKLLcc37Z59oYtdqsKpEPC8bVmD2OPML8VZQ5d3M2OXxq7bfGZDHMnkbtZ27xKZQuORKBvGwDfgqopx7lkeA90V6nB7vX7rCuKFmkCdlEjP2UJjmT6whgQ3BFu0QQKVEMyv8XNwAJ4r9qStW9qOe7j2OTeZtADiUzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sAiS3bWe1ktsI7a4OFQGMxNIykAUXatCQWTejKvagjw=;
 b=iqmFMTUTE9NIr0TIqmqOZAJZA9iyAg+Yk/oiuDFjymd6LPMvWrWEs93Kuzw8LvItzapkNML28/4FqWjjEqg7kbsAbHTeN6LkOqubxjQhpVzOepbqyOgcynm3RpV6f9uws2dII0gTIJDmMwTxRoh762OpdUofDdKgd6A0uuJb6ON1/BEdFVpVSLDRBV/6oVObmYnmmsFbG1ZVpxP+dJXponpmFxPtzTvX/rlqywFv5DnWd6OALw3aJFzuQ3toRciJckkqmYkArSed9yK8MJy99SO/aXvBF+Lw/vLtQ+cshZgrHXOrN8l/P8snnm1kYEdfNo2qnzLJ7qPNTRCGcuagGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sAiS3bWe1ktsI7a4OFQGMxNIykAUXatCQWTejKvagjw=;
 b=GLYzAo4ZZ1j9GDUBxsEo0VHg+OhV8OvE8oVNC156rTRufVoPwrxxAZKf5n4XuDhqTlFA5MUxSWYz+NtGi2TCKddti5SEYiGhBNsyQHFgz9Z7iooeBgU65UtNTieREB3vjAVFMFGkE3kPhWOLCGKyDMhd1iodpeypfgkmKzJupGk=
Received: from BY3PR05CA0047.namprd05.prod.outlook.com (2603:10b6:a03:39b::22)
 by DS0PR12MB8456.namprd12.prod.outlook.com (2603:10b6:8:161::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 18:03:27 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::6d) by BY3PR05CA0047.outlook.office365.com
 (2603:10b6:a03:39b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 18:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:27 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:02:31 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:02:26 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Wed, 16 Dec 2026 23:31:05 +0530
Subject: [PATCH net-next v5 8/8] net: xilinx: tsn: deliver endpoint RX
 frames to DSA user ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261216-patches_v2_external-v5-8-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
In-Reply-To: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
To: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>, "Michal
 Simek" <michal.simek@amd.com>, Sebastian Andrzej Siewior
	<bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, Eric Dumazet <edumazet@kernel.org>, "Eric
 Dumazet" <edumazet@kernel.org>
CC: <netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-rt-devel@lists.linux.dev>, Srinivas Neeli <srinivas.neeli@amd.com>,
	<git@amd.com>, <neelisrinivas18@gmail.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|DS0PR12MB8456:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a6ba43f-7dc8-4669-5e72-08df5b9ee27b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|56012099006|11063799006|3023799007|261009223027099003|921020|18002099003|22082099003|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: EcHA5UOnQFfhBHYW5yp+ULfi9Bc5K/cKH4GLSCa4e7wbJt18EQ8x1JTLQRdgjBEPKaWYRfWoOiASxyjxtWqkRquDgZYhsyPE0D632q3cm+GcKWgM8LmwVSDSaCniV7sybL3eopgQrGMEd+1s+LASLdPjQiEkhc0EhDruaI6QEH1KKdtwkSSSueJdKAPUXJHYUS/bWB1paPQlgEgx94YtRvjwW88AtS/XVemi5QhQh7U0ok8SFmzB+y9mMyzDkFW1Shlxkm13QXqJVeLRRjPTmoZQWGHRAATKXxpZUCZojAowUaB9YTx4sIKYiD6vJyErfLSKOJqHA0y8qcLGuBSgbQBnWJ/nmfq6Jo6HPMtOtWQyBjYXB6b+d/H1wVWeX72rhRkpve6LLL01bfrxz6gA46cYav8OyNUjmLKfd+uqbswKFZvMkcFKeWWpuEuQX0JhBOy/VGnsgGv3YeNw3/k6qf8cZQcJwB2V5P7rYxUkQZMEwJ2Cv64Eyfhp1Ef8LGLtIjndU628XPFA1bcMr6GksdUaXo2Ijb8t/lKvjYIdJPUjv/gBVvzRteSjxiIvYnDrSgg9/ZIjDITXsOqH5rV4Jo1OPO8hz2l8cG4yOg5B5oqgh9Q4eWXPtEXv7ZmJWVUepzvZ7Nq4Wx/5Fa7Q0F1KcjWaRpzh0eW7Xa3OGNHRmN90nIzVhapPglkgy0Doxpgw7ry8eFgkkxeNRya3O6CsjI48vfvl1xOIEs5H5W15c8x9khGdM5DSky4FKJriXqny
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(56012099006)(11063799006)(3023799007)(261009223027099003)(921020)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BKDwAdWnbNPMwaeMkQPXewKRgRDADyp3+2K+NTS/ziJyMvf8h8jBXyqtqBeAUqIiThX3kNf8EhS146dYjyyQciBE0f2VVe/4HIZzwce+BQ/BI+3fNQHnBw/DyXgNzZRzWtxCqv6+p3Zn4Q+YKzZfrlOMDtmoykhKHOn+zz2pHJna5XyXzf8eJd23ZphSwSWsn0rLqcp74vBKJgNr5lcrM+R9D0dBDbzkDFsRMfrv0kn6inML3HLV2FRpYNQurdt4Va5tLVwLhnuFUshuhxi7cqYt4UBU7s1Bp7O6JgfM6HKmeOIYLIIzbGoOdf3As+9k021HDqui1Cpi1qV+0c70R9di/pMtOE8dqy03HTLMPGLVmSboIHIin5zdZMRVgj0s+PkYqkyKcycaeSpq5Z14rZlOK1ljKed60J76CbMWZIoWkfc+2cWMbW9kiTR+akXE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:27.1947
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a6ba43f-7dc8-4669-5e72-08df5b9ee27b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8456
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_100334_618729_844912C3 
X-CRM114-Status: GOOD (  23.18  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>

The endpoint MAC is the DSA conduit for the three-port TSN switch. DSA
selects an RX frame's user port from the port metadata on the skb, so a
frame from either MAC needs that metadata to reach its swpN netdev.

Allocate a METADATA_HW_PORT_MUX entry per MAC port at probe and attach it
to each RX frame by its TUSER port_id (1 for MAC1, 2 for MAC2), guarded by
netdev_uses_dsa() so it runs only while a switch is bound as the conduit.

The RX callback runs in softirq and hands the frame to __netif_rx(), which
queues it on the backlog, so the attached dst must be a counted reference
(dst_hold() + skb_dst_set()) to survive the handoff.

Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Co-developed-by: Srinivas Neeli <srinivas.neeli@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c | 55 ++++++++++++++++++++++++-
 1 file changed, 54 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
index 65d52fce1ff2..ce326460d866 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
@@ -28,6 +28,8 @@
 #include <linux/timer.h>
 #include <linux/types.h>
 
+#include <net/dsa.h>
+#include <net/dst_metadata.h>
 #include <net/netdev_queues.h>
 
 #include "xilinx_tsn.h"
@@ -58,6 +60,9 @@
 #define TSN_TUSER_PORT_MAC1		0x1
 #define TSN_TUSER_PORT_MAC2		0x2
 
+/* Sized to index port_md[] by TUSER port_id (1 or 2, slot 0 unused) */
+#define XLNX_TSN_EP_PORT_MD_SLOTS	(TSN_TUSER_PORT_MAC2 + 1)
+
 /**
  * struct skbuf_dma_descriptor - skb container for each in-flight DMA descriptor
  * @sgl: scatter-gather list backing the DMA mapping
@@ -118,6 +123,8 @@ struct xlnx_tsn_ep_dma_chan {
  * @closing: set in ndo_stop so ndo_start_xmit drops new frames, the RX
  *	completion callback stops re-arming and the TX completion callback
  *	stops waking a stopped queue
+ * @port_md: per-TUSER-port METADATA_HW_PORT_MUX entries attached on RX,
+ *	indexed by port_id (1 for MAC1, 2 for MAC2)
  */
 struct xlnx_tsn_ep {
 	struct net_device *ndev;
@@ -134,6 +141,8 @@ struct xlnx_tsn_ep {
 	struct xlnx_tsn_ep_dma_chan **rx_chans;
 
 	bool closing;
+
+	struct metadata_dst *port_md[XLNX_TSN_EP_PORT_MD_SLOTS];
 };
 
 static inline struct skbuf_dma_descriptor *
@@ -305,6 +314,10 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
 	}
 
 	skb_put(skb, rx_len);
+	if (netdev_uses_dsa(ndev)) {
+		dst_hold(&ep->port_md[port_id]->dst);
+		skb_dst_set(skb, &ep->port_md[port_id]->dst);
+	}
 	skb->dev = ndev;
 	skb->protocol = eth_type_trans(skb, ndev);
 	skb_checksum_none_assert(skb);
@@ -913,6 +926,37 @@ static int ep_count_dma_channels(struct device *dev, u32 *out_tx, u32 *out_rx,
 	return 0;
 }
 
+static void ep_free_port_md(struct xlnx_tsn_ep *ep)
+{
+	int i;
+
+	for (i = 0; i < XLNX_TSN_EP_PORT_MD_SLOTS; i++) {
+		if (ep->port_md[i]) {
+			dst_release(&ep->port_md[i]->dst);
+			ep->port_md[i] = NULL;
+		}
+	}
+}
+
+static int ep_alloc_port_md(struct xlnx_tsn_ep *ep)
+{
+	int i;
+
+	for (i = TSN_TUSER_PORT_MAC1; i <= TSN_TUSER_PORT_MAC2; i++) {
+		struct metadata_dst *md;
+
+		md = metadata_dst_alloc(0, METADATA_HW_PORT_MUX, GFP_KERNEL);
+		if (!md) {
+			ep_free_port_md(ep);
+			return -ENOMEM;
+		}
+		md->u.port_info.port_id = i;
+		ep->port_md[i] = md;
+	}
+
+	return 0;
+}
+
 static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 {
 	u32 num_tx_dma_channels, num_rx_dma_channels, num_prio;
@@ -1002,16 +1046,24 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 			 ndev->dev_addr);
 	}
 
+	ret = ep_alloc_port_md(ep);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to allocate per-port metadata\n");
+		goto err_release_chans;
+	}
+
 	platform_set_drvdata(pdev, ep);
 
 	ret = register_netdev(ndev);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to register net device\n");
-		goto err_release_chans;
+		goto err_free_md;
 	}
 
 	return 0;
 
+err_free_md:
+	ep_free_port_md(ep);
 err_release_chans:
 	ep_release_dma_chans(ep);
 err_free_ndev:
@@ -1027,6 +1079,7 @@ static void xlnx_tsn_ep_remove(struct platform_device *pdev)
 		return;
 
 	unregister_netdev(ep->ndev);
+	ep_free_port_md(ep);
 	ep_release_dma_chans(ep);
 	free_netdev(ep->ndev);
 }

-- 
2.43.0


