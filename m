Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5185606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=niTOHKTD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o+bWa+iQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=; b=niTOHKTDnbXrdU9M7DUGWaks+Y
	ZxjEBU1huZ6NlkGQ/d2KUO2WwftLn4sRqwlzuUqTCSZ5D2F+P8eln/Dht0c6Yn5JGrSnCADZm4FGA
	8Av1yjqsz14lNMYsPwf710xK4Tu7jPHfuzrOehEYY/v5VVgBjJ73Tx1+71792EhNtMFi5anvAsJls
	wj8HiwEwTYjbNlHtJEVCB7s5tZIND7cdtnN0EBqJe4B3m74BceVPytheMubSyo21+nHk6xsyazz3o
	8rvjhRIpABg9M7rfe1ZnDF8pQAgPzbrUWEGdl/T/NCyRJNn/J8Y1EHtQONNGjKnDpPj6lwIlHOmHS
	M75YNI7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0O-000000002z0-2o9H;
	Thu, 17 Dec 2026 18:15:04 +0000
Received: from mail-ot1-x348.google.com ([2607:f8b0:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0J-000000002uC-0uJn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:15:00 +0000
Received: by mail-ot1-x348.google.com with SMTP id 46e09a7af769-862b952fb06so585125a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531297; x=1798136097; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
        b=o+bWa+iQk5VwZLP1yFOujC1oZQAMMuFuTgngM2i0afRgnG2+VYYMpFQnlOziF0llkH
         bA0uw2UMs6chPmD6SYUf3wtY1yg+kp3ETNIe+9TQpXMbAWh+W0hcgwUpIR/rDTHfInAQ
         UTpRFoBPWYPQdKR+SDAHRhOBqUlZXsraUrD/dGOJAGBJ5wQck/OES1mY15H6K9Q10TiQ
         R60PrC6d3Rxg/dh+bGZFU9BmLWprCLzylwtQZCIB5FZMIY6ryT3Cccj+dNLWkuPyyiSN
         FRDUO6c4tD2ffVTYC73gzTfs3C1sOXfVFs7ThAJ1gQ1KKywUJwRy4U736PZiPlKoAzr4
         jKeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531297; x=1798136097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
        b=bA1hk6IiET+4unKKYfcXzD0M/mPj+wciESx63WCBPEyR6rukrEvyzsw5nRv+gE1R/G
         82jYaPQc2HGnBkhH0Et2Q+R/rndn5IvGHK30+aZyctg1t1iM5wMPff3+08PCKrDS7aDJ
         cZIfpOzNjkLTqxCgurUFMwPdj2sT++1PpKLq7AesM74jJneVjn+zC81w+Kjy3SZuYK4y
         Okhu0pPOP++FZiBH+uJLWKeIf6mHIxIYyGq9GpuRJq1fHsI3aWQ4M66Arjq9bVJRLJBk
         ZBAf2VEB9AOaHlSwDnGLCEOkJTc8kbEBN7jjrIkg7hHv9uf2etCwQj4vGQ3Q+oHX2mh1
         7ZdA==
X-Forwarded-Encrypted: i=1; AL+hErFcZ7giUgquZjSld18CFxdE7Iu1mGmpJBGmMBiOxkI/EFCBgbFOacllJ8Fki//Exet6ClqmI9ewgwYCXS3AopVE@lists.infradead.org
X-Gm-Message-State: AB4q+uFlfnSsOFDs0f5YoOuBWaRoIFTQP1sBLAoyeKzx0vHCyowCkoMs
	ItiKpL0xnypmgG4ta9khnVp+7jlgPJpvaZR6yNvA1Y/JbFPridoLLxtJECoYgubcGbazbVHzyQq
	uVJAP5bDHogBwrQ==
X-Received: from otgd2-n2.prod.google.com ([2002:a05:6830:70c2:20b0:865:81a4:64d8])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6830:b14:b0:863:6bf9:dde8 with SMTP id 46e09a7af769-86630498be4mr1886066a34.21.1797531297278;
 Thu, 17 Dec 2026 10:14:57 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:53 GMT
In-Reply-To: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Message-ID: <1797531293.series_1_spi_aspeed.v2.02.elbadrym@google.com>
Subject: [PATCH v2 2/2] spi: aspeed: Avoid 10x repeated reads per grid point
 during AST2600 2D sweep
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
	"=?UTF-8?Q?C=C3=A9dric_Le_Goater?=" <clg@kaod.org>, Mark Brown <broonie@kernel.org>, 
	Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_101459_286633_A575174F 
X-CRM114-Status: GOOD (  12.94  )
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
sweep reads up to 15.94 MiB from SPI NOR over AHB MMIO synchronously
during probe, taking seconds per flash on real hardware.

Factor out aspeed_spi_check_reads_n() taking a repetition count, keeping
aspeed_spi_check_reads() at 10 passes for AST2400/AST2500, and use a
single 16 KiB pass per point during the AST2600/AST2700 2D window scan.

Measured calibration time per flash on AST2600 EVB and AST2700 EVB
(200 MHz HCLK, combined with descending divider search):

  AST2700 EVB,  50 MHz: 2.72-2.81 s -> 0.23 s
  AST2700 EVB, 100 MHz: 3.67-3.75 s -> 0.38 s
  AST2600 EVB,  50 MHz: 2.02-2.18 s -> 0.19 s
  AST2600 EVB, 100 MHz: 3.12-3.26 s -> 0.15 s

Comparing 16 KiB x 10 against 16 KiB x 1 across 1020 grid points on both
boards showed only 1 differing point (which also varied between two
baseline boots) and identical selected timing midpoints in every case.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB
---
Changes in v2:
- Dropped the post-scan 10-pass verify-and-retry loop per Cooper's
  suggestion for simplicity.
- Added Cooper's AST2600/AST2700 EVB benchmark numbers and
  Reviewed-by / Tested-by tags.

 drivers/spi/spi-aspeed-smc.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index 8c7bdf24e..8f3be7802 100644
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
@@ -1514,7 +1521,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 
 		/* no DI input delay first  */
 		writel(fread_timing_val, TIMING_REG_AST2600(chip));
-		pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+		pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 		dev_dbg(aspi->dev,
 			"  * [%08x] %d HCLK delay, DI delay none : %s",
 			fread_timing_val, hcycle, pass ? "PASS" : "FAIL");
@@ -1530,7 +1537,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 			fread_timing_val |= delay_ns << (4 + shift);
 
 			writel(fread_timing_val, TIMING_REG_AST2600(chip));
-			pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+			pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 			dev_dbg(aspi->dev,
 				"  * [%08x] %d HCLK delay, DI delay %d.%dns : %s",
 				fread_timing_val, hcycle, (delay_ns + 1) / 2,
-- 
2.98.0.rc2.307.g244b56dba8-goog

