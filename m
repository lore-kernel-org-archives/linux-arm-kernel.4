Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0F9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+vpjQHb;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L1J9kWSi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=; b=X+vpjQHb2xMvK+qDkAlXOkyhiu
	Feb1AaflJideAMP3GbNyVwKYhNtElcvrAfOrbYWpkiOIDYRlALXo3EctPd5JbXtDWH3c+Hu/A0pB3
	9xvYhnIPV9xIPVznpc2psUjJmOwZcDcdGw6hzGe8AvyM3AE6/fI5bycRCBnBWAlelO3kWK8ltMB9c
	sHRIFn31Ml1me3vqMcJIbCroUkcBXTxkAj49vEjvtqS4aUY2mZlZltRW/xfk1yYmtJ+7+1BiWYdd3
	49sGdIhzvzU5L8nI2OsWu0aHI7PHLMbV8JMmjnNaouFp/uwiDRIaLDTJda5zhxhkrp2FnyVU0ttoY
	xf9/+5bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0O-000000002yq-2Q5v;
	Thu, 17 Dec 2026 18:15:04 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0G-000000002sm-2PQc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:14:57 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-386a65fca25so1252549eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531295; x=1798136095; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
        b=L1J9kWSi8ENbXDbNNPHh9g0posGgKMrLfcyuyeWVAHSlVOxoxKF0yAua4G3zRic4jY
         6yfVUgrOus80q0OPKb8skEsxwZo6UNQ63YCdSNQ4MhYlJEgdQQSv+6KGNUddEFC6TSgt
         oBwqrDIlLfFU6NOhYqFRToXg5WHxsQPIlATTHlL35Y1dhBdGFvtuQ4Mv7Aucl7/gPem2
         VTSeOKuMP8xW7+0X4iIfPdBxGcrdEg0LTzeS2Wgg7lw2hbnXjLPXeLXFP0YlQWl5XrE0
         lAObDSUZOy6DIvICkiipyqMTK/2leOWn3833NyR96Cmd34+SZDJh7zl5ihnwg4G/sBwL
         N07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531295; x=1798136095;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
        b=B1DnnEbfB9ioU6g5y13it7ATgrhAyfvk+kvdZL369O7U6rZwiJEG0/pPM94gAZTAKt
         rp8UTSa8subZdi5kUQrgMIMM51r5oTQkYYi4UwxgxTqruJL/i8eNnickz529YrRT5cgQ
         ehgt6HhIk5xSmbFdr3MJWjVAsA/0tx8+ew+3c2MLHgr4C/sGRh566dpd9qPlcky6FNj+
         OGmeCGa7h7vTt9jQ9ww7Jy28R2+mMDI8Jh+RC6EDixA6ub/OCt5N2J/e4jx1dQQEoO3y
         dz/LL9GlSyODHMQ5KivpRh1xleVt4FT5h2fqi4YE/BUN8+n6lYW5pZDNFAeeNL6LXw5M
         AwQg==
X-Forwarded-Encrypted: i=1; AL+hErG3Dny6XZrMu3yLbgH20KDVVDr/Ug964HsLj8B3gfD/rWC16Cvago0rWF6buWdh9WK7xIqDPAoppLXCRqz8b7ok@lists.infradead.org
X-Gm-Message-State: AB4q+uH4S+tT28nQi6WibPI6Xp3mxOQn/VLK9m/mekVGrjX2enPhuvLA
	UDCb/kyG/TStSHxJ9KdHOnk3YTSvz8ZuvRJbOjU5oV/XekcTs4Or/PnQSSV6vWF07giQFq/P9Qy
	G0+HG8RIR3x7AIA==
X-Received: from dli21-n2.prod.google.com ([2002:a05:7022:295:20b0:1b7:716d:d4a9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6da0:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a71e5709bmr3666232eec.0.1797531294822;
 Thu, 17 Dec 2026 10:14:54 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:52 GMT
In-Reply-To: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Message-ID: <1797531292.series_1_spi_aspeed.v2.01.elbadrym@google.com>
Subject: [PATCH v2 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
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
X-CRM114-CacheID: sfid-20261217_101456_614267_48A95A84 
X-CRM114-Status: GOOD (  15.16  )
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

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each passing divider overwrites best_freq, calibration
performed on slower dividers is discarded whenever a faster divider
succeeds.

In addition, both aspeed_spi_calibrate() and
aspeed_spi_ast2600_calibrate() initialize fread_timing_val to 0 and write
the entire timing compensation register on every trial. If a slower
divider passes and a subsequent faster divider fails, the faster
divider's sweep clears the timing field that was just calibrated for the
slower divider, leaving the slower divider active with a zero timing
field (for example, on an AST2700 EVB at 200 MHz HCLK with
spi-max-frequency = 100 MHz, HCLK/3 passes with 0x9c and HCLK/2 fails,
leaving ctl 0x406c0e41 (HCLK/3) with timing 0x000000fd instead of
0x00009c00). This affects AST2400, AST2500, AST2600, and AST2700 alike.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior and avoiding redundant
sweeps.

Fixes: eeaec1ea05c0 ("spi: aspeed: Calibrate read timings")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB
---
Changes in v2:
- Refined commit message to note clearing of the slower divider's
  calibrated field across AST2400-AST2700 (including Cooper's AST2700 EVB
  example).
- Added Fixes: eeaec1ea05c0 and Cooper's Reviewed-by / Tested-by tags.

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b5..8c7bdf24e 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1408,8 +1408,8 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 			     golden_buf, 0x100);
 #endif
 
-	/* Now we iterate the HCLK dividers until we find our breaking point */
-	for (i = 5; i > data->hdiv_max - 1; i--) {
+	/* Iterate from fastest to slowest HCLK divider and stop at first pass */
+	for (i = data->hdiv_max; i <= 5; i++) {
 		u32 tv, freq;
 
 		freq = ahb_freq / i;
@@ -1420,11 +1420,12 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 		tv = chip->ctl_val[ASPEED_SPI_READ] | ASPEED_SPI_HCLK_DIV(i);
 		writel(tv, chip->ctl);
 		dev_dbg(aspi->dev, "Trying HCLK/%d [%08x] ...", i, tv);
+		exec_calib = true;
 		rc = data->calibrate(chip, i, golden_buf, test_buf);
-		if (rc == 0)
+		if (rc == 0) {
 			best_freq = freq;
-
-		exec_calib = true;
+			break;
+		}
 	}
 
 end_calib:
-- 
2.98.0.rc2.307.g244b56dba8-goog

