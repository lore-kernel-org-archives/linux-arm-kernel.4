Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B640606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5B7t057J;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=EbunRHo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6RGctlJZU4u/X/cGo95Kw1NhM92Tvpao3MnwnvUHM0k=; b=5B7t057JvpjJcC
	z8euc5KNZ/Em1JbwcSMLxhgphN7At7f+TL61x9ItRk1l71HXMCYfhQfB16MhJd7pd7Y++scFv++ZX
	3ZJW5l6HnMK2XKxB40KtC5zK0xrKddddsoSpZu3EXxLaCNEqMrhr/vxVg/KFoExiBBfAK+85KH++d
	Bm8lVdjTi75nWllqlS8Nfk9lNaHRxpKvCRva39T+av0qmyrmIngenGeCNYndVjCOYgLL/JWT4N341
	/275aWdPKaphU0Boo5Ycs4nMVqKLlGjgy+fnTEdJZw5a+5EFWF7pYb0SkOM/dz9GjFIn1xAfIZ8/H
	lokxWo3iq5e6RV0R674w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEI-00000000Mq1-0zBJ;
	Thu, 31 Dec 2026 17:46:22 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKE7-00000000Mkx-3i2a
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:13 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4913698f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739170; x=1799343970; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RGctlJZU4u/X/cGo95Kw1NhM92Tvpao3MnwnvUHM0k=;
        b=EbunRHo0aRzqeKmSbvh9+Dnzjz44C7rQ03OEj1WIqRHB9//Fpe2o2kykXKQ972/BhF
         3XAjaG6YEGCKW5zvRGMmOQxounyfv/6HLph050/4qzOFw/CvstfzTQeguAppAYZ7YF2f
         /spXgIod9jrQ3uuAIsoh0OFhYnuNh13OgesPvgJnhNm5WvhsbJbgy9VO/GT8Y01a5IZW
         ZSUlQIb9+9eWf/5TsuIl6ggtD0r4h8mrO63B6Gv7X6+u/JFVuoOnCKmXwSQxTVJLUXp5
         Joeqp+9vgWwrDbTR7MEm2M59P/Y8P8uICsFQMezfgA/8kMtKshcXE1qM3+fzZSi++U+n
         Z67A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739170; x=1799343970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RGctlJZU4u/X/cGo95Kw1NhM92Tvpao3MnwnvUHM0k=;
        b=emxirD1e+dAQrgIm5QPreqSK9SKo75J49iTVv9Ue1rcesTVYZ6fApYySPb3rJagkyL
         Qrbj9/QXloIMU6uKl5EtiU/zsfHDerhsoLtstjDJUaAQaHbt/nILkxEUuG+/sulKAKfd
         3p2zfo5AgRnbUxBTsgH8FdZNZYrRIlWsa9jpEEMucgZfH4lPY73m4o1B7sS1bL1Y7r/j
         102lSwcau7PLNiVNY42WImHDlzkVeYY1CI3hYG2Y6/dRHATEhmjq5+jWW7lUwV8ll2Cg
         PrFU1J6n7knBint91IAk5G7DYS1UiTugQKCZpr4325FkQ0+YZONG+p0aTJLMCPDc2tS4
         Hy9A==
X-Forwarded-Encrypted: i=1; AL+hErFv3Uxftb3Q/j1cKfC5kZ9ZEgN3u2avVhjW7eXv8H7B8kbj3J3ArczwJQGsyOYHz3/5JNZ9R0qhhVJlLzWbXpV5@lists.infradead.org
X-Gm-Message-State: AB4q+uG7G7l0pO1G15NcMnm+IdTMrrLPZVU9WroiKy3pcPubo87d+hVz
	Gg63aOEekNMCUADHh7s0Xn7KezRCONES0Ml90i2CBVJFctx0gTeNSuaPgH9NGRMdJQw=
X-Gm-Gg: AZFdTZcn5mLIwWuBxgkTXO1UkiEapSZhx9ntleVBXThzHT59czrGoZc2GcCSyHE+Ale
	SaiNEpyutqZC2RPdziCpLMeWSzoFOf7TZYCJiqxQODCKU6Co1COdr5wrGhYmi6yE4SYCs0eaYK5
	VRhykR+2Uin8mCdkKKSFPyvfnqC+zXoVFmjmkyjD5ndJLB0ibRSmNP3KuE5usVSLuSfqsHqaw+7
	QDL8yyxGXhkE6ai81r7FKNZSAlK5NrFQvBQ0xD3o3BttqG+HSrEsBZsdZixisN7Q0x7A4S5ITeW
	36oAoRL/dWxjyC4kvX15d5oBUf61gUk/q7mofvPbWJKh54ytwn8Yd5X0pDr/tMH9pe4pEWNxoY8
	Rq7y2quSizQfRln5g/Tki85MOlIIX2bhDyPXNToqpZut4yXPROkUSHRkENaSf5T+mOV8bbTVzlZ
	2HGpfx2Yqsxp/1wiWw2nkMiZGn7AbkrkQKpOiJJKVdP7dkHscD8i8tarLLx+hVQzDPEiuqbcEhk
	xtPY6STmFmzVQ7NBwsaRKW6ninvW+4SRPaid1uJtsWFd0jQtmsQYztkyhzM/ahpBjzBZyBmYeWL
	pDxlyuiX+hrVZvbN3jKYO+AM6jouyylqUMnneIyorPux4t8lkLEljmVX1pvPylJSPAnaMHZvwTN
	FSdHFGfwwObDGDpElhpp9y3WoolKMtDDv5nVzDwTM6dsV8AKWUGs7iyp1eUoU/zfwoVM4QazRq7
	xz5rUqOOheg3pMwo/1YAuKW/2WBk0TvDIalKK6rzOnf26S
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr494189425e9.13.1798739170039;
        Thu, 31 Dec 2026 09:46:10 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:09 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Claudiu Beznea <claudiu.beznea@microchip.com>,
	Romain Sioen <romain.sioen@microchip.com>,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 1/5] mmc: sdhci-of-at91: disable selectively clocks on pm runtime
Date: Thu, 31 Dec 2026 18:45:06 +0100
Message-ID: <20261231174601.1011498-2-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094611_961873_E25E93BB 
X-CRM114-Status: GOOD (  19.46  )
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

From: Claudiu Beznea <claudiu.beznea@microchip.com>

SDMMC run-time clock disabling is not supported in newer SoCs, including
SAMA7G54, SAMA7D65 and LAN969x.
Disabling the SDMMC input clocks in sdhci_at91_runtime_suspend() starts by
disabling "multclk", also referred to as gck, and that may trigger the
"GCLK cannot be stopped" silicon erratum [1] which leads to unpredictable
behavior.

Make the clock disabling scenario conditional:
- still enabled for the sama5d2 and sam9x60 compatibles (which are all
  those implemented at present),
- otherwise avoided by default, for subsequent SoC families.

[1] Microchip document DS80001016:
https://onlinedocs.microchip.com/oxy/GUID-CFE060D6-6076-46C0-B8FD-60B6DA382A42-en-US-11/GUID-3205B886-CA92-4E43-9495-A4B882B5DBE0.html

Signed-off-by: Claudiu Beznea <claudiu.beznea@microchip.com>
[Romain: Fix unbalanced clock activation/deactivation]
Co-developed-by: Romain Sioen <romain.sioen@microchip.com>
Signed-off-by: Romain Sioen <romain.sioen@microchip.com>
[Aubin: Rebase before sama7g5 support and edit the commit msg]
Signed-off-by: Aubin Constans <aubin.constans@microchip.com>
Tested-by: Robert Marko <robert.marko@sartura.hr>
Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v3:
* Replace v2's clock management patch with Claudiu Beznea's implementation.
* Pass start_clks to sdhci_at91_set_clks_presets() so it can restore
  presets without enabling clocks that stayed on during suspend.

Changes in v2:
* Introduce a per-SoC option to keep clocks enabled during runtime suspend.

 drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 15 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index 8acf2ddf5885f..c0e73deed3d96 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -39,6 +39,7 @@ struct sdhci_at91_soc_data {
 	const struct sdhci_pltfm_data *pdata;
 	bool baseclk_is_generated_internally;
 	unsigned int divider_for_baseclk;
+	bool pm_runtime_disable_clks;
 };
 
 struct sdhci_at91_priv {
@@ -149,12 +150,14 @@ static const struct sdhci_pltfm_data sdhci_sama5d2_pdata = {
 static const struct sdhci_at91_soc_data soc_data_sama5d2 = {
 	.pdata = &sdhci_sama5d2_pdata,
 	.baseclk_is_generated_internally = false,
+	.pm_runtime_disable_clks = true,
 };
 
 static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.pdata = &sdhci_sama5d2_pdata,
 	.baseclk_is_generated_internally = true,
 	.divider_for_baseclk = 2,
+	.pm_runtime_disable_clks = true,
 };
 
 static const struct of_device_id sdhci_at91_dt_match[] = {
@@ -164,7 +167,7 @@ static const struct of_device_id sdhci_at91_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
 
-static int sdhci_at91_set_clks_presets(struct device *dev)
+static int sdhci_at91_set_clks_presets(struct device *dev, bool start_clks)
 {
 	struct sdhci_host *host = dev_get_drvdata(dev);
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -175,9 +178,16 @@ static int sdhci_at91_set_clks_presets(struct device *dev)
 	unsigned int			preset_div;
 	int				ret;
 
-	ret = clk_prepare_enable(priv->hclock);
-	if (ret)
-		return ret;
+	/*
+	 * Manage clock prepare/enable procedure depending on if the board
+	 * support runtime clock disabling and if we come from the probing
+	 * or restoring procedure (for backup+self refresh).
+	 */
+	if (start_clks) {
+		ret = clk_prepare_enable(priv->hclock);
+		if (ret)
+			return ret;
+	}
 
 	caps0 = readl(host->ioaddr + SDHCI_CAPABILITIES);
 	caps1 = readl(host->ioaddr + SDHCI_CAPABILITIES_1);
@@ -227,13 +237,16 @@ static int sdhci_at91_set_clks_presets(struct device *dev)
 	writew(SDHCI_AT91_PRESET_COMMON_CONF | preset_div,
 	       host->ioaddr + SDHCI_PRESET_FOR_DDR50);
 
-	ret = clk_prepare_enable(priv->mainck);
-	if (ret)
-		goto err_hclock;
+	/* Same clock management as for hclock */
+	if (start_clks) {
+		ret = clk_prepare_enable(priv->mainck);
+		if (ret)
+			goto err_hclock;
 
-	ret = clk_prepare_enable(priv->gck);
-	if (ret)
-		goto err_mainck;
+		ret = clk_prepare_enable(priv->gck);
+		if (ret)
+			goto err_mainck;
+	}
 
 	return 0;
 
@@ -269,9 +282,11 @@ static int sdhci_at91_runtime_suspend(struct device *dev)
 	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
 		mmc_retune_needed(host->mmc);
 
-	clk_disable_unprepare(priv->gck);
-	clk_disable_unprepare(priv->hclock);
-	clk_disable_unprepare(priv->mainck);
+	if (priv->soc_data->pm_runtime_disable_clks) {
+		clk_disable_unprepare(priv->gck);
+		clk_disable_unprepare(priv->hclock);
+		clk_disable_unprepare(priv->mainck);
+	}
 
 	return 0;
 }
@@ -284,7 +299,7 @@ static int sdhci_at91_runtime_resume(struct device *dev)
 	int ret;
 
 	if (priv->restore_needed) {
-		ret = sdhci_at91_set_clks_presets(dev);
+		ret = sdhci_at91_set_clks_presets(dev, priv->soc_data->pm_runtime_disable_clks);
 		if (ret)
 			return ret;
 
@@ -292,6 +307,9 @@ static int sdhci_at91_runtime_resume(struct device *dev)
 		goto out;
 	}
 
+	if (!priv->soc_data->pm_runtime_disable_clks)
+		goto out;
+
 	ret = clk_prepare_enable(priv->mainck);
 	if (ret) {
 		dev_err(dev, "can't enable mainck\n");
@@ -359,7 +377,7 @@ static int sdhci_at91_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(priv->gck),
 				     "failed to get multclk\n");
 
-	ret = sdhci_at91_set_clks_presets(&pdev->dev);
+	ret = sdhci_at91_set_clks_presets(&pdev->dev, true);
 	if (ret)
 		return ret;
 
-- 
2.98.0


