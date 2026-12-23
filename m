Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B652D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fvpdk9KV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVbaAYCI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dp/PV9eB62EoDC7sx/JhNpeHDEfeKqHTy6kqAw01EQU=; b=Fvpdk9KVpU3zPd4lfT24qXFngO
	wB741nOq+kOyDGDkXCT8GnctZKGB81Bu0GKyXxAATGJZlx4CBRs5Q94xC9ZK++7v9yUZYPKdgzLUd
	j2+EnZ/nXic6j7cYW2Qa6t4KGOxBnU39kuM+VR0hih1QJ6uIcczdv4SW6yQq4ziHy6Gqiir3/BpVz
	GbNgYBSil9RX1k+QLWnTKAZhEd3SD91UjnxqhK1aX/GCMRcLUbjs/FhpZkFheo4Xsap5bSAMjyUGQ
	VbeS5aUYWLy3XUVVnY5Qw0JY+u3cBIpsfDAQfkGu7wKm61V7ymLzSFBnQbr7ljakqhXrt91HpeoLc
	il2jW4nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG0c-0000000CcgY-2Sqf;
	Wed, 23 Dec 2026 06:39:34 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG0Z-0000000Cced-1wea
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:39:33 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1068644b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798007970; x=1798612770; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dp/PV9eB62EoDC7sx/JhNpeHDEfeKqHTy6kqAw01EQU=;
        b=EVbaAYCIvaWczFrZo8dGjOSh59WcoaJF0/wsbU8WnLsp9/IGagTCR33mLOrKnOewQL
         /OsyUk4KfieZM3OZAdSIBQAoFyzZSYK60HZ63RQUXN14kE5CkeU8gUgVP4K4xLZ5aJsT
         R50kYQfgFSNhxmlX+G2WtLQhpADaGxTefpoKbOWYWRkZtfssY7H17ChiyzasiGWH5J0T
         OcRXMvA2rvm7kPwhn/YTZVoB5rL95wXLgCejbHemu+FYNLdpLCODi0gz++r2TNlpkkhf
         rYok+JfpsMeaqEB5Z9FiXIzH6xZ6WS894H6mXINs3Br2jQsG40hXPSw/26m8CQFxzRau
         3dBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007970; x=1798612770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dp/PV9eB62EoDC7sx/JhNpeHDEfeKqHTy6kqAw01EQU=;
        b=CyZzUu2MUsaJ4hrMsBDN6yVaGNrRj9faF/Dn0OfBs4JZm4NK1G71yfQphMFsbnxgTI
         4J0PkdlLkg/he8xj30WjP/fSzymSp0VY+zrJTGXDb1F8mS4/h+3796TLwpGAtQ08AfFr
         e6lfOrKPprUP7hTwwTopT+SuAZxZOKcW/fkk3vIcgfBr6gUsjF2ghmCFZzeb9jscru7a
         Y3arXzmwom2pitzAaS7XMQ2A3aSZOQH49Sn3+qeGQugV/fR3IQvyqtlYnneD3Zx2GoQN
         wYJ/rGgMKCuNmv4II1mqLk8AJUkF/wHitVnDIflDmnW+2B2N19OoqEIHee81kFhSFAUv
         ggaQ==
X-Forwarded-Encrypted: i=1; AL+hErGC8LsFRRSj4DEsuDKyY4bkf0FGyrtHql3f4vSi1XZc5WaujcEvDwMutlYNaXPxT98gNh3n0B/aHeze6y5BIf8w@lists.infradead.org
X-Gm-Message-State: AB4q+uEXyqpK4U4rsgP3JCdwichSaegkOT/SQuyxlFYIJ08S7YlKFob5
	XoKtSX4A3dwvajNKcpaI216LLHYR8f/ivrOn7q9GN1OnVU0Pz7sCL7Cl
X-Gm-Gg: AZFdTZe1oJ5sdoUnCCp1XqiVcjqBFdQN6InwTQPn1kUyqoDfow3aIVYVUkoJKByVw4l
	d5+YglUu7Xu/gz+blsaPJj7frYxWci2BG1AU5a9bN6zZwA6DgEM2AXjqY3Sl0VjLBPkr8cO26w/
	L8bXWgctKWzlQ19w5a4lL/JgtOR9D4kX7gYtY95hMH/51rHsR8HDVQH/B5uvhCbl+TGWX5u0KRa
	+Y3XVBe8Mohha6jHeLV4VchJRudhnFLy03r/lhSM967jgaN2N5WbS0o817P6Dfwnf3yK1ooX+d1
	9jk4W/gdx8xgvs1EBP7NIOU9DEBWCvsZKap8QKp2cqqL8xsAjeEGkPSioHZKAFbSJRybF54ZUsh
	ydV3Ev7VfdyTzdj45Yv75r+vpa4NtnU2Rj92U5Vn3+84/QOjnu6cmkOZWr4OC2qRzUlGkbxpD+w
	G3FY6y1jz23sFpkeLHQ2ysjrobzkzyPXRpAg6nNYXN0WbY4QgfQHSWBZYZkhz9XnTWBAnQAlzvi
	RqjiSINLhgA82nFeHHxIboFJbHPyPZmk8S0fWo0HZ65gMqxiffRDzse9u8++PFVnVZCimGGJ2Bk
	m2sQqjrlLtOpno8HbbezRIELbg9ieIdVLDUD17brIMIASsn1PXM=
X-Received: by 2002:a05:6a00:1790:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8f274c6bbeemr3892175b3a.11.1798007969725;
        Tue, 22 Dec 2026 22:39:29 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462533ccsm10037022b3a.28.2026.12.22.22.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:39:29 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [PATCH net-next] net: stmmac: enable hardware VLAN insertion for TSO on newer cores
Date: Wed, 23 Dec 2026 14:39:20 +0800
Message-Id: <20261223063920.378313-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223931_654632_DE60BBD7 
X-CRM114-Status: GOOD (  24.97  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 3f6a6eb9ef21 ("net: stmmac: move TSO VLAN tag insertion to
core code") the driver always falls back to software VLAN tag insertion
for TSO skbs: with the tag left to hardware, segments produced from
non-first transmit descriptors lose the tag.

This limitation no longer exists on DWMAC 5.50 onwards and DWXGMAC 3.40
onwards (confirmed by Synopsys), so keep the software fallback limited
to earlier cores and let the newer ones insert the tag in hardware: in
stmmac_tso_xmit() prepare a VLAN context descriptor carrying the tag and
set VTIR on the first descriptor, so the MAC adds the tag to every TSO
segment.

Non-TSO VLAN tag insertion is unaffected: it never suffered from the
TSO limitation and keeps using the existing per-descriptor path.

Tested locally on DWMAC 5.50 (Synopsys ID 0x55) and DWXGMAC 3.40
(Synopsys ID 0x34) cores: with TSO traffic over a VLAN subinterface,
every captured segment carries the 802.1Q tag (900/900 and 811/811
segments respectively), and the MMC transmit VLAN frame counter
increments accordingly.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h  |  2 +
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 80 +++++++++++++++----
 2 files changed, 66 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index ca66248b2e41..f0211a921555 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -39,8 +39,10 @@
 #define DWMAC_CORE_5_00		0x50
 #define DWMAC_CORE_5_10		0x51
 #define DWMAC_CORE_5_20		0x52
+#define DWMAC_CORE_5_50		0x55
 #define DWXGMAC_CORE_2_10	0x21
 #define DWXGMAC_CORE_2_20	0x22
+#define DWXGMAC_CORE_3_40	0x34
 #define DWXLGMAC_CORE_2_00	0x20
 
 /* Device ID */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..a64551fde526 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4559,6 +4559,17 @@ static size_t stmmac_tso_header_size(struct sk_buff *skb)
 	return size;
 }
 
+static bool stmmac_tso_vlan_insertion_supported(struct stmmac_priv *priv)
+{
+	/* Hardware VLAN tag insertion for TSO segments is only supported
+	 * on GMAC 5.50 onwards and XGMAC 3.40 onwards.
+	 */
+	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
+		return priv->synopsys_id >= DWXGMAC_CORE_3_40;
+
+	return priv->synopsys_id >= DWMAC_CORE_5_50;
+}
+
 /* STM32MP151 (dwmac v4.2) and STM32MP25xx (dwmac v5.3) states for TDES2 normal
  * (read format) descriptor that the maximum header length supported for the
  * TSO feature is 1023 bytes.
@@ -4571,16 +4582,25 @@ static size_t stmmac_tso_header_size(struct sk_buff *skb)
  * and that a the header plus MSS is not larger than 16383 (documented in
  * "Building the Descriptor and the packet for the TSO feature").
  */
-static bool stmmac_tso_valid_packet(struct sk_buff *skb)
+static bool stmmac_tso_valid_packet(struct stmmac_priv *priv,
+				    struct sk_buff *skb)
 {
 	size_t header_len = stmmac_tso_header_size(skb);
 	unsigned int gso_size = skb_shinfo(skb)->gso_size;
 
+	/* When the MAC inserts the VLAN tag itself, the header the TSO
+	 * engine sees is VLAN_HLEN bytes longer than the skb one.
+	 */
+	if (skb_vlan_tag_present(skb) &&
+	    stmmac_tso_vlan_insertion_supported(priv))
+		header_len += VLAN_HLEN;
+
 	return header_len <= 1023 && gso_size >= 64 &&
 	       header_len + gso_size < 16383;
 }
 
-static int stmmac_tso_get_num_desc(struct stmmac_tx_queue *tx_q,
+static int stmmac_tso_get_num_desc(struct stmmac_priv *priv,
+				   struct stmmac_tx_queue *tx_q,
 				   struct sk_buff *skb, u32 pay_len)
 {
 	int i, ndesc = 1;
@@ -4596,6 +4616,8 @@ static int stmmac_tso_get_num_desc(struct stmmac_tx_queue *tx_q,
 	}
 	/* MSS update requires a new descriptor */
 	ndesc += !!(skb_shinfo(skb)->gso_size != tx_q->mss);
+	/* VLAN tag insertion requires a context descriptor */
+	ndesc += !!(priv->dma_cap.vlins && skb_vlan_tag_present(skb));
 
 	return ndesc;
 }
@@ -4641,17 +4663,20 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	unsigned int first_entry, entry, tx_packets, proto_hdr_len;
 	struct dma_desc *desc, *first, *mss_desc = NULL;
+	struct dma_desc *vlan_desc = NULL;
 	struct stmmac_priv *priv = netdev_priv(dev);
 	struct stmmac_txq_stats *txq_stats;
 	u32 tx_coal, pay_len, mss, queue;
 	int i, first_tx, nfrags, ndesc;
 	struct stmmac_tx_queue *tx_q;
 	bool set_ic, is_last_segment;
+	bool has_vlan;
 	dma_addr_t des;
 	u8 hdr;
 
 	nfrags = skb_shinfo(skb)->nr_frags;
 	queue = skb_get_queue_mapping(skb);
+	has_vlan = priv->dma_cap.vlins && skb_vlan_tag_present(skb);
 
 	tx_q = &priv->dma_conf.tx_queue[queue];
 	txq_stats = &priv->xstats.txq_stats[queue];
@@ -4666,7 +4691,7 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 	else
 		hdr = tcp_hdrlen(skb);
 
-	ndesc = stmmac_tso_get_num_desc(tx_q, skb, pay_len);
+	ndesc = stmmac_tso_get_num_desc(priv, tx_q, skb, pay_len);
 	if (unlikely(stmmac_tx_avail(priv, queue) < ndesc)) {
 		if (!netif_tx_queue_stopped(netdev_get_tx_queue(dev, queue))) {
 			netif_tx_stop_queue(netdev_get_tx_queue(priv->dev,
@@ -4703,6 +4728,23 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 	if (mss_desc)
 		first_entry = STMMAC_NEXT_ENTRY(first_entry,
 						priv->dma_conf.dma_tx_size);
+
+	/* Reserve a context descriptor slot for the VLAN tag. It sits
+	 * between the MSS context descriptor (if any) and the first
+	 * transmit descriptor; it is only filled in below, once the DMA
+	 * mappings succeeded, so the error paths never leave a stale
+	 * descriptor behind.
+	 */
+	if (has_vlan) {
+		if (tx_q->tbs & STMMAC_TBS_AVAIL)
+			vlan_desc = &tx_q->dma_entx[first_entry].basic;
+		else
+			vlan_desc = &tx_q->dma_tx[first_entry];
+
+		first_entry = STMMAC_NEXT_ENTRY(first_entry,
+						priv->dma_conf.dma_tx_size);
+	}
+
 	entry = first_entry;
 
 	WARN_ON(tx_q->tx_skbuff[entry]);
@@ -4720,6 +4762,11 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto error;
 
 	stmmac_set_desc_addr(priv, first, des);
+
+	/* Request hardware VLAN insertion for every TSO segment */
+	if (has_vlan)
+		stmmac_set_desc_vlan(priv, first, STMMAC_VLAN_INSERT);
+
 	stmmac_tso_allocator(priv, &entry, des + proto_hdr_len, pay_len,
 			     (nfrags == 0), queue);
 
@@ -4831,13 +4878,16 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 				   is_last_segment, hdr / 4,
 				   skb->len - proto_hdr_len);
 
-	/* If context desc is used to change MSS */
+	/* Grant the context descriptors' ownership only after the first
+	 * descriptor has been completely written, including its own bit.
+	 */
+	if (vlan_desc) {
+		stmmac_set_desc_vlan_tag(priv, vlan_desc,
+					 skb_vlan_tag_get(skb), 0x0, 0x0);
+		dma_wmb();
+		stmmac_set_tx_owner(priv, vlan_desc);
+	}
 	if (mss_desc) {
-		/* Make sure that first descriptor has been completely
-		 * written, including its own bit. This is because MSS is
-		 * actually before first descriptor, so we need to make
-		 * sure that MSS's own bit is the last thing written.
-		 */
 		dma_wmb();
 		stmmac_set_tx_owner(priv, mss_desc);
 	}
@@ -5180,16 +5230,14 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 
 	if (skb_is_gso(skb)) {
 		if (!stmmac_tso_channel_permitted(priv, queue) ||
-		    !stmmac_tso_valid_packet(skb))
+		    !stmmac_tso_valid_packet(priv, skb))
 			features &= ~NETIF_F_GSO_MASK;
 
-		/* If we are going to be using hardware TSO, always insert
-		 * VLAN tag to SKB payload for TSO frames.
-		 *
-		 * Never insert VLAN tag by HW, since segments split by
-		 * TSO engine will be un-tagged by mistake.
+		/* Fall back to software VLAN tag insertion on cores
+		 * without hardware support for it.
 		 */
-		if (features & NETIF_F_GSO_MASK)
+		if ((features & NETIF_F_GSO_MASK) &&
+		    !stmmac_tso_vlan_insertion_supported(priv))
 			features &= ~(NETIF_F_HW_VLAN_STAG_TX |
 				      NETIF_F_HW_VLAN_CTAG_TX);
 	}
-- 
2.34.1


