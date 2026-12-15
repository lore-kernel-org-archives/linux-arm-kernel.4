Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571B6606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTHgKiu5;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ghsJ5bhH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=; b=KTHgKiu5tgebF80/5K5Qfyma8O
	vNRq96pLWSwz+LrxFtTE/BlXsc8J0T35fP/Cg/cLGIcOTDS44xm9fb3z4WdmKNAPaGg8cFDKOngOP
	jjLsIJ/W01IOIZxgMP89zEaf5EN065Ttlx6UzMfjy604uCccedYXVF3d12ViS51RquiAoWX+hbuSZ
	GwRlM7ZSYzlCGT4lUUaZJaS6UIAfUAnX6j6PQrqrQNpczKmLb7XTUBPAA3Bkm4P+Y5ivAvPK7JUVb
	wHJa27UxkkPIuTYmmTjb4CiCfzS7cGtWnzJDhor8qzb7koAov5CsOFPHeRpyjmTKChwB/bELjgXZn
	GjiITtIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2i-0000000BdzS-0zjv;
	Tue, 15 Dec 2026 21:26:40 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2b-0000000Bdv1-2xeV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:26:35 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1454325eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369992; x=1797974792; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
        b=ghsJ5bhHPwNfCvaE8rkZP/bOGAbHZX89v/NtZ2bdt0ZxJwwM1csryuvVaplvIAEVWy
         2MdeN8IX8kQId/rPJxHrkW2ztivUTfgdE28Q2F+sflZ1Vg8u4cggMRe1VQJCfrlzUyV9
         njMKGQvfj1LJfRiHITLevDPw+SRIWoHobg9fpfV/fe4rG5i3v9pa+xaTjCG/J26h8HQf
         o/IPff/fM4uZMxqzSh0S7zVlB8eE8TBBre63fgP9kYJUnww1Th0B01dlrgUIKkWuM+3K
         51nIBMkP4PA2gMezMFdmf4hCERP1y4qWZ+RoVcOiLSNS8t3jdoMlknXebJ1dvLL7pOYz
         zYoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369992; x=1797974792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
        b=jnOX0EabfMuEH2wKJqj+MS+4diKwvvZJpR53TUXOTNwcAxXc/u42kEKdVwnyebcHdJ
         AnEZHT87I8wvG00HlXH0BPrNiIpLarNnuyXBQlWMMEpMP3YheFHyeY8ycA+KtRZXt99Y
         PB5M7pNwp3NYE9Cag0gi0PMK8x62LnzydtVbrB5qMzWJLKXX/nKaOOoG0mcKSaXIpmYU
         AhZkcnMsPDNwl3Ux5jojGTt1B985htegT4kFEISRokLC9nl3hgVBrQBbtPxkb9mG/D6S
         UbPO1bNSBTdRgeXlKBiLMw+IC2gByPhb76uX+SBVBrtK8GSFZ5U0p2maxxfynWV7k45D
         OJcg==
X-Forwarded-Encrypted: i=1; AL+hErHeLd5yFb6bf4O8wJ5t8ken5jfuU4RDzX/6Unyl7Gl3Jn3bRFIHANwXKy1sez3tPow0RfFXHKd1E5nY0qR2UqFW@lists.infradead.org
X-Gm-Message-State: AB4q+uH58Senr4L7HRk0dqyB0XgKMTnZamaNTTfXE6ON439FViZAtytp
	VL51jfRyzCm/wgRVRmJNRbb9Z1S+k5rj5GD4nXOboijgOHYRTdQzZ8sokBjxx1Mu/7tvhXl/N0b
	OROfUjIcHDSwryw==
X-Received: from dycmc26-n1.prod.google.com ([2002:a05:693c:221a:10b0:387:48a0:a074])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:72cd:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a543485c7mr874693eec.30.1797369991663;
 Tue, 15 Dec 2026 13:26:31 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:39 +0000
In-Reply-To: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Message-ID: <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
Subject: [PATCH 2/2] spi: aspeed: Avoid 10x repeated reads per grid point
 during AST2600 2D sweep
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_132633_765380_79CAC52B 
X-CRM114-Status: GOOD (  17.36  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
sweep reads up to 15.94 MiB (16.71 MB) from SPI NOR over AHB MMIO
synchronously during probe, adding hundreds of milliseconds to boot time.

Factor out aspeed_spi_check_reads_n() taking a repetition count. Use a
single 16 KiB verification pass per point during the 102-point 2D window
scan to map passing intervals, then verify the chosen midpoint with the
full 10-pass aspeed_spi_check_reads() check before accepting the timing
setting (~1.75 MiB total per divider, an ~89% reduction per divider and
94.5%-97.3% when combined with descending divider search).

If the chosen midpoint fails the 10-pass verification (for example due to
a transient single-pass false positive skewing a passing interval), clear
that entry from calib_res[][] and re-select the next best passing window
instead of prematurely discarding the entire HCLK divider. If no 10-pass
verified midpoint exists, restore TIMING_REG_AST2600(chip) to its
pre-calibration value before returning -1.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n),
  validated calibration/retry invariants via ASan/UBSan host tests, and
  boot-tested backport on emulated AST2700 50 MHz QEMU target; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 54 +++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index 8c7bdf24e3..183b7ccb15 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1142,12 +1142,13 @@ static u32 aspeed_spi_segment_ast2700_reg(struct aspeed_spi *aspi,
 
 #define CALIBRATE_BUF_SIZE SZ_16K
 
-static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
-				   const u8 *golden_buf, u8 *test_buf)
+static bool aspeed_spi_check_reads_n(struct aspeed_spi_chip *chip,
+				     const u8 *golden_buf, u8 *test_buf,
+				     unsigned int count)
 {
-	int i;
+	unsigned int i;
 
-	for (i = 0; i < 10; i++) {
+	for (i = 0; i < count; i++) {
 		memcpy_fromio(test_buf, chip->ahb_base, CALIBRATE_BUF_SIZE);
 		if (memcmp(test_buf, golden_buf, CALIBRATE_BUF_SIZE) != 0) {
 #if defined(VERBOSE_DEBUG)
@@ -1160,6 +1161,12 @@ static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
 	return true;
 }
 
+static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
+				   const u8 *golden_buf, u8 *test_buf)
+{
+	return aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 10);
+}
+
 #define FREAD_TPASS(i)	(((i) / 2) | (((i) & 1) ? 0 : 8))
 
 /*
@@ -1502,6 +1509,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 	int delay_ns;
 	u32 shift = (hdiv - 2) << 3;
 	u32 mask = ~(0xffu << shift);
+	u32 orig_timing_val = readl(TIMING_REG_AST2600(chip));
 	u32 fread_timing_val = 0;
 	u8 calib_res[6][17] = {0};
 	u32 calib_point;
@@ -1514,7 +1522,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 
 		/* no DI input delay first  */
 		writel(fread_timing_val, TIMING_REG_AST2600(chip));
-		pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+		pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 		dev_dbg(aspi->dev,
 			"  * [%08x] %d HCLK delay, DI delay none : %s",
 			fread_timing_val, hcycle, pass ? "PASS" : "FAIL");
@@ -1530,7 +1538,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 			fread_timing_val |= delay_ns << (4 + shift);
 
 			writel(fread_timing_val, TIMING_REG_AST2600(chip));
-			pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+			pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 			dev_dbg(aspi->dev,
 				"  * [%08x] %d HCLK delay, DI delay %d.%dns : %s",
 				fread_timing_val, hcycle, (delay_ns + 1) / 2,
@@ -1541,22 +1549,30 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 		}
 	}
 
-	calib_point = aspeed_spi_ast2600_optimized_timing(6, 17, &calib_res[0][0]);
-	/* No good setting for this frequency */
-	if (calib_point == 0)
-		return -1;
-
-	hcycle = calib_point / 17;
-	delay_ns = calib_point % 17;
-
-	fread_timing_val = (TIMING_DELAY_DI | hcycle | (delay_ns << 4)) << shift;
+	while ((calib_point = aspeed_spi_ast2600_optimized_timing(6, 17,
+								  &calib_res[0][0])) != 0) {
+		hcycle = calib_point / 17;
+		delay_ns = calib_point % 17;
 
-	dev_dbg(aspi->dev, "timing val: %08x, final hcycle: %d, delay_ns: %d\n",
-		fread_timing_val, hcycle, delay_ns);
+		fread_timing_val = (TIMING_DELAY_DI | hcycle | (delay_ns << 4)) << shift;
+		writel(fread_timing_val, TIMING_REG_AST2600(chip));
+		if (aspeed_spi_check_reads(chip, golden_buf, test_buf)) {
+			dev_dbg(aspi->dev, "timing val: %08x, final hcycle: %d, delay_ns: %d\n",
+				fread_timing_val, hcycle, delay_ns);
+			return 0;
+		}
 
-	writel(fread_timing_val, TIMING_REG_AST2600(chip));
+		/*
+		 * Reject an unstable midpoint and retry selection on the
+		 * remaining passing intervals before discarding this divider.
+		 * Column 0 records no-DI delay, so DI delay d maps to d + 1.
+		 */
+		calib_res[hcycle][delay_ns + 1] = 0;
+	}
 
-	return 0;
+	/* No good setting for this frequency; restore prior timing register */
+	writel(orig_timing_val, TIMING_REG_AST2600(chip));
+	return -1;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


