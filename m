Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60372606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qCAZQwtJ;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XHdcKa5e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1pzPTv45Wux0Rxm5Y5YTHmIOc6umVyvF3K3vOXL361Q=; b=qCAZQwtJFr+JiVjGxmWmZCepEe
	+WY59s7tNcyMCgchQx8HjwlbTGXqQM3h4xECQHbSj7WlRivTGN+GF6pT1jVdTWDMSUjym+C9l8Vu0
	2b74+m6eXzI7s3PmZHbZWjQrcXm1yrB+Y8xwtqybMWrPMMQmbP1isv2zTouSAJmyZjddyIGGF7Z2N
	98LA4NzE++ounocWBGCRVPDeS9EE3l8gQdWQlYql2j0ynDoMp4YCD1+OtlERqY/0PvbYzfmUqiudP
	yt5l2HWlY1rofPZZz3eJp8BBHev0J5oAqVCV5XS3J6Ix50djudXWjKdX6OO8i5Paj8Fk5bgZID9tU
	fFxdJaCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc8W-0000000EhyT-0Eoi;
	Thu, 10 Dec 2026 11:16:32 +0000
Received: from mail-pi2-x0a.google.com ([2607:f8b0:4864:3a::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc8R-0000000Ehx0-3I10
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:16:30 +0000
Received: by mail-pi2-x0a.google.com with SMTP id 41be03b00d2f7-cd664d00164so181928a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796901387; x=1797506187; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pzPTv45Wux0Rxm5Y5YTHmIOc6umVyvF3K3vOXL361Q=;
        b=XHdcKa5eGWYHE3zDNCvT9F38F6kjS96NaY1Rgm78/Q5z4mi+o4so6mnLsM/gP+JHdh
         Q35X4r3Q4aLVbHjme7l7lAv3nuBV14oXVLp8IxQHdlzkH3396gWZCWtSiCVB8jag3LFK
         mEmNzbPNOid4QE+4H+cPn5r9zOqhkcRMxl+M27uZrqu08iAklcIluXmL+gvWkgv1PpPH
         q7h7CtJzl3HlsZ9gpIzDh9F1g9b7AVYOht45B8WXU2MZJl0NLYZ1pTCBlmGeC2yew4fM
         aMp1tTk+bCwTNYMv5zGGY+ZjKuc4y+lIZVzWH1PHivKK/e+ddt5xkhXqyrJAc1WsUbDO
         P8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901387; x=1797506187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pzPTv45Wux0Rxm5Y5YTHmIOc6umVyvF3K3vOXL361Q=;
        b=aXelBiY/uYt0U/R0lE4lNA4ge5dOpCzTZ8z8tmi22uxvkxrYSyF/xRHV+wsxXTEMmG
         ZVEBMe9d1GKwP68gC1xooxVO+nT8bZl9Oqw+fnM4770BhqIyD98ZfaFgq8aZ7YyKhKeC
         dk1XCK8JJbG7yriflC01e1tSkUqmcX5dtuh1Eo9eJMPatrLUbIX6AADAJP+7okNUhxGE
         FggqDdz64m3eZYkkgio9Bzq8m42Uah0r7t4YouFtPrv6RuFwTDh53/YpV2k/1GVnAA9q
         DlLBohePCqy7Al6/ZigB2TpdJe71yfFGMZdbOtRRlag+J5l3iG9Vd1aJxuubpy1Mmu3D
         pxeA==
X-Forwarded-Encrypted: i=1; AL+hErFfMTq+LFiDbVdLgG3VWQsIlEYkB87bM2Mrt4u2cZKlq603SD/WyT+NgjDQocgFzLgX8ag/3tKIwgq1t71w+YAf@lists.infradead.org
X-Gm-Message-State: AB4q+uEPyeAgyXgeI98JmQ/i4oprIov37Y6wRPqusbCTSc6tTz9lcb37
	GepHo68V3V/ASHgD1h8bhaV19W1J8hZA2CUHCRm54xReN92O653FZvtJDFJvcvoW3w==
X-Gm-Gg: AZFdTZdOKSrcW0TACcFHSGsONwKgay0EnOttoj3+KiQMILXqIT7EuJJI9B7jYCUw/j8
	e8291srJAvxnaq2uHpvPz1Ris8DzN6suurQMvCMV6RUAdxX5r0ljlP7pMpuhfWufUKDaet7Jgov
	UnylyNxTuETr5702NZP40P6aEkabQclMvo9rp+VYUZ3eMW0YyvgpBAYNcdkhc7epgiYJY4edJTG
	K/qE1YvXr1e+z0CGmXuZPSdexmbr0Aqd//eDpk7otLwATImISFkGvICHNZ4t+7Sd6qSM7BpwgnM
	Fh1282sAICpq0rRucm7NU5tlfwBwlcU8NUiRHjKShBI1RiQY/Hp/vpi05GG4pioJ7vBLBCju5uz
	K+haYaqMWkmCXCIBj2vUxhpMJvg8qaDYzpE+dTKukLjLPtFtM/Nj04lMuwJ+7T3F8oqPFQdp7py
	6cYOLKRFLk4JDzv7aeWC1/Ph0NixEqg604h7arf6jMt/6Hcc1hq1SwZlgaiD/kWtUjz5Lw+Kipn
	w5kJNcle4f5SlzALFqjuJEDxSOImcXEYOyF7EfTtENF+ttFzsu+TAzlBR6UFsxiNGBY7K9a4ac5
	mXpmG9gyP1OGhhrD9JTFjCThLBivAWO4G/24s5kd7LGDu3utZKawrHhRb8CgqFwfRW3Lgca/W0h
	vftEbz7WEmLWSx+AydDI=
X-Received: by 2002:a17:903:b10:b0:2ef:da1e:46fe with SMTP id d9443c01a7336-2f45737aed6mr18185555ad.39.1796901386588;
        Thu, 10 Dec 2026 03:16:26 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm38179495ad.29.2026.12.10.03.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:16:26 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Thu, 10 Dec 2026 18:16:19 +0700
Message-ID: <20261210111619.874604-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031627_940016_9C70B666 
X-CRM114-Status: GOOD (  16.78  )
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), enabling PPS
output 1 with PTP_PEROUT_REQUEST leaves it outputting 1 PPS instead of
the requested pulse train. This was observed by looping PPS output 1
back to an external timestamp input.

In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
While PPSEN0 is clear, every output carries the fixed mode signal set
by PPSCTRL0 (1 PPS after reset). Since commit db456d90a4c1 ("net:
stmmac: xgmac: Enable support for multiple Flexible PPS outputs"),
dwxgmac2_flex_pps_config() sets only the requested output's PPSEN bit,
so outputs 1-3 stay in fixed mode.

On XGMAC cores before 3.20, if PPSEN0 is clear when enabling outputs
1-3, clear output 0's field in MAC_PPS_CONTROL, so PPSCTRL0 is not
taken as a command, and set PPSEN0.

Tested on the DE25-Nano: a 0.5 s request on output 1 gives pulses
0.5 s apart instead of 1 PPS.

Fixes: db456d90a4c1 ("net: stmmac: xgmac: Enable support for multiple Flexible PPS outputs")
Signed-off-by: James Clark <jjc@jclark.com>
---
I used an LLM coding assistant to help prepare this patch.

This can be tested on the DE25-Nano with the FPGA design at
https://github.com/jclark/de25-nano-debian, which connects PPS output 1
(periodic output channel 1) to pin 6 of JP1. My notes on commit
5b9348168b13 ("net: stmmac: xgmac: fix disabling flexible PPS output")
mistakenly said channel 0 was connected to pin 6: disabling output 0
left about 15 pulses a second on pin 6 because clearing PPSEN0 puts all
outputs in fixed mode.

 drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 ++++++++++++++-----
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..53f70dc76490 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -40,6 +40,7 @@
 #define DWMAC_CORE_5_20		0x52
 #define DWXGMAC_CORE_2_10	0x21
 #define DWXGMAC_CORE_2_20	0x22
+#define DWXGMAC_CORE_3_20	0x32
 #define DWXLGMAC_CORE_2_00	0x20
 
 /* Device ID */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..aff2db4139ba 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1181,16 +1181,27 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	/* XGMAC Core has 4 PPS outputs at most.
 	 *
-	 * Prior XGMAC Core 3.20, Fixed mode or Flexible mode are selectable for
-	 * PPS0 only via PPSEN0. PPS{1,2,3} are in Flexible mode by default,
-	 * and can not be switched to Fixed mode, since PPSEN{1,2,3} are
-	 * read-only reserved to 0.
-	 * But we always set PPSEN{1,2,3} do not make things worse ;-)
+	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
+	 * read-only reserved to 0. PPSEN0 selects Fixed mode or Flexible mode
+	 * for every output: while it is clear, PPS{1,2,3} carry the Fixed mode
+	 * signal of PPS0 rather than their own pulse train. So set PPSEN0 for
+	 * any output, clearing the rest of the PPS0 field first so that
+	 * PPSCTRL0 is not taken as a command: PPS0 is then stopped.
+	 * Setting PPSEN{1,2,3} does not make things worse ;-)
 	 *
 	 * From XGMAC Core 3.20 and later, PPSEN{0,1,2,3} are writable and must
 	 * be set, or the PPS outputs stay in Fixed PPS mode by default.
 	 */
 	val |= XGMAC_PPSENx(index);
+	if (index && !(val & XGMAC_PPSENx(0))) {
+		u32 version = readl(ioaddr + GMAC4_VERSION);
+
+		if (FIELD_GET(DWMAC_USERVER, version) == DWXGMAC_ID &&
+		    FIELD_GET(DWMAC_SNPSVER, version) < DWXGMAC_CORE_3_20) {
+			val &= ~XGMAC_PPSx_MASK(0);
+			val |= XGMAC_PPSENx(0);
+		}
+	}
 
 	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
 
-- 
2.56.1


