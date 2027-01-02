Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B846F606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 16:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KM9DENKM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRzOhHqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8VF6/lzfVX5ye7JGfP3M91HViUrq6pm83WrOv0Lr2sQ=; b=KM9DENKMOE4cZURoOabfecKucE
	SKCMR/8ANJ2Iy+htqeOMVE22rQFw1zyfat0lnw9tN/5Se+YC7WgkMucG6D9uZEMip7oMTucqt3kg9
	rdYMBRr6Ks5W/S1+uVjY/aD3KEykb950ZW7igYG4MMrWqrzog1wGcSFXlJqSVYX/EOrMyvAGY3W6w
	PWpZSGGwP6MutgHueREGV0S/mr3xK0kAl1oQx6C57hWUUAreoOphUu4vZaNpscYtu6Za/bkp7kaz3
	f1BY08ZFiDvJQ0PRuMz8CD3SXtJkHyfYxgFZb2gkFhEsog5Qp8gw/TzSF8i0RkrUSI7GS6F+8dUZM
	0ZQzIElA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2Q5-00000002j9t-1XN3;
	Sat, 02 Jan 2027 16:57:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2Q2-00000002j8F-2VCT;
	Sat, 02 Jan 2027 16:57:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18C85443C1;
	Sat,  2 Jan 2027 16:57:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798909046;
	b=xlaav/qHdqhm+cXOM1achpXf9kcmPIcl8dIdvNIry0j5+SOrjFUywfMH1RF5UhfmKOIF
	 Y9CqxMBRhK3PqHOMrm15XBA6H5e/PAv3Ds8vxSP+D5XlWISA5BOHNW6SCYb7UZqf3JwE0
	 jhG8IoUe731KQe1gHYNUZ6TXdMGcWHVXZ35hbtPAlB7a+5lg4kM1N3rpVDzcpoBkrkinE
	 JuXqXn/b3BryNFBgbMfeVN1eeMTtXOQP/p+lLmiN8XHecjz/Yf7auZQQuiuqPbHWmDGor
	 +adnt4gGL1gimFgeedhX8/4/mVPjo83NfJUuFqOCsiamUS9BEFzQn2gB+lIWUMRYhEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798909046;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8VF6/lzfVX5ye7JGfP3M91HViUrq6pm83WrOv0Lr2sQ=;
	b=eRZcmldg8qBw/Lepk0zjHUi7zycF/XQzXsnOlWJg8f+cBIeawYrLpK5UaZR7wGgE+Fql
	 rrsCL8lzZovAT0weKWR6p5q5IUNTLzrGk2uANqlmFNi+damafwzkkmV6jB5PInmza2fa5
	 MQvQuMjcEMfJcVmA77N2FI7QV0gI8npFfwPzjyNmWBPcQBDfxVQPRN9juY0npkbuSWJIz
	 LJLPR02xOw5IvFOsOAlwApcYb2I5QgF0nLofko3pR0Rdgx83+Q/ACQxVFm20NSPNrRoqY
	 yw0a02lOFy0Km+BaVUaM5zDW6PPhtkwGe4jXEmfHeSbmJtcE1FHqCcufeNpY27FmuWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 672441F000D4;
	Sat,  2 Jan 2027 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798909045;
	bh=8VF6/lzfVX5ye7JGfP3M91HViUrq6pm83WrOv0Lr2sQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fRzOhHqxFDJTZ/GS1nDAtoiJMjxUPivRayo3YhTTIwNvBCoabzHebW5IWdm+sWiOT
	 BdFwveNsbp2ri2+XyK9iPxlJNeWAj1TPqHKx9YJN3TX5aDyhl//mB3bHNReVJAYrVD
	 Lm4vLSLHdNx7h8gloOkgNkRojAfnPcOhK9Sj2Dnv8hGq2qwheq/UQGsQGBjckA3WIV
	 05JayqZu4gvJXQOYaAlAD1uCvQH0BSQygQK3WcV7K7RQcDrAmq0+cVEOPeJ/MOVZNX
	 FvrL+MaAJ5zj0I80PAssaxPFNNKr02TcJ/VL45YAygg2wrsmpLNTgZkWsSkPDKbdIt
	 vOyZNPshavOag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6D975966B;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 16:57:22 +0000
Subject: [PATCH net 2/2] net: ethernet: mtk_eth_soc: unmap the QDMA scratch
 buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mtk-dma-unmap-fixes-v1-2-8db25353f417@gmail.com>
References: <20270102-mtk-dma-unmap-fixes-v1-0-8db25353f417@gmail.com>
In-Reply-To: <20270102-mtk-dma-unmap-fixes-v1-0-8db25353f417@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798909042; l=3406;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=PyjJf5tKQH+oPUbfWg+Bt5//7wGxAkk3XQvG/Z+t2HM=;
 b=2p4YOovnjhP60qo+2P2rAz/5GtQ831huTGSEWaC34PBW2zJqjtQk3f5cNSYTm2Ubznm6QU/Z7
 lYUo3x3zvXaCvnTS18Z204pvH5esxdSVYn90uubgjgGsUF4xO2jtZGC
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_init_fq_dma() maps the scratch buffers with dma_map_single().
mtk_dma_free() only frees them, so each open of the first MAC and each
reset leaves their mappings behind.

Keep the DMA addresses and unmap the buffers before freeing them. If
the mapping fails, free that buffer right away, so that
mtk_dma_free() only sees mapped ones.

On a Zbtlink ZBT-Z8102AX (MT7981B) running the net tree with
CONFIG_DMA_API_DEBUG, each close of both MACs left one more 4 MiB
mapping behind, 21 after 21 closes, and reopening them triggered

  DMA-API: exceeded 7 overlapping mappings of cacheline 0x00000000011a0000

With this series applied no scratch mapping was left after any of the
closes in two runs of 20, and the message did not appear.

Claude assisted with finding the cause, the fix, the board tests and
the commit message.

Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 15 ++++++++++++++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  2 ++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 5be8b89d7b49..ab63e2a6f5e2 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1347,8 +1347,12 @@ static int mtk_init_fq_dma(struct mtk_eth *eth)
 					  eth->scratch_head[j], len * MTK_QDMA_PAGE_SIZE,
 					  DMA_FROM_DEVICE);
 
-		if (unlikely(dma_mapping_error(eth->dma_dev, dma_addr)))
+		if (unlikely(dma_mapping_error(eth->dma_dev, dma_addr))) {
+			kfree(eth->scratch_head[j]);
+			eth->scratch_head[j] = NULL;
 			return -ENOMEM;
+		}
+		eth->phy_scratch_head[j] = dma_addr;
 
 		for (i = 0; i < len; i++) {
 			struct mtk_tx_dma_v2 *txd;
@@ -3365,6 +3369,15 @@ static void mtk_dma_free(struct mtk_eth *eth)
 	}
 
 	for (i = 0; i < DIV_ROUND_UP(soc->tx.fq_dma_size, MTK_FQ_DMA_LENGTH); i++) {
+		int len;
+
+		if (!eth->scratch_head[i])
+			continue;
+
+		len = min_t(int, soc->tx.fq_dma_size - i * MTK_FQ_DMA_LENGTH,
+			    MTK_FQ_DMA_LENGTH);
+		dma_unmap_single(eth->dma_dev, eth->phy_scratch_head[i],
+				 len * MTK_QDMA_PAGE_SIZE, DMA_FROM_DEVICE);
 		kfree(eth->scratch_head[i]);
 		eth->scratch_head[i] = NULL;
 	}
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23bea..44e72fc29b7c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1284,6 +1284,7 @@ struct mtk_soc_data {
  * @scratch_ring:	Newer SoCs need memory for a second HW managed TX ring
  * @phy_scratch_ring:	physical address of scratch_ring
  * @scratch_head:	The scratch memory that scratch_ring points to.
+ * @phy_scratch_head:	DMA addresses of the scratch_head buffers
  * @clks:		clock array for all clocks required
  * @mii_bus:		If there is a bus we need to create an instance for it
  * @pending_work:	The workqueue used to reset the dma ring
@@ -1319,6 +1320,7 @@ struct mtk_eth {
 	void				*scratch_ring;
 	dma_addr_t			phy_scratch_ring;
 	void				*scratch_head[MTK_FQ_DMA_HEAD];
+	dma_addr_t			phy_scratch_head[MTK_FQ_DMA_HEAD];
 	struct clk			*clks[MTK_CLK_MAX];
 
 	struct mii_bus			*mii_bus;

-- 
2.53.0



