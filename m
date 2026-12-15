Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D84606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQ9i3cJx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXnuZL4M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DJgkPB3B3Qr1V028wWpvVq//1gQGrx55KoyEIipQH+4=; b=ZQ9i3cJxbhDQBb
	566OdBljujCIKa2v9TeuP+DRfi4XmwRnx04PtsEk7hTD0KVmEvkMl/HCwk7Z63XHhk933G9BxI6Fn
	C49h5LK1QBzabw1FZJJt/WOYoZJZ56Ar28f/23SF+n18xeNMIJ0/zxyHiG7AONXq0+OLn8MbFSCyk
	TorGvbcLk97GpB+BnAKH9eCu6tpQZpTxvGYN342AlIcuriHMjRBdwXwfvxJRbmxjYN+VPPHJInEZW
	TOEaH616eyLkAYU08SLBVoII9CKXxDE9MGTXRzSAFQRG4wmce7TsoRt3qblg6ONcDoU3Y66iXJg99
	FtmhD+IRN1bOY11kOR+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpX-0000000BPyA-022W;
	Tue, 15 Dec 2026 19:04:55 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpK-0000000BPtD-2pF7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:44 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-71c590bc244so527123eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361481; x=1797966281; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DJgkPB3B3Qr1V028wWpvVq//1gQGrx55KoyEIipQH+4=;
        b=ZXnuZL4MNrgQVg1tgxLFKoRPb7aogZGn7dR88MEDeuppBT1lo4l1WJuSThduZnbQaG
         6XLNuMCe6TamXbsZmwqs+BJ6VBMOY4O7wwZhEWc/z0ssyXhOuPGRSJLooKcdIMPaxaKt
         ZApBM88uWiMMN4TnOT6y1AXj2fRlkwZx0MRbZr1kbUZDaO9vAwmoJpTcW1xnM53RNV8/
         btGfNZxtbZOWWDoNfLMLMQwGM2GBccVYciCd5yYGQybEvvdrnCr39GNajHhRi4P+I9Fx
         qb/oJzTMZ++Em2xr+HFBxJ4J+1uZwdE2i3WPHFQ+vRhX1t2EgwePm0Hv6YGGAL601Jz7
         KQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361481; x=1797966281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJgkPB3B3Qr1V028wWpvVq//1gQGrx55KoyEIipQH+4=;
        b=OV9NTzJoA6ppoLM4vCXPQPsbXupEQubYWMGWK3pugeLApCfk2aN8Sb0LkEylaZAtsb
         k+cFzI5egFodRUTuXUEJKtXuslgp58W6W13gj/uXjd/pXX1nuzGNKcWbmFoTBNTNuxUW
         /YgghdN5VLsM0Djzck5cvLvuUVIkZLcJTUjZ9P6qx17Mko+1uJDdqa4UJ9cE5JmT4eyD
         PFAy6j6AYG2SWOO7ZRpwavqQmlOg1VdEgSIlGXL9DiAr/g26QxKnvVsGncgSibym7WLu
         Ms1SmsrFrYTF2dUR97GudsxiPpluoEQAYYulGX1Eg3AEU16QlmtrO9AUYl3o3+aeRmOJ
         cwGQ==
X-Forwarded-Encrypted: i=1; AL+hErH3WxIlI24pNnM8s5UO1ujf6gGffDvB2HAVrAprm8Sc+b/klhOdeZiXVqL6dT2atrUQvHRqUnhc0BqfltbTM53k@lists.infradead.org
X-Gm-Message-State: AB4q+uGcCq3b/b079WDngMKOqAT7l5IUUWE9+18wE1IKKzadIYYvJ+5s
	aJ09Ml+dcsSS+Yobe0qi79dIHh471RVGx/prmS3QYEKFLWR85/FSIt4C
X-Gm-Gg: AZFdTZcj3H8EkTfnAOlEt4JAkPsUwkRxK5k5ApyUK4tJJ2nh1705b1xX7v8e4gN69mz
	1qRo2fdiFVVgPAK4a6REyCHzuHpNpHTq1IFxPvHYNr8YNqy0R3Zpge3+ph8KJodsY+uwf1r1OLh
	u7A8snGg/iXltCuQGVrIZ0zfOG9CCULHeV+rgNJt5XqdSwhiocLNddvwXNaDJWZJyckC9/nlRbN
	x9LK2l813JzqgPck1s18LbH1PWnDQgBs1iDv1SfR5q1LSbuQLtPifyZ6CJu5UaRnGvex3dKUzaw
	sK3T4YQdXDimQFN0UfdYatRNnCBZ4MGNdqcGAYYFjB9N1UhFI4iEPsvHdIvNM7vgG3/Mf9Cfqgs
	GE6zV4CTGtIaTJBHUfNMdFoJmNsNZLfZpSe+ma7giucL4tQoyhKTHSc9GZ5KpnIQXRnTFjJrOB6
	DaUEtdONicl9xZTc/cpOEhXpuAuv+chH40qO46bJPrz/WTm1xs9LU7yCmJp5qFhX3FOQquf+Qmk
	bDlbM0X3GPpsU930ilZx+zNsFaHwO2TsT/ia3dVPbqeZ96LKxMwtVFc43F2KzVfZTKf4xBRGXKB
	Onfd5XZ+1G033YKTHrvGc8nB1pTM+zm7eDBbx3y9p5cw/MHW2poKK2/Pbr8hRGHhkAPOD6RG1r6
	84p7MMsa2ChffGGXeDEsc6YsfiCCEBeW0gOCrz3InLFt1xFCChCPr9qilto19GAwHKscG+myEll
	MK60f9xASrqksG9giE7fQlr2UrafIBQVK5j1BlC5tUxDBhwMyM0Ow5HSssd2D1jTYpJrE83awFP
	NnmBw/dI5wBuk9AZqBGjWDKbA==
X-Received: by 2002:a4a:d1ea:0:b0:71b:df4:1b35 with SMTP id 006d021491bc7-71f671c3d28mr17232eaf.49.1797361481360;
        Tue, 15 Dec 2026 11:04:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:32 -0700
Subject: [PATCH net-next v6 4/7] net: stmmac: pass the MAC context to
 set_mac()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-4-784f50f01fcb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_110442_735828_8CF224D8 
X-CRM114-Status: GOOD (  17.56  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 95d272e87524..add63eea97fa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -676,13 +676,13 @@ void stmmac_set_mac_addr(void __iomem *ioaddr, const u8 addr[6],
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
index c5b65b76abd0..6ca028400395 100644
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
index d458bb177bba..0afbd893e010 100644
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
index 6849b58ba2f8..7ee5a25e36ba 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -318,7 +318,7 @@ struct stmmac_ops {
 	/* Change the interrupt enable setting. Enable takes precedence. */
 	void (*irq_modify)(struct mac_device_info *hw, u32 disable, u32 enable);
 	/* Enable the MAC RX/TX */
-	void (*set_mac)(void __iomem *ioaddr, bool enable);
+	void (*set_mac)(struct mac_device_info *hw, bool enable);
 	/* Enable and verify that the IPC module is supported */
 	int (*rx_ipc)(struct mac_device_info *hw);
 	/* Enable RX Queues */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index fbd7890ceecf..66de29f9d590 100644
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
 
@@ -3806,7 +3806,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Set the HW DMA mode and the COE */
 	stmmac_dma_operation_mode(priv);
@@ -4312,7 +4312,7 @@ static int __stmmac_open(struct net_device *dev,
 	stmmac_release_ptp(priv);
 ptp_error:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	return ret;
 }
@@ -7370,7 +7370,7 @@ void stmmac_xdp_release(struct net_device *dev)
 	free_dma_desc_resources(priv, &priv->dma_conf);
 
 	/* Disable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 
 	/* set trans_start so we don't get spurious
 	 * watchdogs during reset
@@ -7444,7 +7444,7 @@ int stmmac_xdp_open(struct net_device *dev)
 	}
 
 	/* Enable the MAC Rx/Tx */
-	stmmac_mac_set(priv, priv->ioaddr, true);
+	stmmac_mac_set(priv, priv->hw, true);
 
 	/* Start Rx & Tx DMA Channels */
 	stmmac_start_all_dma(priv);
@@ -8521,7 +8521,7 @@ int stmmac_suspend(struct device *dev)
 		stmmac_pmt(priv, priv->hw, priv->wolopts);
 		priv->irq_wake = 1;
 	} else {
-		stmmac_mac_set(priv, priv->ioaddr, false);
+		stmmac_mac_set(priv, priv->hw, false);
 		pinctrl_pm_select_sleep_state(priv->device);
 	}
 
@@ -8685,7 +8685,7 @@ int stmmac_resume(struct device *dev)
 
 error_stop_dma:
 	stmmac_stop_all_dma(priv);
-	stmmac_mac_set(priv, priv->ioaddr, false);
+	stmmac_mac_set(priv, priv->hw, false);
 error_unlock:
 	stmmac_legacy_serdes_power_down(priv);
 	mutex_unlock(&priv->lock);

-- 
2.53.0


