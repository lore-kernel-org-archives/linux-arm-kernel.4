Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E281E606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvJGiI/T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoygy/SH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vo3uyBqJjc5eNHJ/bynpCCWBcGMRAfm6i17Bz27krlg=; b=pvJGiI/TkyWe/0
	0XMUPjXwUmjHxQPhdsTMWptuMVO6/T3kRSaOLO374fqfUQrNtXcf8NSRrptuTqjhshayn/FbXuxA7
	kdt1MiwtNP0qy6Ax42FR8VUNOhTDpzpi/nW2+Uw6s4njZRcxs4mu3uXOT8bt4VQ3EE+Pk4MmuFOgi
	5Fs1cSRXTxqoOpnVmV6sHtgyI19h+dAccL0DHx6X7dFi8qATZewdLrW2o40dMgsVDaAQjKjFQnvte
	jOpkTmBzfhDFlkr7d75IKqVQ73GhLvYYaSpBUXR+ihAE5qIRP1r/IXtkbqNd4WyAZMSd7Wv6gueku
	Yzel2zT10weENoVyYNZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78s-00000005dYb-4ATZ;
	Sun, 20 Dec 2026 02:59:23 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78k-00000005dVq-0FZj
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:15 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8654b652497so2044508a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735553; x=1798340353; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vo3uyBqJjc5eNHJ/bynpCCWBcGMRAfm6i17Bz27krlg=;
        b=eoygy/SHIgYHc0VYMRvU3z5OVOytJVYHzKeT9lxr/2EdXvfGxKJnAn1ZrrRjpFGSmg
         p+dJq2iouNW296lQzi+JEo+1hxsSeSRhTG/YOkRlIhUgEnbYKlET/H8a+9xuoISv911l
         7XBC+Bf31xNxz0WtXlMWqGeZg6ygRu6O00/yf95PzG3k9Jlv9W+HzqqpWXYNpB1/O7rk
         mQFUfiaUKQIgWFFZXw4pbGDFxUqOmd4Q4AtqPS18KUlb2VfinJOBirCQic50oNlPzURQ
         3Y7Uty5NJJnTHu6c4VRTItUQtZY3/ejRx0wVe7UkisAopvOcKDaKWRp85R7Fm0XkWY8m
         SI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735553; x=1798340353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo3uyBqJjc5eNHJ/bynpCCWBcGMRAfm6i17Bz27krlg=;
        b=vvS53aKJrdW3ndoSacVmqJnSgtoEDj5qJRSZljpcpLfmYBTyBAr7LqfrN1dF2qw6TW
         4Xm2LrjwZSrfz+UrIgX+8tJJoRy54pUuYU7Z/EDMCC66OBx0W00YPBhPJhyWH+sOn7f/
         tZoyGdJaz6bW7c2Q9YRYwhuhy5bqDF2YPGs5fjWBBYrkyWHiNjiB7Ms/bSaOraJ3s6xV
         r31U4Jy4H+Tnffc/8a8Ughnmo89hPsOwU7ZEQ4ydvqw0275/dzHwtufvqJrm6+yOulsY
         kqxdFi8a2GOjiRVFvRN9obmpXC1YkW8MYSJH7V56QhQjMQ6sf4yiJDYaUKDMq4H5lFB9
         CLcQ==
X-Forwarded-Encrypted: i=1; AL+hErE1JkM4bUZKas1gT8V6PkvJT512AjeaI2a5bQxgdz8NffSv+YWQwyc2bJXdiTMYjeXk+XsiMzyEkQkqeBjgykMC@lists.infradead.org
X-Gm-Message-State: AB4q+uFzNEXfPbDC0ur+0sySpy28p36kuFueSPDSIQ1CwBot69ZmjK4Q
	TvAivlE51xDIbo6LM6kGU7MEkpQ8XKO7WV2ZdB2s/hzmWMobG0Uuj7vg
X-Gm-Gg: AZFdTZcxC67nIUUAKIVtgVE3qoU758ADcVaxVplu+Boq+Xg4m421UU+7LE5F8yhBHkO
	8EHOp0SsEwXvyL7YFGt/WaMgURgzMA99AwG6OMn6/rBsB2SKAIBkuPXWhTnsI7duZ8D99B4KKOL
	iKnR1U1nS5Sxr1Uw+B+75u6v3ENsTSLrDu/Auu9iTuZsxGMdx6XSBe6MEuJP6ty2Z+KtlO+R7jh
	f5vOh7uxwMngTqObwOTfg7xIdqGmeImbHSnj68cyVBa90/orsvVFBcTkYkL3EXWl6vZv1zgMfNI
	OUy8FnuZAnYNM8SN5MuZCaEEdMmRBRx40ittTMu/PltJcNMapA9KROJ+g/Shjl4L5/04uBMf5eR
	gv3/E1QtKLCAR7pgZhaqyJe5QhM3Qxk2H9Q6ILZ2Nuo20TUV3ueR0kI7H0J72xvyTKeEAk5JNrw
	bp/RF4o2RTgkfEWOJlKq88wYyWuCbBexDuZnfKWUCZUnw2Lu1LQ8+52b4KIGf58K0BauqLvMYWs
	t5MwjpADAINGjS38PLnKWZ+vm1jiKYJ00wvI9LKZlmJHoacrqP5/pHXgbnKxrll+9TTZ1IhvL+w
	bDcQ+OmfsOsj3reuZeUwCVei0FQfiPyW0hNcG5pjlo6ESn60/bVbv9sdOB3wjRsenxDTMp78mlU
	giHvpofPQ4MeSsB3kOSQYW8UJYj+HVV/vpQqasI7BmnGqItu8CHUJ1iWIFKe7knji7cT6GT/TDB
	F27F/l6KXQuvFXgoV50QG9LIzL4DlZBD7irDNsyeMpQDyrY0pGTpAmtQPvVeMiAyIzUWIP6RAKz
	LoGtMvhJ5yqyHrCqWGXiMSx
X-Received: by 2002:a05:6820:1509:b0:72b:f555:bab2 with SMTP id 006d021491bc7-72ebce4b173mr2296041eaf.4.1797735552962;
        Sat, 19 Dec 2026 18:59:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:59 -0700
Subject: [PATCH net-next v7 4/7] net: stmmac: pass the MAC context to
 set_mac()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-4-7caa457267d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_185914_153665_C935BEFD 
X-CRM114-Status: GOOD (  16.65  )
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

On sun8i, starting and stopping the MAC changes the same receive
control register as the phylink flow-control callback. The set_mac()
callback gets only an MMIO address, so it cannot use the per-MAC lock
to serialize their register updates.

Pass the MAC context to set_mac() as for irq_modify(). Each backend
gets the same register base from hw->pcsr.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h        |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c   |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c    |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c     |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  3 ++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h          |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c   | 16 ++++++++--------
 7 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..cc59293fae40 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -674,13 +674,13 @@ void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 			 unsigned int high, unsigned int low);
 void stmmac_get_mac_addr(void __iomem *ioaddr, unsigned char *addr,
 			 unsigned int high, unsigned int low);
-void stmmac_set_mac(void __iomem *ioaddr, bool enable);
+void stmmac_set_mac(struct mac_device_info *hw, bool enable);
 
 void stmmac_dwmac4_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 				unsigned int high, unsigned int low);
 void stmmac_dwmac4_get_mac_addr(void __iomem *ioaddr, unsigned char *addr,
 				unsigned int high, unsigned int low);
-void stmmac_dwmac4_set_mac(void __iomem *ioaddr, bool enable);
+void stmmac_dwmac4_set_mac(struct mac_device_info *hw, bool enable);
 
 void dwmac_dma_flush_tx_fifo(void __iomem *ioaddr);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index bb20caa8ed17..26e49841a446 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -663,8 +663,9 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
 }
 
-static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
+static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 t, r;
 
 	t = readl(ioaddr + EMAC_TX_CTL0);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
index 02aa1a3dd1e2..8563ac77bcc2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
@@ -215,8 +215,9 @@ void stmmac_dwmac4_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 }
 
 /* Enable disable MAC RX/TX */
-void stmmac_dwmac4_set_mac(void __iomem *ioaddr, bool enable)
+void stmmac_dwmac4_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 value = readl(ioaddr + GMAC_CONFIG);
 	u32 old_val = value;
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c b/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
index a0383f9486c2..7d957fae6820 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c
@@ -264,8 +264,9 @@ void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
 EXPORT_SYMBOL_GPL(stmmac_set_mac_addr);
 
 /* Enable disable MAC RX/TX */
-void stmmac_set_mac(void __iomem *ioaddr, bool enable)
+void stmmac_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 old_val, value;
 
 	old_val = readl(ioaddr + MAC_CTRL_REG);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 43d9df4fcf78..e0d7c444e11b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -49,8 +49,9 @@ static void dwxgmac2_update_caps(struct stmmac_priv *priv)
 		priv->hw->link.caps &= ~(MAC_10 | MAC_100);
 }
 
-static void dwxgmac2_set_mac(void __iomem *ioaddr, bool enable)
+static void dwxgmac2_set_mac(struct mac_device_info *hw, bool enable)
 {
+	void __iomem *ioaddr = hw->pcsr;
 	u32 tx = readl(ioaddr + XGMAC_TX_CONFIG);
 	u32 rx = readl(ioaddr + XGMAC_RX_CONFIG);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index f9a3494236a7..bae4ea8f637a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -320,7 +320,7 @@ struct stmmac_ops {
 	/* Change the interrupt enable setting. Enable takes precedence. */
 	void (*irq_modify)(struct mac_device_info *hw, u32 disable, u32 enable);
 	/* Enable the MAC RX/TX */
-	void (*set_mac)(void __iomem *ioaddr, bool enable);
+	void (*set_mac)(struct mac_device_info *hw, bool enable);
 	/* Enable and verify that the IPC module is supported */
 	int (*rx_ipc)(struct mac_device_info *hw);
 	/* Override the descriptor format's RX status decoder if needed */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7efead8d9ec8..d36b0fae8025 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1090,7 +1090,7 @@ static void stmmac_mac_link_down(struct phylink_config *config,
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
 
@@ -1190,7 +1190,7 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 				   phy_modes(interface), speed, ERR_PTR(ret));
 	}
 
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, true);
 
@@ -3804,7 +3804,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Set the HW DMA mode and the COE */
 	stmmac_dma_operation_mode(priv);
@@ -4309,7 +4309,7 @@ static int __stmmac_open(struct net_device *dev,
 	stmmac_release_ptp(priv);
 ptp_error:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	return ret;
 }
@@ -7382,7 +7382,7 @@ void stmmac_xdp_release(struct net_device *dev)
 	free_dma_desc_resources(priv, &priv->dma_conf);
 
 	/* Disable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	/* set trans_start so we don't get spurious
 	 * watchdogs during reset
@@ -7456,7 +7456,7 @@ int stmmac_xdp_open(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Start Rx & Tx DMA Channels */
 	stmmac_start_all_dma(priv);
@@ -8532,7 +8532,7 @@ int stmmac_suspend(struct device *dev)
 		stmmac_pmt(priv, priv->hw, priv->wolopts);
 		priv->irq_wake = 1;
 	} else {
-		stmmac_mac_set(priv, priv->ioaddr, false);
+		stmmac_mac_set(priv, priv->hw, false);
 		pinctrl_pm_select_sleep_state(priv->device);
 	}
 
@@ -8693,7 +8693,7 @@ int stmmac_resume(struct device *dev)
 
 error_stop_dma:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 error_unlock:
 	stmmac_legacy_serdes_power_down(priv);
 	mutex_unlock(&priv->lock);

-- 
2.53.0


