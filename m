Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3AB606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wy21x7wb;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YbkgK+II
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jd1t3N4EfiItT6agSwXg8IP6xhtnKsz+yb58CVR2bsk=; b=wy21x7wb94FDb7
	zNbH2MFD5gSwnD5W6AD/3Vs/rP4JDf9fwPvHtsKIoYgkeNPUpc07bTKYCrme24WGDnOdCp0ffdGDU
	aW2A2/PlKv69eAHOr9kkNrKb+Y/33k2kGKCEOvfiOZ/YoyOZh1EQx2V496mPnF+hrhqq1weLy1woG
	c/Zm8zoB8Fb7QNgu6CV7bYcmLJFPtrKGssji+mg4/Fp6NQWwHz25OCDgs9WRQ9XlYLnle51KpnlnA
	hZ6VQ3fUf6nZcTCTdyhabYjoWnIevBy8srRzwP1sQQDsTZ5JxM4UzZrtSy75oEp39zLtBj4zLJ8KT
	f/Wtqwcp9wT449zadpKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9SC-0000000GWtU-2vk3;
	Thu, 17 Dec 2026 11:15:20 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9S4-0000000GWp4-05Xj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:15:13 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f3f8e00920so3270655ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506111; x=1798110911; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jd1t3N4EfiItT6agSwXg8IP6xhtnKsz+yb58CVR2bsk=;
        b=YbkgK+IIWDQEA7DzduTw0aS8JS0XAUOcPqRUBtIr+ngg8wHXfBX7KAYvZKwsqmFPl2
         Yvort1IbtX8odjD6cJs6cyGpJLw124uNfIvZWP2QgQ50yTeQhgsl8QxQ4/r3nvpKwH5A
         y8Eb0Ie120EcNYhKU5aXbJqPpDYKHarhwSbdC6HUyyNxCC61sjRWzog1c22U/baxXm3m
         aHY22a88W8oYV2sFzS3cLuFNYNinJqpCXh6DWt2OMRx/nsFaVHivowkK1N1qr7lPUBVT
         ZKZXvYoOKUau6eOhx/7AxYV9ejxGUir3nIM1ZFQg9M6j61/F1Yxl03dWelmmh7bP2NE5
         QBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506111; x=1798110911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jd1t3N4EfiItT6agSwXg8IP6xhtnKsz+yb58CVR2bsk=;
        b=i943RcRrv8OjW3msEOSrGWVCX4PFGRhnjAKk75iuNb0zexRhDge8cjEYHeHsmvnfKE
         SpTeeBp7WAgspN+E2SqeJnvarpcpdI6kZ85D5ja5kt6CzttKAItM09zuRNGkw434k7PM
         fu9KQEf6JL+rkHc8/FRKrSMtwCQlIJ/C1XvjC7d1oLHwefZE14ISwEjrPfYsFYsE877X
         CFzHbbpa2zfSVm059cvyMF2k0JeyMUjPhJrMbrCn2bKrpYIWz7vj1LF0ND6nTk9zlTGm
         mEj8q9jz04zJrnzAEZ7iraXSu+naj5RyvUMlbo5WFJ/32mfiqiTG0Gc+v1qQazceX96W
         yG2g==
X-Forwarded-Encrypted: i=1; AL+hErG/uVuInGbVPDHJl5QlwQ162lSGUEXejFGgEU0CzOWnTdeWQUiYEKrAyxRnUNxU/X5sjr+tv1z80Id8/6+ozUpd@lists.infradead.org
X-Gm-Message-State: AB4q+uH34JtvQ0LysXgWsPMSt459FrH1vlxegoGOWA3nReBDm5gi6J6T
	+eYqkBiQ4nNt8Qy8z9QUkaIuYflo7pMU8yRyhDB3C3PbHicUitnOxF4LWxXTyNgcNIM1HVEnFs6
	Vz61oW/EQ
X-Gm-Gg: AZFdTZcz6GtrvXmweKCkre0NrJpRDUizj9wpkyzUm9jLJXjy5LnZh/Aix3T+zVPV3Sk
	1nzRReUK3OK7z74y6JYZkwysidwO+rAGbposwFqmn5sniZDR5fo5XM21YbslJK4cI8AweHxfHut
	UP8m5HPq9TFxYtKGz9uMvG48QH1m+HGI0zjQ/hAdg2oiJj58/t7rgFw622CeuGv6rBeclqZGg2c
	gdbGIS3WqdFsRYbUozSbnfN3agjcZf1EPFGm9AmkOOXpJWX3PB/J0OztJTECuQgrURxYDXKsS84
	elQjU/1YsyVSuw7jvYeCdpyFk205PgBF2IGaOdIp0xA2m/WRqhbUByFP9cc09Q/m47zN+MXwIM3
	rUskSPG5vCbjIOIoF8zigCRkF545/e2LZar25AaaYih3iCD5wvFnL7lXlf/LIvMwsNboa5gbfct
	cwq3qoHGrW7FeOfA6dPseiirrhG9OPDAo2sTrIIh1Tnzthk6s6OOlfDr/6TQ5j3GI5QRx0uvlnH
	2TZndLxrl5TB69Ko1tI/Ub7Q2VuD5GOBW2oh3caVrSlAwTlPBIpvJG0um5363Ov09+Xzxxe8otu
	5qaIZzPlvZ4SbH23PGvT2Wea9kcxffNrH28jwv8ZeEzuK5buQDmsy3x+Po0gJJPplzn3keRxZhJ
	EfYk8yMoENUqqrAXuZsYczROeX60L6sl06I4hwlb5
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id d9443c01a7336-2f548691da0mr10932295ad.0.1797506110798;
        Thu, 17 Dec 2026 03:15:10 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:09 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Thu, 17 Dec 2026 18:14:54 +0700
Message-ID: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
References: <cover.1797505982.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031512_090084_C06491DB 
X-CRM114-Status: GOOD (  31.01  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Delivering external timestamp events on XGMAC needs the timestamp
interrupt. But with that interrupt enabled and ptp4l transmitting, the
interrupt fires continuously. On a Terasic DE25-Nano, a CPU stalled for
about 20 seconds and the TX watchdog reset the adapter.

This is because a TX timestamp waiting in the MAC holds the interrupt
asserted until it is read. The TX path reads it only when the packet
completes, and the interrupt handler does not read it at all.

Make the XGMAC interrupt handler read a waiting TX timestamp and hold
it for the TX path. The TX path takes the held timestamps in the order
the MAC captured them, and reads the MAC itself only when none is held.
The TX path's read of the status register can also clear the interrupt
status for a snapshot, so the TX path reports snapshots too.

AMD's xgbe driver, for the same Synopsys IP, also reads the TX
timestamp in its interrupt handler.

While an external timestamp channel is on, this changes how every
XGMAC collects TX timestamps, including on dwmac-tegra. It was tested
on Agilex 5 and on another DWXGMAC2 board.

Tested-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- When the queue of held TX timestamps is full, drop the new one
  instead of the oldest, as the MAC does (netdev Sashiko review). This
  is the only change in behaviour, so Zxyan Zhu's Tested-by from v1 is
  kept.
- Reworded the two comments on ts_status_lock to say what it covers.
- The message says the change applies only while an external timestamp
  channel is on.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com/
---
 drivers/net/ethernet/stmicro/stmmac/common.h  | 10 ++++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 54 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |  4 +-
 5 files changed, 63 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..ca66248b2e41 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -12,6 +12,7 @@
 #define __COMMON_H__
 
 #include <linux/etherdevice.h>
+#include <linux/kfifo.h>
 #include <linux/netdevice.h>
 #include <linux/stmmac.h>
 #include <linux/phy.h>
@@ -624,6 +625,9 @@ struct mii_regs {
 	u32 clk_csr_mask;
 };
 
+/* XGMAC: TX timestamps held for the TX path, as many as the MAC's FIFO holds */
+#define STMMAC_XGMAC_TX_TS_NUM	16
+
 struct mac_device_info {
 	const struct stmmac_ops *mac;
 	const struct stmmac_desc_ops *desc;
@@ -657,6 +661,12 @@ struct mac_device_info {
 	 * mask/enable registers.
 	 */
 	spinlock_t irq_ctrl_lock;
+
+	/* XGMAC: serialises the interrupt handler's and the TX path's reads of
+	 * the timestamp status register, and protects tx_ts.
+	 */
+	spinlock_t ts_status_lock;
+	DECLARE_KFIFO(tx_ts, u64, STMMAC_XGMAC_TX_TS_NUM);
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d24878edb3c3..e34be83f68ab 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -20,6 +20,7 @@ static void dwxgmac2_core_init(struct mac_device_info *hw,
 			       struct net_device *dev)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 tx, rx;
 
 	tx = readl(ioaddr + XGMAC_TX_CONFIG);
@@ -28,6 +29,11 @@ static void dwxgmac2_core_init(struct mac_device_info *hw,
 	writel(tx | XGMAC_CORE_INIT_TX, ioaddr + XGMAC_TX_CONFIG);
 	writel(rx | XGMAC_CORE_INIT_RX, ioaddr + XGMAC_RX_CONFIG);
 	writel(XGMAC_INT_DEFAULT_EN, ioaddr + XGMAC_INT_EN);
+
+	/* The packets of the TX timestamps that are still held are gone */
+	spin_lock_irqsave(&hw->ts_status_lock, flags);
+	kfifo_reset(&hw->tx_ts);
+	spin_unlock_irqrestore(&hw->ts_status_lock, flags);
 }
 
 static void dwxgmac2_irq_modify(struct mac_device_info *hw, u32 disable,
@@ -1164,6 +1170,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+/* The interrupt handler and the TX path read the timestamp status register
+ * here, with ts_status_lock held. smtg_crosststamp() polls the register
+ * without the lock, but only while no external timestamp channel is on, when
+ * this function does not read the snapshots.
+ */
 static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
@@ -1175,6 +1186,17 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 
 	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
 
+	/* A waiting TX timestamp holds the interrupt asserted until it is read:
+	 * read it and keep it for the TX path.
+	 */
+	if (status & XGMAC_TXTSC) {
+		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
+		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+
+		/* If the queue is full, drop the new one, as the MAC does */
+		kfifo_put(&hw->tx_ts, ts);
+	}
+
 	/* Without an external timestamp channel, the snapshots in the FIFO
 	 * belong to a cross-timestamp.
 	 */
@@ -1209,6 +1231,7 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 {
 	void __iomem *ioaddr = priv->hw->pcsr;
+	unsigned long flags;
 
 	if (!(readl(ioaddr + XGMAC_INT_STATUS) & XGMAC_INT_TSIS))
 		return;
@@ -1217,21 +1240,38 @@ void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 	 * is also set while it is disabled, for example by a TX timestamp,
 	 * which the TX path then reads.
 	 */
+	spin_lock_irqsave(&priv->hw->ts_status_lock, flags);
 	if (readl(ioaddr + XGMAC_INT_EN) & XGMAC_TSIE)
 		dwxgmac2_timestamp_status(priv);
+	spin_unlock_irqrestore(&priv->hw->ts_status_lock, flags);
 }
 
-static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
+/* Take the oldest TX timestamp. Read the MAC only when none is held, to keep
+ * them in the order they were captured.
+ */
+static bool dwxgmac2_take_tx_timestamp(struct stmmac_priv *priv, u64 *ts)
 {
-	void __iomem *ioaddr = hw->pcsr;
-	u32 value;
+	struct mac_device_info *hw = priv->hw;
+	unsigned long flags;
+	bool found;
+
+	spin_lock_irqsave(&hw->ts_status_lock, flags);
+	if (kfifo_is_empty(&hw->tx_ts))
+		dwxgmac2_timestamp_status(priv);
+	found = kfifo_get(&hw->tx_ts, ts);
+	spin_unlock_irqrestore(&hw->ts_status_lock, flags);
+
+	return found;
+}
+
+static int dwxgmac2_get_mac_tx_timestamp(struct stmmac_priv *priv, u64 *ts)
+{
+	bool found;
 
-	if (readl_poll_timeout_atomic(ioaddr + XGMAC_TIMESTAMP_STATUS,
-				      value, value & XGMAC_TXTSC, 100, 10000))
+	if (read_poll_timeout_atomic(dwxgmac2_take_tx_timestamp, found, found,
+				     100, 10000, false, priv, ts))
 		return -EBUSY;
 
-	*ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
-	*ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 5f62f9645bea..c0560109c90a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -342,6 +342,8 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 	}
 
 	spin_lock_init(&mac->irq_ctrl_lock);
+	spin_lock_init(&mac->ts_status_lock);
+	INIT_KFIFO(mac->tx_ts);
 
 	/* Fallback to generic HW */
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index febf03bae18a..4ab35774b383 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -400,7 +400,7 @@ struct stmmac_ops {
 	int (*rss_configure)(struct mac_device_info *hw,
 			     struct stmmac_rss *cfg, u32 num_rxq);
 	/* TX Timestamp */
-	int (*get_mac_tx_timestamp)(struct mac_device_info *hw, u64 *ts);
+	int (*get_mac_tx_timestamp)(struct stmmac_priv *priv, u64 *ts);
 	/* Source Address Insertion / Replacement */
 	void (*sarc_configure)(void __iomem *ioaddr, int val);
 	/* Filtering */
@@ -486,7 +486,7 @@ struct stmmac_ops {
 #define stmmac_rss_configure(__priv, __args...) \
 	stmmac_do_callback(__priv, mac, rss_configure, __args)
 #define stmmac_get_mac_tx_timestamp(__priv, __args...) \
-	stmmac_do_callback(__priv, mac, get_mac_tx_timestamp, __args)
+	stmmac_do_callback(__priv, mac, get_mac_tx_timestamp, __priv, __args)
 #define stmmac_sarc_configure(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, sarc_configure, __args)
 #define stmmac_config_l3_filter(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..ca3dc9f360ca 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -548,7 +548,7 @@ static void stmmac_get_tx_hwtstamp(struct stmmac_priv *priv,
 	if (stmmac_get_tx_timestamp_status(priv, p)) {
 		stmmac_get_timestamp(priv, p, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
@@ -2740,7 +2740,7 @@ static u64 stmmac_xsk_fill_timestamp(void *_priv)
 	if (stmmac_get_tx_timestamp_status(priv, desc)) {
 		stmmac_get_timestamp(priv, desc, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
-- 
2.56.1


