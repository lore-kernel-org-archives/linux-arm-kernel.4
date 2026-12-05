Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD87606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MnmhPy5m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR4flgYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=; b=MnmhPy5mQ5RZth
	TJMT3mBekqKVYFqHUM7Yru81Zq2BBXbPbQip4gNPxFOV9YhSv52VsxMgnojCqoFvrz7IN4scC+WQY
	8vKKTuu8kgi9+8L3wY5paxfacbZO/fhIl7vw1e72r/swH2OMY8wiFz5SDnNJeUEFIcfnY8gpuk3rV
	LyHbfli5NBe6QswirvUhqPlOSWf/fcNRSlEnhAqsGS4zs2ki9og7EAiX4FgsdhJ0VII7ybub8e9ns
	bcM9rUdZa20SXPp0xUnQrrRanKKrh2WGC+Fee5tbTi3wBKF3PXBSOs7zDAod3bTOkgkjm/Q+LFENO
	bFdh7fwQxLZ/KP5/MwGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSy-00000002giB-3wKU;
	Sat, 05 Dec 2026 17:22:33 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSu-00000002gew-1kO5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:30 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f0213202fdso11708475ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491347; x=1797096147; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=oR4flgYLhDsRoMfEQGGBKDi4oRNjj/GFuTFcjDmIBPPHxmZ5KpEM4aZmJtC/8w9SvM
         9ObNw29f2f8c1tBMkSL9oz81pKtK+m6nKt+Mlrwvx0hD7DESaHC34esE+AcjhkP3pF2r
         kG5Ly+Jk+5/AyKJfs2drvoR683xzjYkCxOrv+ol3nWl7lxSYW16019mrPVDYUhWX8xaq
         vRQAdhbBlXbR1Wnnz25NKo9jZAprygjJypXhpIIQIW9aEWGHGlXDm0v1z33yRLPgFsi+
         dsJIVMhO6s7OM/a/XQPTtJs/X4vmjCnxG/kXrgt/xk670lkB1M25fehjwhI153nGik/4
         y0NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491347; x=1797096147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=mY+1v1huOD8z8Wd1++vq6HQ+Tq8X+vjVHc99OdPnshOXvWSxSIL83b6B5fCwR7I22T
         03KXyn48jYozCRpdmJdMHiv/ZVbPzpWM/Us17umJFsPWT4/n876UDZKkkVj9v2PkGuet
         sjKV3GeAPIeyH61kjmdmT6oJFnqwwCrUzErnvFpK9N5cJfbpDaXhK0vNohp62Ii11GKP
         68+keDyZA1tmNZpGHIc840Z2ZFcKf0aJFEKl15UpOwCT7ytlmC/SLFHHf1t0xj4jX7Fq
         5+XhYhY2GB7tfKrjosp8rBCs41BFAxaM7CiMqaBuoaSPVABTuk52a821OmeJfDieSGww
         O/9g==
X-Forwarded-Encrypted: i=1; AL+hErEL9SgvPzvOwxUjJM5PZSjtvoremZo4Pg+t2HD8RpudiCK+PAUBu3lNiP6dOVsv1Ybh2gua7jp8pLOjyoiPfFUn@lists.infradead.org
X-Gm-Message-State: AB4q+uFNZwpwYKuQZG6sbdoWlp+fcj1f0Ido/aGY2lXOesPKNXFfsae0
	v1asY6oZYH7s0dlnYXTnbIJyZ27XOJYjLr44AYAUkdB613fLNMXM4vFt
X-Gm-Gg: AZFdTZe7SACH2+4ziKQWMAaVninRLr1RPDc+mccRiQVOm9AJFqpm6LhF+9sYRiCmnHV
	+5haiWUGYqDxM9rBqXAQX3P3Pr3DyQi1TohV74nLxtFRgxIYh0Z84u9hGrmDphryq97yQH3PqkR
	YO85vlr/0c3u0dAzq6TgsmoCQ3E1Lz71KFoxJbJmTUaoNYnIAdqhdnIrP+klNh1IZ5dvZYIWpLB
	QX+5uXDoGz1+Oh+Sb9mE6SFcYQU7ZgUClPFWVgfv5NSpI7r/CpMUsf5K56J3StFRQ9wXlqdBEk1
	ZhB9XpQ4engVh1yjdgYwgPu75lcJufbNxYrmgsSE1O1PwinqgBO2hhmx+XG7ZlN9vz3Wy0ZDJKS
	1WNAAFipwBCzgTJwovXLm0BjdPxoxEnrlZhom6rv2wnCwC+puxepIeB7MBVQjcpCF1SF3SvaXXL
	q7YSUHpa7Qq5iyZfVIgIGpd8qqyEeFXFcog2Qj3fC/+zknWZ/1FnLtUiE8M+aql41mAdfPrS41I
	/6X9MncOclzG97lVzpH3ZS8UY9ZjG5FTIEa1slgDlRpAts5RnKIE9oapshYGRd20BLIJtgSscTl
	mjzC69QGETmb9iGLtos2zRXa0vQBwdkkblpWZUkFOlf8NabaideTTrJ47TryzOYRbV2WeYBQx/v
	i4V10ZWIz3GbbcjpHofIbnN8f3bV/9PC6OKzcB8aOmADT
X-Received: by 2002:a17:90b:3a4d:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b5e0693f13mr5037573a91.19.1796491347392;
        Sat, 05 Dec 2026 09:22:27 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:26 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
Date: Sun,  6 Dec 2026 01:21:41 +0800
Message-ID: <20261205172152.3142989-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092228_470123_6B9AA412 
X-CRM114-Status: GOOD (  14.32  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for RT3883, where the PDMA registers are at other offsets.

Add the TX ring registers to the pdma part of struct mtk_reg_map, next
to the RX ones, and use them instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 18 +++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  6 +++++-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index e4b703a79d..20f6566a84 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -98,6 +98,10 @@ static const struct mtk_reg_map mt7628_reg_map = {
 	.tx_irq_mask		= 0x0a28,
 	.tx_irq_status		= 0x0a20,
 	.pdma = {
+		.tx_ptr		= MT7628_TX_BASE_PTR0,
+		.tx_cnt_cfg	= MT7628_TX_MAX_CNT0,
+		.pctx_ptr	= MT7628_TX_CTX_IDX0,
+		.pdtx_ptr	= MT7628_TX_DTX_IDX0,
 		.rx_ptr		= 0x0900,
 		.rx_cnt_cfg	= 0x0904,
 		.pcrx_ptr	= 0x0908,
@@ -1709,7 +1713,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 
 		next_idx = NEXT_DESP_IDX(txd_to_idx(ring, txd, soc->tx.desc_size),
 					 ring->dma_size);
-		mtk_w32(eth, next_idx, MT7628_TX_CTX_IDX0);
+		mtk_w32(eth, next_idx, soc->reg_map->pdma.pctx_ptr);
 	}
 
 	return 0;
@@ -2083,7 +2087,7 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 
 		idx = txd_to_idx(ring, txd, soc->tx.desc_size);
 		mtk_w32(eth, NEXT_DESP_IDX(idx, ring->dma_size),
-			MT7628_TX_CTX_IDX0);
+			soc->reg_map->pdma.pctx_ptr);
 	}
 
 	spin_unlock(&eth->page_lock);
@@ -2527,7 +2531,7 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 	u32 cpu, dma;
 
 	cpu = ring->cpu_idx;
-	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
+	dma = mtk_r32(eth, eth->soc->reg_map->pdma.pdtx_ptr);
 	xdp_frame_bulk_init(&bq);
 
 	while ((cpu != dma) && budget) {
@@ -2750,10 +2754,10 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
 		ring->cpu_idx = 0;
-		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
-		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
-		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-		mtk_w32(eth, MT7628_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
+		mtk_w32(eth, ring->phys_pdma, soc->reg_map->pdma.tx_ptr);
+		mtk_w32(eth, ring_size, soc->reg_map->pdma.tx_cnt_cfg);
+		mtk_w32(eth, 0, soc->reg_map->pdma.pctx_ptr);
+		mtk_w32(eth, MTK_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23b..1291c324a8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -203,6 +203,7 @@
 #define MTK_RX_CFG_SDL_OFFSET	16
 
 /* PDMA Reset Index Register */
+#define MTK_PST_DTX_IDX0	BIT(0)
 #define MTK_PST_DRX_IDX0	BIT(16)
 #define MTK_PST_DRX_IDX_CFG(x)	(MTK_PST_DRX_IDX0 << (x))
 
@@ -621,7 +622,6 @@
 #define MT7628_TX_MAX_CNT0	(MT7628_PDMA_OFFSET + 0x04)
 #define MT7628_TX_CTX_IDX0	(MT7628_PDMA_OFFSET + 0x08)
 #define MT7628_TX_DTX_IDX0	(MT7628_PDMA_OFFSET + 0x0c)
-#define MT7628_PST_DTX_IDX0	BIT(0)
 
 #define MT7628_SDM_MAC_ADRL	(MT7628_SDM_OFFSET + 0x0c)
 #define MT7628_SDM_MAC_ADRH	(MT7628_SDM_OFFSET + 0x10)
@@ -1145,6 +1145,10 @@ struct mtk_reg_map {
 	u32	tx_irq_mask;
 	u32	tx_irq_status;
 	struct {
+		u32	tx_ptr;		/* tx base pointer */
+		u32	tx_cnt_cfg;	/* tx max count configuration */
+		u32	pctx_ptr;	/* tx cpu pointer */
+		u32	pdtx_ptr;	/* tx dma pointer */
 		u32	rx_ptr;		/* rx base pointer */
 		u32	rx_cnt_cfg;	/* rx max count configuration */
 		u32	pcrx_ptr;	/* rx cpu pointer */
-- 
2.53.0


