Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC7C606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hjaps4Uo;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MBxuM5v1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c+UrKpNcMR8+A9XXfnJ+Al+zmiHFfd8Po9coQPWsvB0=; b=hjaps4UongYMOe
	qxdFyDc9Ai5ONfJ40JhicfHJjetR+xp+HBSzV/nN+bPWKwhW4Z2OWOpyC+ERCMp6n4xEkyAP0r39U
	KjLzCLbb1vnKuZEsaPm6kq18pqKwXcvQggyEzmsd1SFgK8Hdh2aF9AQ1NEP1C5rjuBnueBBW0Gtll
	FMBhkbfhI5zCmAUCQP8gtcg68LWko7gryjLsTWn1X5V9aZ5kXcf960p4yfq4KsqghbwwjMuAiZMET
	onDAP5RF3x3oTVvvGhbwoZpUhHHYhVrIj1rQ2qlr8ItMjc1he8C5Ippssi8TFDKVY0ibD5IKbew5M
	yiRBbsVv84B1UewncHgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9S4-0000000GWpl-2VzE;
	Thu, 17 Dec 2026 11:15:12 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ry-0000000GWn1-47zo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:15:08 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f554371927so1647385ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506106; x=1798110906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+UrKpNcMR8+A9XXfnJ+Al+zmiHFfd8Po9coQPWsvB0=;
        b=MBxuM5v1PhYpOULqwK62+T7q577DSJ7SKQ1IFFdu7ez/MVGMoGtN50C1FuZxZ9iz6v
         oGCJhVh7LcMXezJVFzTRBWdVIj4+iW7gsBstrmq6iMYFlCyZWWwb4vDLyj1bFCQ9FJoX
         6pwouRj6XEcKEBlFoLkBmqQ8RtmJhegL7N+W91REohdb+BIGwJSRI2eCbmsoGe7bmUJj
         m9a0LttFXq3t73UaWw2CctvN8iFY7feyuwK4pj1wf+gO2BnolBmxtM9BWWjWPHPVTZAp
         OEcEksFld3yyFjDSbML+bwxzQx7fiGeLwSIZDjtptcuSAXqJ2VX8tMMatWlxhJar50uq
         j2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506106; x=1798110906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+UrKpNcMR8+A9XXfnJ+Al+zmiHFfd8Po9coQPWsvB0=;
        b=AjomuO0wHte1VpTsJQad5y9gXxLqWWeYIvn4BE1qtNZ6WSbE84fA1OV6yWYk86y4tz
         YpLVsdLdga7NT6N+K+M63YqVJiVRRdioR6yQ2QtOyCBiBNrs2vlhEHYE1KTTUfMXoOl/
         3DLCY0pvIfiTTeDUSU/gD0ka+lXHQ5UH4QocJFR3hYAqXZvZ8ZbfVAHT0+eQiJ1gi91G
         cgYxHwfAQgVG4EashwyxMW2Yi8Ef7ZMnH2/wb6AK460M+EVgeKYcK4aRnnpGA4cybqy0
         TuQnkb1Zd41KOLhkrn4v9N5YPdQ7kqlm9GKBzhzmhXD2ZO4tfWEyEB1fX5JjubMHkG5l
         GhJA==
X-Forwarded-Encrypted: i=1; AL+hErHTwEJGz1CaNkPaXSkl500t8Ipjc34i0zwi+xcReH8FblnyReY/IKHQ2lcxzqOug/yMqwqQMsfniwFMEq/i8oDE@lists.infradead.org
X-Gm-Message-State: AB4q+uHwVgTc1RKA1EZeGAyKUTNjKz6Yp1eFMH9Cb8Bp9kYTj/62b075
	GSU9xbe76DFroIVAXpIHSpRvbB+7HH7eInNHhr7/gFT1whUTmmqPG81hQARStE7/+w==
X-Gm-Gg: AZFdTZcRupNexaN5T4b35CBbTBwauhu2DSR8gsZ9ituUxQNyxry4SRdwe0P3rAb01ZE
	di91dHA0vUgcw2GDXHTM0yq926RKHqKBoi2NXzw9auZbzC1ari6UcbUFna/5RbxtNTn02IM3Z0Q
	yvL8jLlk1F7Bl5Vksm3DXdHDjt1EiRbVO/70In2+bcnxZm87dKljowM+8GMvknfxeFyCieM6GOt
	mITdd+FEuo6j2KShgZJ2HuFEabMOM8sdAeFCdAZYB1dHumgajO2GgVN0HABrJkdS8UI0emX1Jy8
	nqhRhduJdB2GjZMr7WMk4wEPZXDEUAyHiPlfKj5ilEEiuyB64ittQ4eTYfcZx87zXHUcRXLm+W6
	wKVq4W1pK2U+CxU/ZK/eMU+qN3H1NnziNW6YxXtj2nnaLZT4+ZSuP+Js0tXiqcZVdweNicsVnfk
	4820vXR+Ayo70PgS67REVukDMVC9TgNE1ZMXhstQRjW9JcZXx9r/yk5Rg/kYhthK1/DFClVX0Uu
	WNwn36Jz+3z8KbAwbLk1Btpm4I7iXflpXMlAFOlKHockCj+jcME6EbQqKLEN2Jx3soTEB5XEKhs
	V1AybnB8+c1PIk4rK1gu/sHISSSa06iyxGX2/Pe1PFaKONoG7WM77a1fEpI6hiDqNNaOyYNZhfh
	gYlyR++989Wi+aFRgCV4VemTuTd9tzRG2pQBBmDtxCnWZ7AJO8k6btJVxozngdw==
X-Received: by 2002:a17:902:da8c:b0:2e5:1069:fc11 with SMTP id d9443c01a7336-2f53b35737emr21014625ad.1.1797506105928;
        Thu, 17 Dec 2026 03:15:05 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:05 -0800 (PST)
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
Subject: [PATCH net-next v2 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Thu, 17 Dec 2026 18:14:53 +0700
Message-ID: <4bde13cf59e3b53c828cc86871b6f78cc0f8d1be.1797505982.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
References: <cover.1797505982.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031507_062634_E34913C6 
X-CRM114-Status: GOOD (  25.52  )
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
when the timestamp interrupt is enabled. This was found while testing
external timestamps (PTP_EXTTS_REQUEST) on a Terasic DE25-Nano
(Agilex 5), and independently by Zxyan Zhu on another DWXGMAC2 board.

XGMAC uses the GMAC4 timestamp interrupt handler, which reads the
timestamp status register at the GMAC4 address, 0xb20. On XGMAC that
register is at 0xd20.

Give XGMAC its own timestamp operations, as dwmac1000 has, with an
interrupt handler that reads the XGMAC register.

Tested with the rest of this series on the DE25-Nano: a GNSS PPS on the
auxiliary snapshot input gives one event per second, with and without
ptp4l transmitting.

Fixes: f4da56529da6 ("net: stmmac: Add support for external trigger timestamping")
Cc: <stable+noautosel@kernel.org> # XGMAC external timestamps never worked; fix too large for stable
Tested-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: TSIE not enabled by default; handle only when TSIS is set and TSIE
 is enabled; status read moved to a helper]
Co-developed-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
XGMAC had no external timestamp channels, so could not hit this bug,
until commit 669a55560e4b ("net: stmmac: Check more MAC HW features
for XGMAC Core 3.20").

Changes in v2:
- Added Fixes, Cc stable+noautosel and Zxyan Zhu's Tested-by.
- The message says how the bug was found and how the fix was tested.
- Reworded the comment in the interrupt handler: the dwmac-socfpga
  cross-timestamp now polls ATSNS (commit ae7f8a02ab65) instead of
  TSIS.
- Local variables in reverse xmas tree order.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com/
---
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 58 +++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  1 +
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c | 12 ++++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |  2 +
 5 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d458bb177bba..d24878edb3c3 100644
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
@@ -1163,6 +1164,63 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
+{
+	struct mac_device_info *hw = priv->hw;
+	u32 status, num_snapshot, acr, i;
+	void __iomem *ioaddr = hw->pcsr;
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
+	/* Read the status only while the timestamp interrupt is enabled. TSIS
+	 * is also set while it is disabled, for example by a TX timestamp,
+	 * which the TX path then reads.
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


