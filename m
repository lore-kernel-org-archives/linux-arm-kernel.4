Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C6A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2/NjRUhD;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=uYhClwlD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=; b=2/NjRUhDnBGON9
	QFWvXdU7AlrkxLxNZHXU59YVTHYrksdxKwJ1XS4RCpTX1b2vQkZ+pnjyl65frJ5YiflsNjpIV3+b8
	npEdUDDEqGU1VI/vqidDvumWEkIXR1k8acaUQglpSmznFbhcwIhHjh7wsGIFpNLQBUFuKByf/cL3j
	hAHSMaKKXhQTaBkyFVSvZ9RbtCBu7/ivjeLvyXgXPxAsteMFLnNo/mZs3z3idPyknYh6ILke5aIA6
	YIjWhCLpa7vQWgFyQUyNEKvjUMXsx0pisopqXnt4+CB/gUdWbgJe/ot30I4QCq0W/wxqHHOSlPRx6
	LAA/8tYTScjE+yZZlAgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8T-00000000Wt1-2MRn;
	Thu, 31 Dec 2026 20:52:33 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8D-00000000WnG-2F0x
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:52:18 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4923464f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750336; x=1799355136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
        b=uYhClwlDffjeny8wzTLEeFWLRtYYqvipi79BwUROHWbtVnVbbxFGbi1Vv2TxNAbblQ
         vjhUL227S9Pp/PftmQP2zcsGjqB2VMpwnNmaboM0AwlWHeRoSot/K1eNA9Esjy2xdiih
         KWNBbH6EzBnMpSl/7zmGKjHsFUO748G+BKG4BP4KqjU+vVHi2ecfxRkGuYdkzcavNqua
         ri6ZbZIfqDaF06VeKEsiI8sJGLswhE/ScrPxB+5UccofPs8PRXNAII+1WtXJBKdUQBDC
         b8lkydG58kI+BlauO+ytLUUnh8vjOxY5mPG/6rTDKWqkmVNiPGSEifFS4wofvYsMYqtV
         nALw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750336; x=1799355136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
        b=0MFALMpRMvsI81GOXVXFMGBuao0E+oEk7XXJJxGnMhf+nb0yjL7IQnzxvXWuBQnVBs
         5UIy4NJ9rpMlWq+FygLDvlPG9hvQKvACVDuqFfbcwFjbRDGdM8bWFgSkvk/nteHQUQiJ
         tgmjbrl6ZEZg/TjzJrbMLBD4GyVScgSqIL/EwRIoKhFbqrhkFMwVNzj6nEtyLshzCSwu
         zsrD4qr6duWvfsshHoHqhNoJsGNAG3wtIDQKnGjEEeQuHksVd2OIFgz9haiu1DTT+Dpi
         RNkNytJJEG9Cum9uDrc44Dt7/qANyBu16qk3a/DgsB18oCpcx9zLahCekQjUMqCHww6s
         aw9Q==
X-Forwarded-Encrypted: i=1; AL+hErFHWveCvfFxHEJp6QJuFZeXMFKdBJtYjVTGulK3na2suzJNQn8TZi0/U6GwG0H7n8JPt6GupKTHiJRsJ4uTU97i@lists.infradead.org
X-Gm-Message-State: AB4q+uHAGh0JJdB3Fb/b/7vbu/yU0BfQehauGoZBLj4bmbH8OypJkjRQ
	MQmrsRUELQp5IBnhs8DpkD1dmGM1lUoO8MkyDIs/AuHEw41VhoKvW2320CoSnYr7Iig=
X-Gm-Gg: AZFdTZdCwFg6OUWPzU057qJFvieF54wrVdYZ1L/mf7zLCShLgGHO5jeMD1nCRBHfeWl
	XaYsaAiV4M699VdqUEiTW6lJZ5ZA9eBIMfvmK1euHuwFS8S2wyGyrO3oefM39DOYLxg3cZrmEc7
	ehKD2PD6OkKk9reCKnnlx31J4cPxQ1OQzsDmyaTEYRepyeCKdm1k7YeUwKR0IDuaI+Kpiwcv8QO
	/rJ/yDuBsXhemtx5mgbyFttrrZAkK8KM+LtPcNH/wJxuDqz4IBHcbMhv+XvrTQ1dWWCjccM08N5
	i2IC8akko2CqN33m47AXKbahk2nahn+iQd2PJnkSZorZ1+kIzNE49KXlqJlh6AujAzLAG2cqRAr
	1lgZm2dypCU9DVUX6/QXA7PeJ0gjIVvKeqUN96MRO6iviJZmk1cMBrX5IC9KfVTWBw1aQzA0qPT
	p3XFyg3wcbDgEWAmaxtstvUGEDhXW6Gzo4t070AmdOrOeUO4pSqX/WAXvepwAP3lPsr+IkL7Re5
	RhQuyTQSjWByp+qrNZGLz99SFFUwXgjpmCY8ytOKQFMbVx5jfcgEFOseZezGCSo4sUXgsUH3ar0
	XYvoZf4wuke60HsMvvZF58g8y8Dcn8R6DJ/aE1U6hCb1ETe4kF5nWGKHWPq8435u4gR4hoS3vLJ
	9RUY9BWZLROjiMMBqYm3Nq+ike/yrRA4k4kOX/nFPIZAF1KXmzKo2PeAgUeex6SqYUw+KRaThTV
	KxLLV7Sy5b/Vm/TtWAL1V2RWjGw8cuYOaaUiUhc1Y=
X-Received: by 2002:a05:6000:2287:b0:4f0:fb6f:b43e with SMTP id ffacd0b85a97d-4f0fb6fb91emr54155635f8f.3.1798750335709;
        Thu, 31 Dec 2026 12:52:15 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:15 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 2/4] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 21:51:16 +0100
Message-ID: <20261231205203.1472700-3-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_125217_600013_4A8FD6FB 
X-CRM114-Status: GOOD (  17.20  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Robert Marko <robert.marko@sartura.hr>

Add support for the SDMMC controllers found on Microchip LAN969x SoCs.

Like SAM9X60, LAN969x generates the base clock internally by dividing
the generic clock (GCLK) by two.

However, LAN969x requires a full software reset before disabling GCLK
to allow the internal DLL to stop. Otherwise, subsequent software
resets and I/O requests may time out.

Stop SDCLK before performing a full software reset and reset the
controller before disabling its clocks during runtime suspend and
probe error handling.

This follows the workarounds documented for similar SAMA7G5 issues in
Microchip DS80001016K, sections 21.1 and 21.3.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v4:
* Use the existing clock gating and resume paths instead of keeping
  the input clocks enabled across runtime suspend.
* Reset the host before gating GCLK on runtime suspend and probe
  failure. Sashiko flagged the deferred probe case.
* Stop SDCLK before full resets on LAN969x and reference the related
  SAMA7G5 errata in DS80001016K, sections 21.1 and 21.3.

Changes in v3:
* Set pm_runtime_disable_clks to false instead of setting keep_clks_on
  to true.
* Explain why LAN969x must keep its clocks running during runtime suspend
  and reference the similar SAMA7G5 erratum (DS80001016).

Changes in v2:
* Add LAN969x match data to keep the SDMMC clocks enabled during runtime
  suspend.

 drivers/mmc/host/sdhci-of-at91.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index 8acf2ddf5885f..29b3ef152cad7 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -38,6 +38,7 @@
 struct sdhci_at91_soc_data {
 	const struct sdhci_pltfm_data *pdata;
 	bool baseclk_is_generated_internally;
+	bool reset_before_clk_disable;
 	unsigned int divider_for_baseclk;
 };
 
@@ -116,6 +117,16 @@ static void sdhci_at91_reset(struct sdhci_host *host, u8 mask)
 	struct sdhci_at91_priv *priv = sdhci_pltfm_priv(pltfm_host);
 	unsigned int tmp;
 
+	/*
+	 * Stop SDCLK before a full reset, as for the SAMA7G5 SDMMC
+	 * erratum in DS80001016K, section 21.1.
+	 */
+	if (priv->soc_data->reset_before_clk_disable && (mask & SDHCI_RESET_ALL)) {
+		u16 clk = sdhci_readw(host, SDHCI_CLOCK_CONTROL);
+
+		sdhci_writew(host, clk & ~SDHCI_CLOCK_CARD_EN, SDHCI_CLOCK_CONTROL);
+	}
+
 	sdhci_reset(host, mask);
 
 	if ((host->mmc->caps & MMC_CAP_NONREMOVABLE)
@@ -157,9 +168,17 @@ static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.divider_for_baseclk = 2,
 };
 
+static const struct sdhci_at91_soc_data soc_data_lan969x = {
+	.pdata = &sdhci_sama5d2_pdata,
+	.baseclk_is_generated_internally = true,
+	.reset_before_clk_disable = true,
+	.divider_for_baseclk = 2,
+};
+
 static const struct of_device_id sdhci_at91_dt_match[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = &soc_data_sama5d2 },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = &soc_data_sam9x60 },
+	{ .compatible = "microchip,lan9691-sdhci", .data = &soc_data_lan969x },
 	{}
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
@@ -269,6 +288,13 @@ static int sdhci_at91_runtime_suspend(struct device *dev)
 	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
 		mmc_retune_needed(host->mmc);
 
+	/*
+	 * Reset the controller so the internal DLL can stop when GCLK
+	 * is gated, as described for SAMA7G5 in DS80001016K, section 21.3.
+	 */
+	if (priv->soc_data->reset_before_clk_disable)
+		sdhci_do_reset(host, SDHCI_RESET_ALL);
+
 	clk_disable_unprepare(priv->gck);
 	clk_disable_unprepare(priv->hclock);
 	clk_disable_unprepare(priv->mainck);
@@ -438,6 +464,9 @@ static int sdhci_at91_probe(struct platform_device *pdev)
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 clocks_disable_unprepare:
+	if (soc_data->reset_before_clk_disable)
+		sdhci_do_reset(host, SDHCI_RESET_ALL);
+
 	clk_disable_unprepare(priv->gck);
 	clk_disable_unprepare(priv->mainck);
 	clk_disable_unprepare(priv->hclock);
-- 
2.98.0


