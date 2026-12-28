Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516F6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3e6eH25Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lyIHJrd32gCn1HDUmdspgaRkuXkGhK8Fx8wu+Voi48A=; b=3e6eH25QGpI8PJa7BsC3TtLjso
	VqqxchvF0+S8si+Ymuq7CcL6puCudb0a0LKhDEckl8qqNkJZ0zOym8noYgjHvMJAxUkKpnbeeTEk+
	5c5h+d6/p6k6xaoinp54j7dflhJSJitggvlS01I5lp61RtstzfRBO2sPQevJKmPgjF81U0rHAqutI
	b6eeBziBZxw39l112KX//DJHUur6AyM9ImsapjN4F3F7EwzLPDbzEb0k+zqvS6tBt4XGjiUtKcLTe
	N4hZYOppI7l9RRgOU2luVXnGa/tV4k+pVadb0SOExGXxjJSWUxDQ6jNNCqZ1C+uJKxxBvRi1nofsO
	L2fvA5Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5DI-00000001lv9-0CFl;
	Mon, 28 Dec 2026 07:32:12 +0000
Received: from mailgw.kylinos.cn ([124.126.103.232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5DE-00000001luC-0Pl5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:32:10 +0000
X-UUID: c0d28682029011f29a56ed5b684f684d-20261228
X-CTIC-Tags: HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO, GTI_C_BU
	AMN_T1, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8963feb2-ed02-424d-803c-07a441bd9179,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:8963feb2-ed02-424d-803c-07a441bd9179,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:e067f73daf501b90ddba900f6481927f,BulkI
	D:261228153156ONIS9CCH,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c0d28682029011f29a56ed5b684f684d-20261228
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 530364986; Mon, 28 Dec 2026 15:31:53 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Suraj Gupta <suraj.gupta2@amd.com>,
	netdev@vger.kernel.org
Cc: Minghui Zhang <zhangminghui01@kylinos.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net] net: xilinx: axienet: fix ethtool stats buffer overflow
Date: Mon, 28 Dec 2026 15:31:52 +0800
Message-Id: <20261228073152.586872-1-zhangminghui01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_233208_458883_030FC2F7 
X-CRM114-Status: UNSURE (   8.26  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

axienet_ethtool_stats_strings[] has 9 stats, and
axienet_ethtools_get_sset_count() reports 9. But
axienet_ethtools_get_ethtool_stats() writes data[9] and data[10].
This writes 16 bytes past the buffer allocated by ethtool. It also
skips data[4] and data[5], so the PFC and user defined counters are
wrong.

Write data[4] to data[8] to match the string table.

Found by Sashiko AI review and confirmed by code inspection. Not
triggered at runtime. No AXI Ethernet hardware, so only compile-tested
on arm64 defconfig (GCC 10, W=1) and checked with a static index script.
The seqcount livelock from the same report is out of scope.

Fixes: 76abb5d675c4 ("net: xilinx: axienet: Add statistics support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/20260724141729.1126E1F000E9@smtp.kernel.org/
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 5b4998e2ca14..650bc1e48fc8 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -2402,11 +2402,11 @@ static void axienet_ethtools_get_ethtool_stats(struct net_device *dev,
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
 
-- 
2.25.1


