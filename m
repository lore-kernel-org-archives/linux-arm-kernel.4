Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB7D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rGPEvfG2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyCsHZd3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AIMAPBB6XilCqOWukilgNulB3Z0bCiA7ERrbgq1GkXg=; b=rGPEvfG2uj/1ZQ
	yQ71P4lrzM/80B29SOaQBNbzMwlOHRk7XX5jh4cxHjrMBUtaskQN+m8E2BIV0oNe2dkVO0mJBr+P+
	126DEDa6uH5kSGeeSvyYX2EbKYCF/L4QFczCHoOduRsPY6vf25FBM75LacQUwC+9a1umdqqtQbyKV
	XPSqUlYJPs/GMVNupd0z8Qcu4uVyqSR+SCwT7sGxH21dV4Bbz3YGyIROwY68kJAvRvnhawXIBAjLX
	sGxQeb15EQkE1B3FMSsMd1iyGd4nOM+R6x3T3ydB4hcwspK/xJnyG9CTklZqvohbztFEd7Anegwkf
	UvMy51uTueom1BcSfhZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpX-0000000BPya-0mEm;
	Tue, 15 Dec 2026 19:04:55 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpL-0000000BPtn-2027
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:46 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-865be8e64d5so578330a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361483; x=1797966283; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIMAPBB6XilCqOWukilgNulB3Z0bCiA7ERrbgq1GkXg=;
        b=iyCsHZd3TWXH+/PAujXNClF23P3OekCWRbdEiScGnrPF8rwcHGsZd+mnRfTYOJhgDN
         VT3ULLC9uwEqkrnjmObZEPIBHvjiWzEfXrIunynhYZ9FMi8AgaE6fz8UDPaWK43xIsoO
         uo7tHVVD9L3q/usjTyv7E+H/5wXb5zpcUAQSRhjUphU3yVBMF2WWLu9A5lt9kARxNcQJ
         i/uxcwGm2CPGoLVGufky+CqBEoMdvQfIG8+l7ELxJIi6JPpEftCEmkgsuS+oTWfL4iMA
         0MxdMnrr0cHeTq4ID1KXyqLQoorBG14A7iqY23FsPOvxd7hbMmkls8rym9Tn15AnEcUd
         UYhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361483; x=1797966283;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIMAPBB6XilCqOWukilgNulB3Z0bCiA7ERrbgq1GkXg=;
        b=eARsW9KUVxeMDm84LgQq6kEU2ZsiWDBTv9w0SyMkIHoCxxdf/N/cv37S2Y4A31PVDJ
         hxWM4Rry0snj4AMYcJ4znOQW2keEI+soqfzh0n7uDG0f4kvoxrNo6wS+nbU5uHCAGrs6
         5lRy1Mduf49k7RbjkMVk7KfHmtiZpB04+PhI2IApE7c8KjHYqNLZdaJ8rxDZvis7eLxL
         iuXpyupI8E0wPGdce8cCspadcgiV8wynL9fzNoaeq/n4axvKCemxsZftQ30B4z5tYQEc
         8KC6+ZOrURehhcf+5w3EDd6PjFlN9dCvcbKFjfDDa5E5jKy4Y6hwE4+WRIGcnhIFaBzE
         tmBQ==
X-Forwarded-Encrypted: i=1; AL+hErFbL30wDN2Ljwg8dVDyusVucjU94Xl5sjiFVWNTDflZ6/ugqjLlECEOqKp3EVnOIoTQ4UCOd8pe7c3ssfQueRG0@lists.infradead.org
X-Gm-Message-State: AB4q+uG0uR21uOXhY3v/gNUm1KmhKrq06yglS6SW729Y0kj0zrTYjaT8
	7aP/qvOAWBCblwy7F0LLrNghdYxG62Nb8EwTAf0n77l8Gov7VLv1DVx7
X-Gm-Gg: AZFdTZfgRCU1WREJ3LvRDoeBLH3t1T02Mc8KxrvZekbsE//+3wBPMZCWr1hhsftRt44
	9Xjip2kJ8YDEkpoBS/EcMcmmEP3EIfQKAGWrRcPND8VhW64ByoPktiiREhSKUitiT6REIeuR7DO
	nQWQBqenGcUPzlBqscf2CVgdnPWVvg2lq0bFOuhliUUWjXFhQISIZjdAxTCh8hMa53nYJmCk0TW
	qqltjeM0Vv92Weo9Dq9hGtPuEOhpOMsu27T1C9uHtl9ew9woGD2leMXL4tJCPvCMdcKhTgxu4F5
	rzgcd+TMYxjRX094vAGrtqOoPDUUrNqEuO3WKolhFJjrk/HpXEOzZD6fAcpTqVz55ZXqJZBvMvz
	rfU08HOS3B6yQsFFdGb45VCspvtCMYwwTIRPT3MxrspfoqAK/WIT6TmSyh8rhuGFdhPm3ecpwqj
	WdNvYHOR1dexZNLtcC/89oydGO/pBPNzwUoynJjrWojP+eb2zZ77zSsGspLhtwerLn0nn4C9Woq
	p3spYu2TKeXUBWuY+/L86fXrKh/7dTnziYtWgLtZGgJSmyu0+tksKNHJHp//fhje60abi1Da9dM
	hIivNuFAUZhvXN4kuzh6U/DpGWRhP1JAr+QPIZUoc10GcBxK6GOMbWSp/XNah15Kt9jSR2wMSYT
	OBsSRQsMRsPE9Jw5ulEJMEmI6FEnlmeuyBnH7Tm8bS8/V8u0QkcOal2+Nd2i14hTH3ewrzyFffU
	vqOG0B9RsNnWsK1J8nyhGMcgR344fIKsm0Wylssn2M7rovYquvRohbRf31Rwr0DJ/fMtwm0XlLb
	9r8FdxIwE20iLdUu6ZDBlBvgw==
X-Received: by 2002:a05:6830:3911:b0:822:b35a:a2c3 with SMTP id 46e09a7af769-86619588d87mr298438a34.3.1797361482712;
        Tue, 15 Dec 2026 11:04:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:33 -0700
Subject: [PATCH net-next v6 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_110443_539769_5DBE5E19 
X-CRM114-Status: GOOD (  17.36  )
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
index 6ca028400395..deb83bc0fff6 100644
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
@@ -768,14 +767,17 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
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
index 0afbd893e010..5dacf0bb8fed 100644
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


