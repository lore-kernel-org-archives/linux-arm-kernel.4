Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB58606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACjao3aQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTMpPb0w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Hpr5XlhcgNtYuBnNESU8ljoa8DyUR3Bj3E44cSANLI=; b=ACjao3aQWUvFF/
	r9Iccr8Dv1csc/BC/UdpsLAoqf8e2fj8P7yqExs2e3p1PqxOdrJAq0WHMljvDp/EG6LC98kVBimhF
	DqOYySc5yvTMASsU37Nj3nDhFqeqHyEMJiGOFSrh+zo0INYS7ebjP8OKGwqMLbvoouc0LMxTrpCvB
	uAn744WhJfBwEXDrf+EvLkxDWkym1rwN+GNWtpq7QRdFizoWYRwb7GxWk5l1MSOHZQITKMEm1t5wR
	984JkhEspFGs/dT+qwfme1tVW82asKHqBhQ5KpPb+PAWmz0NL1NXAU9j0TXg9c/wt53ovmaW6jxez
	aaaO/a4odc4RUCS0xYwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeA4-0000000725r-3Vt1;
	Mon, 07 Dec 2026 19:14:08 +0000
Received: from mail-oi1-x22b.google.com ([2607:f8b0:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae9z-0000000721V-36sC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:14:04 +0000
Received: by mail-oi1-x22b.google.com with SMTP id 5614622812f47-51f2e9e6987so96742b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670843; x=1797275643; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Hpr5XlhcgNtYuBnNESU8ljoa8DyUR3Bj3E44cSANLI=;
        b=OTMpPb0wLrRv1Anb4bQbIlgMu8BLydCWxKqJoKO6bAVuQNcu3sotsSDs9iWYtRuu1g
         88rzG8Yk0IL2+LB6niz+IBHr0YNv2m1XyNo8ItNd5YiuY8V2//BiP936xElhSM+4vTjG
         WQCLrgV7ljGONOGhhdM4A3XiHVPNHk05QPxacIuIAvrQ9+0eGhE4ds8fLg8VyvQdM0rx
         2JE3nEj4ECeQJakW36cOXCEj4gyoiinkAAtVo6d96RSb9Z8U9FWW2yC7mOGkiHj/EyY1
         10UaXnRx6qPG8Wlgd/brxgRzbylajNM6w0riNy03EnFnZsAEWLxCw1xI1QxFFjNv1Tur
         hVnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670843; x=1797275643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Hpr5XlhcgNtYuBnNESU8ljoa8DyUR3Bj3E44cSANLI=;
        b=DkwirFkxklLbD2VGA+pFqSNkU43hDgz8DBG0zPes4GydJ719XACJ5ppR4xKfA6JUvN
         cbLvPKdfgT5Kx6ckR84JGv20M+OcS6guXFCFHuqZc5moryaClcDu/KAKkdn4IwBsFdIr
         JZnA2QVjD5TVDIFeXS64yGKmR9+mMEcOsPq6yuw0spouhvpq1L9J1lcPDRTOOSisBgzc
         YM20e8tnSqAi1ICe63pL2zSu7km/b4gfInVTBJoPIVNBLj2CSM+H5TF1mkItF1qfCMbP
         8vIhgJLvn4aJ4GTOqqz5t4scntClaKZilM12zQvHrOYJ6XAcEunCQC7LDKhJmm5raDBE
         G2bQ==
X-Forwarded-Encrypted: i=1; AL+hErGTuysdwunwB8QoXKsofJ7MLpuNuoUEJxTlDjcUfBN+IvrponVRvUC9gC5kqqweYjfmmdQS4AWnZa37Xgcwg3nF@lists.infradead.org
X-Gm-Message-State: APuU4Z8MppkpM9itxbbcQZ1G5RnwvAf69IPinNw8UISMq5LQrma7BQBF
	pV5gf3oGTOjRlY/J9gu9xbE8YJPsRPiB0XDJ3fiZt32QCqsQbCZs/o8B
X-Gm-Gg: AZFdTZeoUMozgW26RRUYrNWE1NjU981Z9Duba5Az336nPae2cC1Rnep7YaFpnXEpvN1
	/Z7cCoGxd+7HON/lcwYbs9JvtoCk07IhEkkwJ2n52ceCvR6jVNSplJHqCl1tdjmaNKZr34c9Z2B
	Vz5zYZZjC9Uf5lgeH62EObkyL5VaMN+X+oaoKX1/3L3gGrstbA/mSPtp+jw2mzgH2+m05U5RQmV
	6CYq9WilBWxg0NMCRmnYWizEhQwyNqKP3VHZc3LsADKLrh0w9eYi4Fi2PtAIdIe7eaOIkTVDnvk
	Qs9e29X6INWyAzDSEojnnirQCA9rzHyNZLoQlIk1FvXo0Q1wyvgTIIdtc9DAuLKf4H1tbEKw+fA
	mefyMkDeC0xPhvVryRphMtxR7L3fczLmtMAPdCjEIA1SAeeauvTWehoW9Fx50+a43PsgMpwqa+b
	bldGvCvVRPkusZXNuFbperVWbfM5reMwzASGpD/4/aMiWhC3DLxW4iTUh3k4WqxWdtybwp9kadG
	o0WSq9pO7iforI2i0i0MW2+CuWJNRgGDfLjyn1WtHPSpeZUJgdj3JCvr+JWSE7CuoX46e+a6gcT
	pJwmyLbY4kk5HPXLaEi5BHBP+tWSj3Omkw9Yo6HvtiFUZxmoMX+rtuRwJ3qP+G3qKnReIKwEdaR
	xbFvngn2+m5D5erhgFb5jqhqgRy32F2zf8zK1FGfHVMbyJkKUg+yBlcSEF1Us60iPRw40JEaPdh
	wyWcVoTu25t8zHchsnJAsgEPPsphZzAPEdqbNffJsaQQnrB9lbfILBrDI=
X-Received: by 2002:a05:6808:c123:b0:573:9bd:3ff8 with SMTP id 5614622812f47-57f7ac81099mr355495b6e.33.1796670842662;
        Mon, 07 Dec 2026 11:14:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:28 -0700
Subject: [PATCH net-next v5 4/6] net: stmmac: dwmac-sun8i: serialize
 receive control updates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-4-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_111403_811993_B2F1B271 
X-CRM114-Status: GOOD (  21.02  )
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

A link-up event can race with RX queue reconfiguration on sun8i. If
phylink reads RX_CTL1 before the queue stops RX DMA and writes its
pause settings afterward, it restores the old DMA enable bit. The
opposite ordering can lose the new pause thresholds. RX_CTL0 has the
same problem: starting or stopping the MAC for XDP reconfiguration can
overwrite a change to RX pause, or the flow-control callback can
restore a stale receiver enable bit.

Use the same per-MAC lock for all live read-modify-writes to RX_CTL0
and RX_CTL1. Rename irq_ctrl_lock to reg_lock to reflect its wider use.
Keep the TX and RX enable writes together when starting or stopping
the MAC. Reset and core initialization can still write RX_CTL1
directly before the live users run.

Fixes: 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when the RX FIFO fills")
Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h       |  6 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 81 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |  4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |  4 +-
 7 files changed, 52 insertions(+), 53 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index add63eea97fa..3ccd84fad2f9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -655,10 +655,8 @@ struct mac_device_info {
 	bool additional_32_addr;
 	bool additional_64_addr;
 
-	/* This spinlock protects read-modify-write of the interrupt
-	 * mask/enable registers.
-	 */
-	spinlock_t irq_ctrl_lock;
+	/* Serializes updates to shared MAC control registers. */
+	spinlock_t reg_lock;
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 0851cfb9cda0..5fac7284eb14 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -20,16 +20,12 @@
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
 #include <linux/regmap.h>
+#include <linux/spinlock.h>
 #include <linux/stmmac.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
 
-/* General notes on dwmac-sun8i:
- * Locking: no locking is necessary in this file because all necessary locking
- *		is done in the "stmmac files"
- */
-
 /* struct emac_variant - Describe dwmac-sun8i hardware variant
  * @syscon_field		reg_field for the syscon's gmac register
  * @soc_has_internal_phy:	Does the MAC embed an internal PHY
@@ -448,25 +444,28 @@ static void sun8i_dwmac_dma_stop_tx(struct stmmac_priv *priv,
 	writel(v, ioaddr + EMAC_TX_CTL1);
 }
 
-static void sun8i_dwmac_dma_start_rx(struct stmmac_priv *priv,
-				     void __iomem *ioaddr, u32 chan)
+static void sun8i_dwmac_update_rx_ctl1(struct mac_device_info *hw, u32 clear,
+				       u32 set)
 {
+	unsigned long flags;
 	u32 v;
 
-	v = readl(ioaddr + EMAC_RX_CTL1);
-	v |= EMAC_RX_DMA_START;
-	v |= EMAC_RX_DMA_EN;
-	writel(v, ioaddr + EMAC_RX_CTL1);
+	spin_lock_irqsave(&hw->reg_lock, flags);
+	v = readl(hw->pcsr + EMAC_RX_CTL1);
+	writel((v & ~clear) | set, hw->pcsr + EMAC_RX_CTL1);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
+}
+
+static void sun8i_dwmac_dma_start_rx(struct stmmac_priv *priv,
+				     void __iomem *ioaddr, u32 chan)
+{
+	sun8i_dwmac_update_rx_ctl1(priv->hw, 0, EMAC_RX_DMA_START | EMAC_RX_DMA_EN);
 }
 
 static void sun8i_dwmac_dma_stop_rx(struct stmmac_priv *priv,
 				    void __iomem *ioaddr, u32 chan)
 {
-	u32 v;
-
-	v = readl(ioaddr + EMAC_RX_CTL1);
-	v &= ~EMAC_RX_DMA_EN;
-	writel(v, ioaddr + EMAC_RX_CTL1);
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_DMA_EN, 0);
 }
 
 static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
@@ -545,24 +544,23 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
 					      void __iomem *ioaddr, int mode,
 					      u32 channel, int fifosz, u8 qmode)
 {
-	u32 v;
+	u32 threshold;
 
-	v = readl(ioaddr + EMAC_RX_CTL1);
 	if (mode == SF_DMA_MODE) {
-		v |= EMAC_RX_MD;
-	} else {
-		v &= ~EMAC_RX_MD;
-		v &= ~EMAC_RX_TH_MASK;
-		if (mode < 32)
-			v |= EMAC_RX_TH_32;
-		else if (mode < 64)
-			v |= EMAC_RX_TH_64;
-		else if (mode < 96)
-			v |= EMAC_RX_TH_96;
-		else if (mode < 128)
-			v |= EMAC_RX_TH_128;
+		sun8i_dwmac_update_rx_ctl1(priv->hw, 0, EMAC_RX_MD);
+		return;
 	}
-	writel(v, ioaddr + EMAC_RX_CTL1);
+
+	if (mode < 32 || mode >= 128)
+		threshold = EMAC_RX_TH_32;
+	else if (mode < 64)
+		threshold = EMAC_RX_TH_64;
+	else if (mode < 96)
+		threshold = EMAC_RX_TH_96;
+	else
+		threshold = EMAC_RX_TH_128;
+
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_MD | EMAC_RX_TH_MASK, threshold);
 }
 
 static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
@@ -660,8 +658,10 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 t, r;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	t = readl(ioaddr + EMAC_TX_CTL0);
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
@@ -673,6 +673,7 @@ static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 	}
 	writel(t, ioaddr + EMAC_TX_CTL0);
 	writel(r, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 /* Set MAC address at slot reg_n
@@ -762,25 +763,25 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
 				  unsigned int pause_time, u8 tx_cnt)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 v;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	v = readl(ioaddr + EMAC_RX_CTL0);
 	if (fc & FLOW_RX)
 		v |= EMAC_RX_FLOW_CTL_EN;
 	else
 		v &= ~EMAC_RX_FLOW_CTL_EN;
 	writel(v, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 
-	v = readl(ioaddr + EMAC_RX_CTL1);
-	v &= ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
-	       EMAC_RX_FLOW_CTL_TH_DEACT);
+	v = 0;
 	if (fc & FLOW_TX)
-		v |= EMAC_RX_FIFO_FLOW_CTL |
-		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
-				EMAC_RX_FLOW_CTL_TH_2K) |
-		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
-				EMAC_RX_FLOW_CTL_TH_4K);
-	writel(v, ioaddr + EMAC_RX_CTL1);
+		v = EMAC_RX_FIFO_FLOW_CTL |
+		    FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
+		    FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);
+	sun8i_dwmac_update_rx_ctl1(hw, EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
+				   EMAC_RX_FLOW_CTL_TH_DEACT, v);
 
 	v = readl(ioaddr + EMAC_TX_FLOW_CTL);
 	v &= ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
index 66337cfd9824..78eada27ef97 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
@@ -70,11 +70,11 @@ static void dwmac1000_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) | disable;
 	value &= ~enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static int dwmac1000_rx_ipc_enable(struct mac_device_info *hw)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
index efbe2ec4c213..8a30856b3a79 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
@@ -71,11 +71,11 @@ static void dwmac4_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) & ~disable;
 	value |= enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static void dwmac4_update_caps(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 88804321dd0c..21c01b59e589 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -36,11 +36,11 @@ static void dwxgmac2_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) & ~disable;
 	value |= enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static void dwxgmac2_update_caps(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..df7ce8051ff5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -341,7 +341,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 		needs_setup = false;
 	}
 
-	spin_lock_init(&mac->irq_ctrl_lock);
+	spin_lock_init(&mac->reg_lock);
 
 	/* Fallback to generic HW */
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
index b6b5ef7c8fc4..8b1ad7e1445d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
@@ -73,7 +73,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&priv->hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&priv->hw->reg_lock, flags);
 	value = readl(ioaddr + reg->int_en_reg);
 
 	if (pmac_enable) {
@@ -88,7 +88,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
 	}
 
 	writel(value, ioaddr + reg->int_en_reg);
-	spin_unlock_irqrestore(&priv->hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&priv->hw->reg_lock, flags);
 }
 
 static void stmmac_fpe_send_mpacket(struct ethtool_mmsv *mmsv,

-- 
2.53.0


