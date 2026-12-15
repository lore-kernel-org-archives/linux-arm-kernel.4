Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB16606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oOFRtVRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NhjFujnAAeyOEis4+hCiVUDQ66AkhQYrbCpv8jPhvJw=; b=oOFRtVRqmiYYJI
	Nwr25s6onl89W0vcvz4a9QjV1ez48+EBHus92/ptwLGuvcLf0tlfheEyDxeRWdYzOBOeI5SkwrajA
	lyLdGTtnihiMdCQnezYws4dHv903PGCxc9nl2aUU6m+vW60DoS+gXAwv2ctlzpxBxvduQ5ZP0VqS/
	O/2M2zTaf4DOUiRvM/W+rMa+GZNfg38m75FCWUe6ex+8yZK12kcyKFNYjf/Uefqqee3Be6eGJvG+h
	r0KJr7ysvYB/SadIb5B0clhcYWamPf9kEoCoN8Znx5NQ9vBg7IO2Xn5Cl3q/qJ/GP1Z7oyHSfx1RN
	aVLCMyUPucGiKWje1DaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCZ-0000000BjUH-49SX;
	Tue, 15 Dec 2026 22:40:55 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCL-0000000BjIi-0boI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:42 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso976403f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374439; x=1797979239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NhjFujnAAeyOEis4+hCiVUDQ66AkhQYrbCpv8jPhvJw=;
        b=C0t0o6QlALNqwcfsHPna+etlFH3y1+sB3Xmgy9/qKzzj0afqVQA98SA7oIdDhSH19l
         XgD+8qeUhM4F9FxC11t36HkaxlWmvKqwDNflKH1JeuUCXLR7o8wvnQ68d4XSOLLxlEfC
         xZ8Ta2FAafXNkVnhE5si//5eLsSpT87AkxYx0Wl+JQuA6MyY1EF+aPHSPhSK5vgXKVVq
         tfjaed4Jz1y5dcNrhEarygidgyKQfzaEOI4feMAeI9CgT13ZGDE9PGmWkx9T5A6NKqrz
         W1hHta1UdYzzQnKA1qLA32k5MaWhCKy/ohyr8wf45ogKoqVLmqGG4ti0cYhkeRdvLZ3j
         T6WA==
X-Forwarded-Encrypted: i=1; AL+hErEP3pDUHr8tBnFM80RJEp3YnUr3D5jzDGejaD8L1+jmu4iUhYLsVJpYVWkMsmPxMVE2VIiTvWS7IHQYC7yXoSUU@lists.infradead.org
X-Gm-Message-State: AB4q+uEbC/PatVlu24uQ3jn9VsSXND/ROcKuW0OhzzGmXueh5QFR7hU4
	teF70lVly7pT7Mr92Uuz8V8Brx2xtT/I3Z3AWQlIKN+be2f1lkYYZLzWJnEi4g==
X-Gm-Gg: AZFdTZeS5RMv3f5egup1W8L2ZZwXbeOxx0YSVAZVTJ98mhbc/SKcBIqV67hT82F87Ca
	IB+RJXW1M/qKeJOYZyW7Vt3c0vliUGy+P7JthS+X3yfWzZGD+OWk5vypqPtD2H1EfHHCREH4tNl
	tNy62kLv2pEm+2tU/TYYiN+/LWgyynZgfY1A00KVGAbGtn/JMS20/KHuZ/P73GPNWKxhE6+h6mg
	vBnH48KzgPnitIEaLD/5TCJdVZpFeObGmHfXLCe6HMgtXJbn3H1LWgu8ili55IwZP7WmeeDX1Z1
	u0yknvf+A9u8CaL7HQkPrXSumNvNsZqs8bnG7mfSZpRzdaIHi23IpUIbl1U8bHiCY1vJBqs7A9x
	NS3sVLEs7Y9gWKCDKKZipoaXTaxqH+EFOX4jtxdoWQjgBHMBP5D/CNGsCDRwbDSXivQahjahv8/
	rY1+MFJxJj62Ht1yHKQYDNOV/LO3mRMXQfwwzqRZdWVbPqsdJ7E6MtiWQFC7XXrYZpr64IyL/bn
	b4Tif/9R03kIMAxvO4KNxe31g1YXkzimTFZyNnlyPPmpd9Bsg/dzkWVussi8EZN+S2DDqZd6zOu
	tywCecTqTsmb6+QXCKlpgx7JlbU8jCwniz3LCoOcJiWKGk15PfccJue7E2PlyJHiZe1YQlMht9w
	TIzwHcN49W0vc8nhlDuITd5DG
X-Received: by 2002:a05:6000:25c2:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4ea7f94d1f2mr501176f8f.23.1797374439145;
        Tue, 15 Dec 2026 14:40:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:38 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 2/5] mmc: meson-gx: support HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:28 +0000
Message-ID: <20261215224031.292008-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144041_206614_03DCA4BE 
X-CRM114-Status: GOOD (  23.43  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver turns HS400 off on every Amlogic SoC, so eMMC cards stay
at HS200. The T7 vendor tree shows how to set up the data strobe.
Enable HS400 on the T7 and tune the strobe shift, which depends on the
board.

On the Khadas VIM4 reads go from 146 MB/s to 172 MB/s.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 110 ++++++++++++++++++++++++++++++--
 1 file changed, 104 insertions(+), 6 deletions(-)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index d2b9b5df9596..9c5ace847586 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -48,6 +48,8 @@
 #define   CLK_V3_ALWAYS_ON BIT(28)
 #define   CLK_V3_IRQ_SDIO_SLEEP BIT(29)
 
+#define   CLK_HS400_TX_DELAY 16
+
 #define   CLK_TX_DELAY_MASK(h)		(h->data->tx_delay_mask)
 #define   CLK_RX_DELAY_MASK(h)		(h->data->rx_delay_mask)
 #define   CLK_ALWAYS_ON(h)		(h->data->always_on)
@@ -64,6 +66,9 @@
 #define SD_EMMC_V3_ADJUST 0xc
 
 #define SD_EMMC_CALOUT 0x10
+#define SD_EMMC_INTF3 0x38
+#define   INTF3_DS_SHT_M_MASK GENMASK(17, 12)
+#define   INTF3_SD_INTF3 BIT(22)
 #define SD_EMMC_START 0x40
 #define   START_DESC_INIT BIT(0)
 #define   START_DESC_BUSY BIT(1)
@@ -103,6 +108,7 @@
 #define   IRQ_END_OF_CHAIN BIT(13)
 #define   IRQ_RESP_STATUS BIT(14)
 #define   IRQ_SDIO BIT(15)
+#define   IRQ_EN_CMD_SETUP BIT(17)
 #define   IRQ_EN_MASK \
 	(IRQ_CRC_ERR | IRQ_TIMEOUTS | IRQ_END_OF_CHAIN)
 
@@ -141,6 +147,7 @@ struct meson_mmc_data {
 	unsigned int adjust;
 	unsigned int irq_sdio_sleep;
 	bool has_pipeline_clk;
+	bool has_hs400;
 };
 
 struct sd_emmc_desc {
@@ -161,6 +168,7 @@ struct meson_host {
 	struct clk *mmc_clk;
 	unsigned long req_rate;
 	bool ddr;
+	bool hs400;
 
 	bool dram_access_quirk;
 
@@ -575,6 +583,89 @@ static int meson_mmc_resampling_tuning(struct mmc_host *mmc, u32 opcode)
 	return -EIO;
 }
 
+static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
+{
+	u32 val;
+
+	val = readl(host->regs + host->data->adjust);
+	if (enable)
+		val |= ADJUST_DS_EN;
+	else
+		val &= ~ADJUST_DS_EN;
+	writel(val, host->regs + host->data->adjust);
+
+	val = readl(host->regs + SD_EMMC_IRQ_EN);
+	if (enable)
+		val |= IRQ_EN_CMD_SETUP;
+	else
+		val &= ~IRQ_EN_CMD_SETUP;
+	writel(val, host->regs + SD_EMMC_IRQ_EN);
+
+	val = readl(host->regs + SD_EMMC_INTF3);
+	if (enable)
+		val |= INTF3_SD_INTF3;
+	else
+		val &= ~INTF3_SD_INTF3;
+	writel(val, host->regs + SD_EMMC_INTF3);
+
+	val = readl(host->regs + SD_EMMC_CLOCK);
+	val &= ~(CLK_CORE_PHASE_MASK | CLK_TX_DELAY_MASK(host));
+	if (enable) {
+		val |= FIELD_PREP(CLK_CORE_PHASE_MASK, CLK_PHASE_0);
+		val |= CLK_HS400_TX_DELAY << __ffs(CLK_TX_DELAY_MASK(host));
+	} else {
+		val |= FIELD_PREP(CLK_CORE_PHASE_MASK, CLK_PHASE_180);
+	}
+	writel(val, host->regs + SD_EMMC_CLOCK);
+
+	host->hs400 = enable;
+}
+
+static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
+					  struct mmc_card *card)
+{
+	struct meson_host *host = mmc_priv(mmc);
+	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
+	u8 *ext_csd;
+	u32 val;
+
+	for (i = 0; i <= FIELD_MAX(INTF3_DS_SHT_M_MASK); i++) {
+		val = readl(host->regs + SD_EMMC_INTF3);
+		val &= ~INTF3_DS_SHT_M_MASK;
+		val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, i);
+		writel(val, host->regs + SD_EMMC_INTF3);
+
+		if (mmc_get_ext_csd(card, &ext_csd)) {
+			len = 0;
+			continue;
+		}
+		kfree(ext_csd);
+
+		if (!len)
+			start = i;
+		len++;
+		if (len > best_len) {
+			best_len = len;
+			best_start = start;
+		}
+	}
+
+	if (!best_len) {
+		dev_err(host->dev, "HS400: no data strobe shift gives good reads\n");
+		return -EIO;
+	}
+
+	val = readl(host->regs + SD_EMMC_INTF3);
+	val &= ~INTF3_DS_SHT_M_MASK;
+	val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, best_start + best_len / 2);
+	writel(val, host->regs + SD_EMMC_INTF3);
+
+	dev_dbg(host->dev, "HS400 data strobe shift %u, window %u to %u\n",
+		best_start + best_len / 2, best_start, best_start + best_len - 1);
+
+	return 0;
+}
+
 static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
@@ -583,6 +674,7 @@ static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 	switch (ios->timing) {
 	case MMC_TIMING_MMC_DDR52:
 	case MMC_TIMING_UHS_DDR50:
+	case MMC_TIMING_MMC_HS400:
 		ddr = true;
 		break;
 
@@ -597,6 +689,14 @@ static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 static void meson_mmc_check_resampling(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
+	bool hs400 = ios->timing == MMC_TIMING_MMC_HS400;
+
+	if (hs400 != host->hs400) {
+		if (hs400)
+			meson_mmc_reset_resampling(host);
+		meson_mmc_set_hs400(host, hs400);
+	}
+
 	switch (ios->timing) {
 	case MMC_TIMING_LEGACY:
 	case MMC_TIMING_MMC_HS:
@@ -1145,6 +1245,7 @@ static const struct mmc_host_ops meson_mmc_ops = {
 	.pre_req	= meson_mmc_pre_req,
 	.post_req	= meson_mmc_post_req,
 	.execute_tuning = meson_mmc_resampling_tuning,
+	.execute_hs400_tuning = meson_mmc_execute_hs400_tuning,
 	.card_busy	= meson_mmc_card_busy,
 	.start_signal_voltage_switch = meson_mmc_voltage_switch,
 	.enable_sdio_irq = meson_mmc_enable_sdio_irq,
@@ -1274,12 +1375,8 @@ static int meson_mmc_probe(struct platform_device *pdev)
 	mmc->max_req_size = mmc->max_blk_count * mmc->max_blk_size;
 	mmc->max_seg_size = mmc->max_req_size;
 
-	/*
-	 * At the moment, we don't know how to reliably enable HS400.
-	 * From the different datasheets, it is not even clear if this mode
-	 * is officially supported by any of the SoCs
-	 */
-	mmc->caps2 &= ~MMC_CAP2_HS400;
+	if (!host->data->has_hs400)
+		mmc->caps2 &= ~MMC_CAP2_HS400;
 
 	if (host->dram_access_quirk) {
 		/*
@@ -1362,6 +1459,7 @@ static const struct meson_mmc_data meson_t7_data = {
 	.adjust		= SD_EMMC_V3_ADJUST,
 	.irq_sdio_sleep	= CLK_V3_IRQ_SDIO_SLEEP,
 	.has_pipeline_clk = true,
+	.has_hs400	= true,
 };
 
 static const struct of_device_id meson_mmc_of_match[] = {
-- 
2.56.1


