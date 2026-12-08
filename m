Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7AE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1UuPu+8b;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A/KBvPKi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Un/hpryocP8yIKma9AK5vXFZmpUlPOhhzgf6kCqmP+A=; b=1UuPu+8bktl4G1
	693iozY5u+feUPslrDGHclI3+K1h6U6Bn++Atb1ZiQJNwirWoeHVvFwctZJ0RiSXLWLxpdqdsZuyX
	Y6PtTOHKmlB03qAVWnlg9C8AC3QRpbmt7GD08X1CJRq2bkemvO+A+kZ9W/TzvjaYt9eO0XtC1LKts
	hM9r6quvSoJWVVvg3LWfBT3ymV68Y9TcParMfCZDnfjbScG8axO+NLVHw3CTWh85U6ZTt2ubBHjLH
	mC7054B+aq2OMWm6bzFkwrOkfsWseKBJKLTEJqBRYH5aZOmn0yqgk5buEg1l+jZU1y6ZN+GLUsoEu
	rxaoUfUEJiZ6irVRebXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEw-00000009RRW-1PiU;
	Tue, 08 Dec 2026 15:36:26 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEt-00000009RPm-32kw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:36:25 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so568315b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744183; x=1797348983; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Un/hpryocP8yIKma9AK5vXFZmpUlPOhhzgf6kCqmP+A=;
        b=A/KBvPKinWsr4iDoXTcr533ai7AJUbNxXSIqrjMFdQ0S56xb2TsN2nvk5cQ3rSb2cg
         YL7mmQePTh2xoiFKn+DVxVVnTNq8mPmn/7qqo9lrMN9bvk6QGTmVNstVtPdCrVvAxE+/
         xhhYjrXMT3oAh5RZKRt+Ycd1vzjc4Z7nWrRUaMxtjXuZOoy+ZgqDe/y/C5OLPSwhqXID
         nJhqFM0XmpJxwFMf6/LWo+0OvluX0gk94JBYw447sEEnWcy+LH8Qs2tTytJgxeVzoEag
         ntGTNQSVcddNFcgr/uVNjMfFaWX048tQP6Rhc+tyZHRmAE9igFpsbbl6DRFJVsvwfq6Y
         GGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744183; x=1797348983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Un/hpryocP8yIKma9AK5vXFZmpUlPOhhzgf6kCqmP+A=;
        b=HZhW3O1X1pwieQJ8puRhEXibf9gq5Ix2tIay/Eux7GH1EYtQBIYPoy1l0yUAPPkkTy
         F0E8sgix+40A3fjU6915C9oKP5Z2xGO7FhYBZWJohHmbfOUb9uCDnW0q4ZBXU91QzJIL
         F2b1m8CXh+crP3F37slpR33G/6aL3a7+0AzpvCNHwZWlAwgvvilYUOPEPtT7qfgwWzUm
         w3UorxL/ourM1py8ReTD2gAoR/3HQOrnPczAXRzP9LeMuC0/GzZKHVlXgkfpUpVONtgG
         lbKU+Bbk8dj/bVkOau15qZoS2bKQ8B79qnW6wUsEUCkXMqZSO4B4O30ktbR2GT7MFW+q
         vCiQ==
X-Forwarded-Encrypted: i=1; AL+hErFwJI8Jn5EerdsXvJHyLsQ795uEcK3eHQpiPQ+tAkzADkfG3fDiYuAnUFNHOmbqPY4XDFRtmIY9+VLkAOEWUT9t@lists.infradead.org
X-Gm-Message-State: APuU4Z9RbOu3zls7sfSc+jJRlRzhVzVWBXp+HO0TNS9KaT6kH3boaqJz
	e8pb2cFGpJc9U6gz9sjt1YkJo3u3D+Y0QwQ3CtzfBEKgsOFWut2vgKsc3RPZypoFPQ==
X-Gm-Gg: AZFdTZdZn4BFO9o2acnxLqRSun1AcjvL1kWkms2PwGD41w6iWCOR0RWd45M1KBsURhH
	7BRxwzgON0MbgSRLNup1KgRkzNi5Hn0iEcfn1dTrcnRDcFSekwjjaIJfSKQyYcLNbYQUydD2Twl
	ZX67qzcoUfnuzPMwQpMwZzeDO6AUv8tTgiv1ZqpIrcIUrwZyKUgSpq7hyEdCyLOlF9/RMIYWZws
	qfGeK936O2bmSZYTDMO4rm3e6q66X7uZSI9/AzyE8ePadBQji8EyJHVAxb9cniD6RbPfLtEBrsv
	+BMOptZiRsRpzjI9eUmYmrfUba7e3Df1tPaWH6tqlGjaQnmavQHD1AIrMIiGSQPrp5A43Nat9Qf
	Nvk8KmK1LgIie0bng4FzB6HmIFTGlqKRQf4FMI4Ej/a2i1t3CmD4WgcbH+eQqXl5DFsrvkq6HJ7
	cWUirzakRJwcJcmvWRUeXW2v0MgcbXzGs9945vazaei1s7r2y5StcTMA/E0ktO966cEItfSFEfF
	LyKXnm8OnGwOPu+KkrHQQcUkVb+WOHyGVUCkq8Qw8hfXvyiYrc1UnLYw7/1ia5fis9Qe44Xnoof
	HMWVYBhXuvlu2uugW5tpQ9ScqakdyopG/FNbm725nPu7ss55m9XvwHUn0pubQDgSfO9cmmPGed8
	CF5uhxH/UK3sUXlshQs0=
X-Received: by 2002:a05:6a00:e0c:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8de2def14e8mr12543911b3a.35.1796744182805;
        Tue, 08 Dec 2026 07:36:22 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:22 -0800 (PST)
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
Subject: [PATCH net-next 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Tue,  8 Dec 2026 22:36:10 +0700
Message-ID: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
References: <cover.1796744156.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_073623_778764_E8EBF5F4 
X-CRM114-Status: GOOD (  22.67  )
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

From: Zxyan Zhu <zxyan0222@gmail.com>

On an XGMAC core, external timestamp events can never be reported, even
when the timestamp interrupt is enabled.

XGMAC uses the GMAC4 timestamp interrupt handler, which reads the
timestamp status register at the GMAC4 address, 0xb20. On XGMAC that
register is at 0xd20.

Give XGMAC its own timestamp operations, as dwmac1000 has, with an
interrupt handler that reads the XGMAC register.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: TSIE not enabled by default; handle only when TSIS is set and TSIE
 is enabled; status read moved to a helper shared with the TX path]
Co-developed-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 58 +++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  1 +
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c | 12 ++++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |  2 +
 5 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..08aead998941 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -8,6 +8,7 @@
 #include <linux/bitrev.h>
 #include <linux/crc32.h>
 #include <linux/iopoll.h>
+#include <linux/ptp_clock_kernel.h>
 #include "stmmac.h"
 #include "stmmac_fpe.h"
 #include "stmmac_ptp.h"
@@ -1158,6 +1159,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
+{
+	struct mac_device_info *hw = priv->hw;
+	void __iomem *ioaddr = hw->pcsr;
+	u32 status, num_snapshot, acr, i;
+	struct ptp_clock_event event;
+	unsigned long flags;
+	u64 ts;
+
+	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
+
+	/* Without an external timestamp channel, the snapshots in the FIFO
+	 * belong to a cross-timestamp.
+	 */
+	if (!(priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) ||
+	    !priv->ptp_clock)
+		return;
+
+	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, status);
+	if (!num_snapshot)
+		return;
+
+	acr = readl(priv->ptpaddr + PTP_ACR);
+	/* stmmac_enable() sets the flag before it writes the channel to
+	 * PTP_ACR, so it is possible that no channel is selected.
+	 */
+	if (!FIELD_GET(PTP_ACR_MASK, acr))
+		return;
+
+	event.type = PTP_CLOCK_EXTTS;
+	event.index = ilog2(FIELD_GET(PTP_ACR_MASK, acr));
+
+	for (i = 0; i < num_snapshot; i++) {
+		read_lock_irqsave(&priv->ptp_lock, flags);
+		stmmac_get_ptptime(priv, priv->ptpaddr, &ts);
+		read_unlock_irqrestore(&priv->ptp_lock, flags);
+
+		event.timestamp = ts;
+		ptp_clock_event(priv->ptp_clock, &event);
+	}
+}
+
+void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
+{
+	void __iomem *ioaddr = priv->hw->pcsr;
+
+	if (!(readl(ioaddr + XGMAC_INT_STATUS) & XGMAC_INT_TSIS))
+		return;
+
+	/* Read the status only while the timestamp interrupt is enabled. The
+	 * read clears the interrupt status, which the dwmac-socfpga
+	 * cross-timestamp polls.
+	 */
+	if (readl(ioaddr + XGMAC_INT_EN) & XGMAC_TSIE)
+		dwxgmac2_timestamp_status(priv);
+}
+
 static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
 {
 	void __iomem *ioaddr = hw->pcsr;
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..5f62f9645bea 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -258,7 +258,7 @@ static const struct stmmac_hwif_entry {
 		.dma = &dwxgmac210_dma_ops,
 		.mac = &dwxgmac210_ops,
 		.vlan = &dwxgmac210_vlan_ops,
-		.hwtimestamp = &stmmac_ptp,
+		.hwtimestamp = &dwxgmac2_ptp,
 		.ptp = &stmmac_ptp_clock_ops,
 		.mode = NULL,
 		.tc = &dwmac510_tc_ops,
@@ -280,7 +280,7 @@ static const struct stmmac_hwif_entry {
 		.dma = &dwxgmac210_dma_ops,
 		.mac = &dwxlgmac2_ops,
 		.vlan = &dwxlgmac2_vlan_ops,
-		.hwtimestamp = &stmmac_ptp,
+		.hwtimestamp = &dwxgmac2_ptp,
 		.ptp = &stmmac_ptp_clock_ops,
 		.mode = NULL,
 		.tc = &dwmac510_tc_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f918..febf03bae18a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -678,6 +678,7 @@ extern const struct stmmac_desc_ops ndesc_ops;
 
 extern const struct stmmac_hwtimestamp stmmac_ptp;
 extern const struct stmmac_hwtimestamp dwmac1000_ptp;
+extern const struct stmmac_hwtimestamp dwxgmac2_ptp;
 
 extern const struct stmmac_mode_ops ring_mode_ops;
 extern const struct stmmac_mode_ops chain_mode_ops;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c
index 870c740b4a50..ea9ee27d363a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c
@@ -270,6 +270,18 @@ const struct stmmac_hwtimestamp stmmac_ptp = {
 	.hwtstamp_correct_latency = hwtstamp_correct_latency,
 };
 
+const struct stmmac_hwtimestamp dwxgmac2_ptp = {
+	.config_hw_tstamping = config_hw_tstamping,
+	.init_systime = init_systime,
+	.config_sub_second_increment = config_sub_second_increment,
+	.config_addend = config_addend,
+	.adjust_systime = adjust_systime,
+	.get_systime = get_systime,
+	.get_ptptime = get_ptptime,
+	.timestamp_interrupt = dwxgmac2_timestamp_interrupt,
+	.hwtstamp_correct_latency = hwtstamp_correct_latency,
+};
+
 const struct stmmac_hwtimestamp dwmac1000_ptp = {
 	.config_hw_tstamping = config_hw_tstamping,
 	.init_systime = init_systime,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h
index 3fe0e3a80e80..f33b142f1682 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h
@@ -104,6 +104,8 @@ int dwmac1000_ptp_enable(struct ptp_clock_info *ptp,
 void dwmac1000_get_ptptime(void __iomem *ptpaddr, u64 *ptp_time);
 void dwmac1000_timestamp_interrupt(struct stmmac_priv *priv);
 
+void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv);
+
 extern const struct ptp_clock_info stmmac_ptp_clock_ops;
 extern const struct ptp_clock_info dwmac1000_ptp_clock_ops;
 
-- 
2.56.1


