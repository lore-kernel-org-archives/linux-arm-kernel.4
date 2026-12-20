Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FDE606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vD68eH+P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6+PKFvU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=; b=vD68eH+PjtAYo7
	icfirm/hFLu+z/zyE1gM4xLcf5zbZsTVMOOxfuwD8XxmRPlRYBQ79L7ME7jdFRdjbkUNyJVBr4g0H
	xQLwtH3U6L57oJqQEcF/AkNL0sD5Trit5VyaA7hz8Ei+Ztf1X5Bd4JDoC0xrLkk/uSy8PM33WXERG
	j3o+2GRZ8s5+0pzoxg6govie0G740eNYhNK7+/cp5PN7qBjc3QFnsmmBr6x9nzERxAd7LUmAmX1FF
	eJYt23SbiJYNCmD+KjXBKOWMOAC+UEhN13zfmeOC4BBv/3RkdnGshg8dJy8Ah2/8CU5r68wivZ2vG
	irtMZIrgqDHwo5bFcXNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78t-00000005dYo-1hIf;
	Sun, 20 Dec 2026 02:59:23 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78l-00000005dWT-0Z6r
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:16 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-866530caba5so350775a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735554; x=1798340354; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
        b=z6+PKFvUXAeVIzrNFkCv5avCgbTSPB4PrYDSkWEW5NeU0DYFo9Evvcf7lZtR7bk331
         yL8DXYcIHnfFGS/RnRsukkIT+em2qtcGl1e+ZA2+g00vETFhxWFc/9u6HsCZVsE5OQBQ
         0ZqdxPQ2S3aIE8W9m5OIscH83UY8aP83aEVRCPY4Fz4qQD88ytdmZyFfv5gj5XRH8Xna
         OG7R/u5oQDQ9YoEYUiwyV+WWK2esRRPMxt/z3cKLmbnQVdHlIy9wFkf8PiELaxpFnmfj
         ldOiCxI3NCvk/SnMKMHPUXtvZNgt6kQ3AabwMyekHTtIc+LyONO2o7MaOigwkDeZ7faF
         puww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735554; x=1798340354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
        b=T/fv7Xcjwu88QkjVCexT3PX1o7s87wDVlJJqkUbh4sjyUngpZp7PcmzuvYxy2hQmfH
         N7Fv+V1iFVozyNhtqdDb17JL7LPEJSGQpQbdUyWnc672NqDdNviaTqKcCdR9xZ9GWsPY
         06CMPmSDVpbTMd+mtHS7XqB3ACLK+vURtnXC+xna9g684PVbn8ZSWZIAW/6WaU5ipZUB
         rLaUFevW1P6LTlHPV91Syj9vUhC8ZGoNSqNUE5wFG8szepN2vQeHykj45zhj2IuTj8nk
         hEokAilHw0RtADuKIYsY472ce9j9DMTuODaUXXH6Xln2sDSuwD9Tf2U/rakZGntiSCbA
         AHrw==
X-Forwarded-Encrypted: i=1; AL+hErElthqPAk/qlyJg/0LuWF1Lc0FirBBTGf7mg8gyEQF3uqwg1UfUyO23G5Xn3KVvWCZPAv0iti00XqH0I0S33Nkh@lists.infradead.org
X-Gm-Message-State: AB4q+uFdSPAMXzcW7gfQMPhx2a3qaYXJJRwubSZBn2Q/dugdBbz+r7Sp
	La93AxCISJeP7UL+BRhLdRuA8dnNKwNzy50sipHEYS6M2n7Jlmy71wnS
X-Gm-Gg: AZFdTZdckalzk2HhC6t8GJ0kTeOh23nxOhBjOOPduRMi1Necg0IZYWBef44a1SkhwZ/
	is8Y8sXzXpEcOvcNRPtKZs7wvblWtYkpWMulN+ymh0p3HPfRnmX39z+SVl+AVM189JCCWufKh8o
	jFvlm/FqAXPuVIeP917UzZPU6tOU4zgvrG6UhCrUdlb57kiJaiXjZk1KqW9IE6lwQ8mn7/FrAcP
	yOrkKks/pNeXAyzDAkg5xDOMjPvXnYO+GU9EWnDKsq0A9D2Ly3xHixCatlh2IgoCJ75v9manmcJ
	SpwReN5dQS5weF7LbLKV/wGBSkDKXflI8mg4ewUt33yPA30OO6/cYCa5XxF46ESD8K4qBC2v0Ko
	OJ5Vub+Oo3HuO1AHSoyB0fwEhkY6NTngS0PqJS6Jk3YDzh70foOb8g9kld2wcU/fWaKu82Ki8Nu
	FDk6288q+fGx5OAzqo/EcaQVDQmqn9qbE4hmdoqPmAnclRHbRycBZQKPFUF+52GuS8/i3cdvOE+
	ydWuyMAxlCDabE4/QtTAG6n77+xTb1g8FflNGd+zkkSGituWUllJBxL+P0ApTch37N3NDLA5I6f
	fDd2YiTVy3SGsoIB1OwqY9ias6R/jX0MQun+zGZGFXSX/Ov38381xE724dt6C/w4cgL7HNfh3RO
	8DfU9iJ06y5pF8EHtGp1ls3j1JwMCmSzQ6Rh0Q9igcpykbTmYlLzrecbfAiQyRxjfHCygiI+f+B
	EIlddZ5jnaS4Osu9dQpYmQunKsQe4e08jssWxfabGG/lfT3JvwqH5zhAf8Wnw4VegCq1bV4FpyC
	bY=
X-Received: by 2002:a05:6830:230f:b0:866:3709:c57 with SMTP id 46e09a7af769-8664e53584dmr2245991a34.4.1797735554394;
        Sat, 19 Dec 2026 18:59:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:00 -0700
Subject: [PATCH net-next v7 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_185915_237208_1D9E44AC 
X-CRM114-Status: GOOD (  16.52  )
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

Attaching or detaching an XDP program during link-up can undo the
negotiated RX pause setting. The XDP path stops and restarts the MAC
without stopping phylink. If set_mac() reads RX_CTL0 before flow_ctrl()
updates the pause bit and writes it back afterwards, the old setting
survives even after the MAC is re-enabled.

Serialize the RX_CTL0 updates with the per-MAC spinlock. Keep the
TX and RX enable writes together and rename irq_ctrl_lock to reg_lock
to reflect its wider use.

Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h         |  6 ++----
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 12 +++++++-----
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c    |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c  |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.c           |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c     |  4 ++--
 7 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index cc59293fae40..443f45b1a925 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -653,10 +653,8 @@ struct mac_device_info {
 	bool additional_32_addr;
 	bool additional_64_addr;
 
-	/* This spinlock protects read-modify-write of the interrupt
-	 * mask/enable registers.
-	 */
-	spinlock_t irq_ctrl_lock;
+	/* Protects interrupt enables and sun8i RX/TX control RMWs. */
+	spinlock_t reg_lock;
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 26e49841a446..f01cbf56a537 100644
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
@@ -666,8 +662,10 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 t, r;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	t = readl(ioaddr + EMAC_TX_CTL0);
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
@@ -679,6 +677,7 @@ static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 	}
 	writel(t, ioaddr + EMAC_TX_CTL0);
 	writel(r, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 /* Set MAC address at slot reg_n
@@ -771,14 +770,17 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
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
 
 	v = readl(ioaddr + EMAC_TX_FLOW_CTL);
 	v &= ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
index 1630f1072e55..96bbbf9abff0 100644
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
index 263d6da15c00..c4bda9efe5df 100644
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
index e0d7c444e11b..72f0d8b69aed 100644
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


