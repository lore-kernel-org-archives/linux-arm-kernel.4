Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55E1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3iK8ZNMy;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WsgE+giS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r5KjB+p52d6hGevjKxYoztZ7zloiDQzsaaXzh8vv8bM=; b=3iK8ZNMy6wS/hK
	bEMiu1h1ZvtH9vErJPzYt6/pMBomKhSaamQ36JP19sMZ6alCl/K5+7eaTNxZqnGlH6GSL5mOuJZDP
	lSxwXwu+z/xcYdBPISj87GqJq7AYg7n9u3j8Unj3pH4QkC7ovQxHyIo4LCt0Ytb9mPsel9zHuqd6o
	/U2ArLawNgPMIThypypO1tFS4EBLMTuJICYC1QorXVwogdkbMOwFj5ao/rJNNmNsa8qWyfbuHguuf
	dXxxMAlKWV6wkVS3gv8YVqXUtCe/3SpugxaScPDkECDPWoFYkwzOW4XNeq3KpR/Jk61RAICvcvmOI
	sND21HUiA972YrKF58Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxF2-00000009RVO-2VaW;
	Tue, 08 Dec 2026 15:36:32 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEy-00000009RSY-3rr6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:36:30 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so568374b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744188; x=1797348988; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5KjB+p52d6hGevjKxYoztZ7zloiDQzsaaXzh8vv8bM=;
        b=WsgE+giS2D76aELMAip63CxxKGMCiR262TnsHKXvBcwdgEo98op6F8JIUfa0rZymKo
         FVFvz6w1whjjMSwGw3AxaarrKG8giRjcUJjReBp2f1TlsN45LM+CqGk4PiTKfNI9wOW2
         z1Z/IV72o8kLOxoZWn6vaD8/SY+gt3IiYJM3Aez5d59ULboaGSJXGHoZxmnQxtQ6EvTQ
         v/Lc1Lu32bvL8Sb1BDiCQQbG4CK5cSL4TS0CHQiyZGDqjquc5eW7/niqFKtgigqVE4Dw
         3ZRCkAqAtKhmcRaBaSEvVVU3L4Vo3OWvKxc57UOtakOAhiD3LNUIltr6hrYQ4OBMfu3K
         f9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744188; x=1797348988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5KjB+p52d6hGevjKxYoztZ7zloiDQzsaaXzh8vv8bM=;
        b=jA0uNxirTUUhP8pFsCWzbpCGXCImfMpH3wDBNghH5j232689IjmElZe0QBg+zg+4y0
         /WaFLniYPfX75EkUYP/YBhqibyb/ADT0dzlovZRxjuI1ZbAV86vugXRITKDPcYQC5Hvz
         TlHTTVF0nHWkwtIerGLeHt4KBLS/6f83FUNGHgj+nNw1l02SHTs0IwCIDrKpqN1XHF7e
         mSLEYO/MYQPGDSzFubEn2k53JNHvgaywMw5E0ru/XEgZ0coVPlHEi6+wIfksGrq5nq2n
         DJpa+tAh385n8IdNXub62mGP1siqJ8yfhsSpN6qY23GoznbxtRJIDZGhWY2BX+tsosTg
         5xjQ==
X-Forwarded-Encrypted: i=1; AL+hErG4owChZqQYCPTKE9C8w3emt4q2KI3m6trb/aUUbUWCJAHFyFSTTTMMm85443+PLJ903Tn8xNAjPkoz0+EgS3RN@lists.infradead.org
X-Gm-Message-State: APuU4Z+aD9+7basGH9IbK9G0hTmNFwavAjhz4uUetEsNuOgXjnDRP1+J
	lv25JT1i65k5rzV43vX97PrD9NF9hG+OAQnXomcbzde1awRM62E2OO4/GPsUoaD2oA==
X-Gm-Gg: AZFdTZfq13cY3tadqKv6RokWBf1AkJfqTKxnQiaIpXHBfteyVjeiBGgHBShnmzetBV8
	uZcaT1ZTPyQOnwdmKBin+jgwZk2qJ4UcGdmaETNZRbwUdTuI2KV2ulVWkJZR7wGi2HPlxKIXRA0
	wtI42shVGbshvhbDzboFT+Y9ndemUwFo/uTOmzpSYYObidkd0alQm4/RofWqzU6oDqxfz1hxCDa
	LAC8qB6y4XQIFoPZ7IiOw/8MmnznfHKJAnYUfObW4yncPDNCdoAJBYLSWi+ULDtp0cjxS4PETOP
	LH//ZQr5YOrAyVIDDLzXbazRpPZLzB6mbPKWwQcFYtR1q8rH0zirIg3AuufDT7RbUVw3KpnGYT/
	lRHqge2my3LJ+7m252Vs7Gl06RboUiFjLtKKPtbhkqs7mOm40fxn7xYUdNorJRIEt22aM8YGRRt
	SwWEX+S0y+SXTgrqmVbaf3060M3fbqxh9car6FEcnHW/FjZtc7LZxq7mHq7vfpYzf7yRwQCw4Gw
	7p4R4jKbrGYvjuf6M6IYj/VDE1uIm+GvnmyYw9ClbS8xWwe+U0jY75op2zXx4NyMLLePQgrfwnQ
	nWUM7S08i31xh4iZvE2zhjnSC1f4xvfL5IVKG+e0rH3ZKBsLjXIgRuOBjgnmraNAw3ZxDjlapnM
	tCCDu6vcd10RvYrph+oI=
X-Received: by 2002:a05:6a00:22d1:b0:8dc:7ad2:b91e with SMTP id d2e1a72fcca58-8de2cd40a36mr12103756b3a.20.1796744187890;
        Tue, 08 Dec 2026 07:36:27 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:27 -0800 (PST)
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
Subject: [PATCH net-next 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Tue,  8 Dec 2026 22:36:11 +0700
Message-ID: <be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
References: <cover.1796744156.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_073628_973803_1EE1AC84 
X-CRM114-Status: GOOD (  26.02  )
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

This changes how every XGMAC collects TX timestamps, including on
dwmac-tegra. It was tested on Agilex 5 only.

Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h  | 10 ++++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 55 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |  4 +-
 5 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..d77628c690a4 100644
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
+	/* XGMAC: serialises the reads of the timestamp status register, and
+	 * protects tx_ts.
+	 */
+	spinlock_t ts_status_lock;
+	DECLARE_KFIFO(tx_ts, u64, STMMAC_XGMAC_TX_TS_NUM);
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 08aead998941..d5bdc6637656 100644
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
@@ -1159,6 +1165,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+/* A read of the timestamp status register clears the timestamp interrupt
+ * status, so the interrupt handler and the TX path both read it here, with
+ * ts_status_lock held. smtg_crosststamp() reads it only while the interrupt is
+ * disabled.
+ */
 static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
@@ -1170,6 +1181,18 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 
 	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
 
+	/* A waiting TX timestamp holds the interrupt asserted until it is read:
+	 * read it and keep it for the TX path.
+	 */
+	if (status & XGMAC_TXTSC) {
+		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
+		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+
+		if (kfifo_is_full(&hw->tx_ts))
+			kfifo_skip(&hw->tx_ts);
+		kfifo_put(&hw->tx_ts, ts);
+	}
+
 	/* Without an external timestamp channel, the snapshots in the FIFO
 	 * belong to a cross-timestamp.
 	 */
@@ -1204,6 +1227,7 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 {
 	void __iomem *ioaddr = priv->hw->pcsr;
+	unsigned long flags;
 
 	if (!(readl(ioaddr + XGMAC_INT_STATUS) & XGMAC_INT_TSIS))
 		return;
@@ -1212,21 +1236,38 @@ void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 	 * read clears the interrupt status, which the dwmac-socfpga
 	 * cross-timestamp polls.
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
index 15a3fa41879c..e483959ffda0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -549,7 +549,7 @@ static void stmmac_get_tx_hwtstamp(struct stmmac_priv *priv,
 	if (stmmac_get_tx_timestamp_status(priv, p)) {
 		stmmac_get_timestamp(priv, p, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
@@ -2741,7 +2741,7 @@ static u64 stmmac_xsk_fill_timestamp(void *_priv)
 	if (stmmac_get_tx_timestamp_status(priv, desc)) {
 		stmmac_get_timestamp(priv, desc, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
-- 
2.56.1


