Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C25606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 19:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ncK4S33r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DN2PjBvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b6pj/aH4gWBKyZr73GguJXovw9+TYJt/x+CnbRp9od8=; b=ncK4S33rVmU+NxiMUENuRldD6h
	2Lee0ZPa9SyXuck9R6Cvqo5XdsopnjiIBDqFy8aKhwPbaT2zObfXJNDxl1EDPi9cyn2kaiIaI/Npu
	6cLjZL6YwNEV6AycL9yTQNYkEuwme4e9TghaIY++XGPxgT8zfknA2X28yTxJYyq2VBvIAkysUwpky
	Zh/ACmzqOUGbm57hcKeagQk6BtR5q2mnMUa8++c6iAZOO832GV4sSvjrskWyW2qCXKSoYIcD0CoeN
	JD7S8MrPOyLnkP3fWTw2X2nM2nQo0GqDx8F+AS03w8Y1EPde5lwd6jwRtTpfxNh9MNjpsWTvnABqD
	3Z4GC8WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXNf7-000000017h7-3T30;
	Sat, 28 Nov 2026 19:00:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXNf6-000000017h0-3I8g
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 19:00:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7F17602D4;
	Sat, 28 Nov 2026 19:00:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795892439;
	b=PU5QindKjtz0kUjCze5aW68ss8MrUALDzAm7uxrwxz7ZNpKGt3oE3FDg2bfscn/+/Q+k
	 izfvzUL72QDNGyhdqKGpFcrYpqUs3YZcKTWGEDTF021sgPHyl4/pzcUCBVSg2eRMNiI8U
	 I5xFSyHfzkz/8YRew/+QZjBprMKQiAV9Bl+bMFxUeRkUvW9YowTQgIjrDyGtAVl/ftbpx
	 yV2xqX8YEUDrfxjVFvungf7ESPZwa9UtS+gJL5/kMGZhMwrpZcDxgQ318BXpG9UNtaDgs
	 xb3W8kv5Xwje07zDuVf2AWUz1Bat9HOAUgGyaZI0XapeFhTGSEHwYDkagmOPFTMgA6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795892439;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b6pj/aH4gWBKyZr73GguJXovw9+TYJt/x+CnbRp9od8=;
	b=dNN5Zhm9+26/8CK5kSjeva9xgw4VXXfxoW9gfgyoKfwTihnQP250dmAP6NU8t3CeXUBD
	 7Ma7kC2A2xczZZj51BJX2x17JwAMUyRNhn4aUl/dCAPPR4/FXVieW4Dds+DRSnp+KxTQ1
	 wGQrZR3G+qeuvEe3sR2OLN1VMiQ89ZvlUuxr9GBF4GG1wAJbC8huZ7AcaiOAe2nHfaHZ8
	 Fd0irglqF/hFNfWTRACSQBa0BPzixGDHsdPgH0nZ1vHm4MMO4lJwPaaWvVIGKhRsd6+M0
	 ChUFPmQxzaXOLVjXRVaTTdexpZLlG/bCymury6dztDz3Ia7siEKoDxAnazXWLiGgJmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D81F51F00899;
	Sat, 28 Nov 2026 19:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892439;
	bh=b6pj/aH4gWBKyZr73GguJXovw9+TYJt/x+CnbRp9od8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DN2PjBvRJVF5YwwyC0RxuKxsssi1RrX+SYOzvuvB7PUBoBaWsa5piVHdM9Vu7MH4D
	 h7t9+mTOyg4RFBKn9JlTCad1EKgZGvj/fzXXJBkAOYu77UP/YwdlVLdqQTq7AStNdu
	 n3rtPx/L9BV1NVe1EK/2pTuYqJzvnLBENLtKQ15mE3GK3uOH+34e7mGGldiWUIZTE+
	 2o+ADBBr1s7vkNoG3jbQXGVFbCE/fexPykW/0qQU0ISlK23LiPp5chVvJheDhRZ1bJ
	 dDKAo9ujfEXpV24tT/SDXo5JwQhHOuyy8l/m5pvJWvs/ua1fcb7IISq0jwTnZpiE6R
	 e5qjvcEFvnGJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 386C04E1E1;
	Sat, 28 Nov 2026 19:00:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 19:00:38 +0000
Subject: [PATCH net] net: stmmac: Drop TX buffers too long for normal
 descriptors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-stmmac-ndesc-tx-len-v1-1-69f737224dc0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2QU3B7X+inhIN6+6YqNkoxRK/
 92oxxmYWchRDE7HbqGCt7k9cgPZdKTXmC9gS40pbMNOJOzZ6zRF5ZzgynXmOzJj7HtNEImHgVr
 5LBht/l1PlFHp/Jf+Gm7Q+v3Run4AgfLLEnwAAAA=
X-Change-ID: 20261127-stmmac-ndesc-tx-len-ef99cde11a8b
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795892437; l=3104;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=UKsD2T2AGKzpC1WaupMUb300yebHh9UxQbyihv5XzcA=;
 b=6CotknO2Uph/1v38egcb3CMfNMft+oF9JiuwTddyu+L6OEZsBanvDXRX7duiPGFb92TCJ68BP
 C+T6P+VYkEFDIk2MHgC2bC0qPoPiHpwECs94HSYuEysoB5jkBbiOu7E
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

Sashiko found in [1] that stmmac_xmit() does not check buffer sizes for
normal descriptors, whose size field has 11 bits. As Chen-Yu Tsai noted
in [2], only enhanced descriptors take the jumbo path that splits
buffers, since commit 29896a674c8e ("stmmac: fix chained mode"). A
longer buffer gets its size cut in chain mode, and in ring mode its
rest goes to buffer 2 at DES3, which is 0.

Such skbs come from MTUs above one buffer, and from act_mirred and BPF
redirect, which do not check the MTU. Drop them and count them in
tx_dropped.

Link: https://lore.kernel.org/r/179542841718.3135.3290374626862889297@kernel.org [1]
Link: https://lore.kernel.org/r/CAGb2v66oxp7G92psuF-pQsha5doh47j2gSMiTY7PAB2dYfozUw@mail.gmail.com [2]
Fixes: 48febf7e6476 ("stmmac: allow mtu bigger than 1500 in case of normal desc (V4)")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an H616 (chain mode) with skbs of 1600 to 9000 bytes from
tc mirred at MTU 1500. Without this patch, TX stops at a 2048-byte
linear skb until the TX watchdog resets it. With it, every skb with a
buffer of 2048 bytes or more is dropped and counted, and TX stays up.
Ring mode is untested. AF_XDP zero-copy TX has the same gap and is not
covered.

Developed with Claude (Anthropic), which wrote the code and the commit
message. I reviewed every change.
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index a685ce4638f6..f21f7fc1beb7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2033,6 +2033,25 @@ static void stmmac_set_tx_dma_last_segment(struct stmmac_tx_queue *tx_q,
 	tx_q->tx_skbuff_dma[entry].last_segment = true;
 }
 
+/* Normal descriptors have an 11-bit buffer size */
+static bool stmmac_ndesc_tx_too_long(struct stmmac_priv *priv,
+				     struct sk_buff *skb)
+{
+	unsigned int i;
+
+	if (priv->hw->desc != &ndesc_ops)
+		return false;
+
+	if (skb_headlen(skb) >= BUF_SIZE_2KiB)
+		return true;
+
+	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
+		if (skb_frag_size(&skb_shinfo(skb)->frags[i]) >= BUF_SIZE_2KiB)
+			return true;
+
+	return false;
+}
+
 /**
  * __init_dma_tx_desc_rings - init the TX descriptor ring (per queue)
  * @priv: driver private structure
@@ -4889,6 +4908,12 @@ static netdev_tx_t stmmac_xmit(struct sk_buff *skb, struct net_device *dev)
 		}
 	}
 
+	if (unlikely(stmmac_ndesc_tx_too_long(priv, skb))) {
+		dev_kfree_skb(skb);
+		priv->xstats.tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
 	if (unlikely(stmmac_tx_avail(priv, queue) < nfrags + 1)) {
 		if (!netif_tx_queue_stopped(netdev_get_tx_queue(dev, queue))) {
 			netif_tx_stop_queue(netdev_get_tx_queue(priv->dev,

---
base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
change-id: 20261127-stmmac-ndesc-tx-len-ef99cde11a8b

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



