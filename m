Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5CC606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kEMuag/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Cc:To:Subject:Date:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4s1pxFYm12vDJndIQLelDv8FPIewFctNAzVg9FpP4Rw=; b=kEMuag/R8WK+WGergvA62ajICs
	p+Liqv3yR217bE16IVNzA9xExJeJ/J+SQpmYfpYM+Oa5ILY/oXu5OMiLPjRIks51RlwNwqNjeso2x
	kSMfz7YQwfjJTC7l/Ud8WRWyXpVFtGy7le/pN5LSqLie/5crrL42C5rPrS5oQscUxRXNPl/B6ifvf
	Y6O1WfS+l/oLYf3+GpYx35tGcOM8hAPptAYJbrwx4B5EjVT0UqYJksRtk689RJv7mtB/em9K1Y+r+
	X5TBi6ANNBkgNgYWqAiwawoLS9ml/sic8sNyMe23ZgEbfiypR1eTniNY8f86GECnQvByhrKSodum5
	Zr+oJI8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirpm-00000005VNI-2Y7C;
	Wed, 30 Dec 2026 11:27:10 +0000
Received: from mailgw.kylinos.cn ([124.126.103.232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirpk-00000005VMh-0u8k
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:27:09 +0000
X-UUID: ed45cfee044311f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d376709e-2bdc-4e1c-8296-c05f82a0a4cc,IP:20,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-5
X-CID-INFO: VERSION:1.3.19,REQID:d376709e-2bdc-4e1c-8296-c05f82a0a4cc,IP:20,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:fbc262217b112ccdeaae5a9606e8613b,BulkI
	D:2612301927035OE3T53K,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|841|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ed45cfee044311f29a56ed5b684f684d-20261230
X-User: zhangminghui01@kylinos.cn
Received: from [127.0.1.1] [(123.119.146.167)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1982204881; Wed, 30 Dec 2026 19:26:59 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
Date: Wed, 30 Dec 2026 19:26:56 +0800
Subject: [PATCH net v2] net: xilinx: axienet: fix ethtool stats buffer
 overflow
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
    Suraj Gupta <suraj.gupta2@amd.com>,
    netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
    David S. Miller <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Michal Simek <michal.simek@amd.com>,
    Sean Anderson <sean.anderson@linux.dev>,
    linux-arm-kernel@lists.infradead.org,
    stable@vger.kernel.org,
    sashiko-bot@kernel.org
Message-ID: <179863001631.53197.12931595573526665271@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_032708_558747_1203A6C3 
X-CRM114-Status: GOOD (  10.29  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ethtool stats table has 9 entries. The stats callback skips
entries 4 and 5 and writes to data[9] and data[10] instead. This
writes 16 bytes past the buffer and returns incorrect counters.

DSA can also call the stats and strings callbacks when the hardware
has no stats counters. In this case, the driver must not write data.

Use indices 0 to 8 and check XAE_FEATURE_STATS in both callbacks.

Confirmed by code inspection. Not reproduced on hardware.

Fixes: 76abb5d675c4 ("net: xilinx: axienet: Add statistics support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/20260724141729.1126E1F000E9@smtp.kernel.org/
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---

Changes in v2:
- Check XAE_FEATURE_STATS in both callbacks.
- Leave the separate DSA negative offset issue for another patch.

Testing:
- Cross-compiled the ARM64 driver object with Clang 21.1.8, W=1.
- Ran extracted callback tests on x86_64 with GCC and Clang, using
  ASan and UBSan. Both passed.
- No AXI Ethernet hardware was available. No DSA runtime test.

v1: https://lore.kernel.org/netdev/20261228073152.586872-1-zhangminghui01@kylinos.cn/
v1 review: https://lore.kernel.org/all/179861603202.2435140.15249522542620579111@kernel.org/

 .../net/ethernet/xilinx/xilinx_axienet_main.c  | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 131a6f752f2a..3b7d53e13b02 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -2409,17 +2409,20 @@ static void axienet_ethtools_get_ethtool_stats(struct net_device *dev,
 	struct axienet_local *lp = netdev_priv(dev);
 	unsigned int start;
 
+	if (!(lp->features & XAE_FEATURE_STATS))
+		return;
+
 	do {
 		start = read_seqcount_begin(&lp->hw_stats_seqcount);
 		data[0] = axienet_stat(lp, STAT_RX_BYTES);
 		data[1] = axienet_stat(lp, STAT_TX_BYTES);
 		data[2] = axienet_stat(lp, STAT_RX_VLAN_FRAMES);
 		data[3] = axienet_stat(lp, STAT_TX_VLAN_FRAMES);
-		data[6] = axienet_stat(lp, STAT_TX_PFC_FRAMES);
-		data[7] = axienet_stat(lp, STAT_RX_PFC_FRAMES);
-		data[8] = axienet_stat(lp, STAT_USER_DEFINED0);
-		data[9] = axienet_stat(lp, STAT_USER_DEFINED1);
-		data[10] = axienet_stat(lp, STAT_USER_DEFINED2);
+		data[4] = axienet_stat(lp, STAT_TX_PFC_FRAMES);
+		data[5] = axienet_stat(lp, STAT_RX_PFC_FRAMES);
+		data[6] = axienet_stat(lp, STAT_USER_DEFINED0);
+		data[7] = axienet_stat(lp, STAT_USER_DEFINED1);
+		data[8] = axienet_stat(lp, STAT_USER_DEFINED2);
 	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
 }
 
@@ -2437,6 +2440,11 @@ static const char axienet_ethtool_stats_strings[][ETH_GSTRING_LEN] = {
 
 static void axienet_ethtools_get_strings(struct net_device *dev, u32 stringset, u8 *data)
 {
+	struct axienet_local *lp = netdev_priv(dev);
+
+	if (!(lp->features & XAE_FEATURE_STATS))
+		return;
+
 	switch (stringset) {
 	case ETH_SS_STATS:
 		memcpy(data, axienet_ethtool_stats_strings,
-- 
2.53.0


