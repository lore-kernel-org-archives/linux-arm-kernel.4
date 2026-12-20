Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2930606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sgtWqrIH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEMqY1rs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=as7hQA3nNPtHJFp+DnbIUUMsX2rGOcnFISqaBpVeCcQ=; b=sgtWqrIHWZbf0M
	HYNx+kweI3nLU8FgkMZEL6+vZ1h+j45+TkgQFuT62hXjvBWodE3smOxvvj4keO5XWPCu6KZMilsfr
	B3xRiiRtbgweLwwyJSiPL+4W4QorpQqcTbGMTI5kMr+gS4uUIupqnGWi9LMhZJihb/3XD1SAZ/Ug2
	dKF2bjF9rAKeeoGvLXN4lmM+F4tR9VU5juV7EFS3Tw+E4YcXBtTW+rqpvF4UV9KneyInVN5SxkWWz
	3Q4YRs3L2qmpm2QM9DUYWEt0TQbot795RBcPrD9uzuHjjrnqyDJuujie41EuqN9/aCucBjcrWLXC6
	ZUzKlvWy8wDHzarwlpGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwX-000000069h0-2Tiy;
	Sun, 20 Dec 2026 12:23:13 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwO-000000069Yi-3NA9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:23:07 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so19794845e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769383; x=1798374183; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=as7hQA3nNPtHJFp+DnbIUUMsX2rGOcnFISqaBpVeCcQ=;
        b=fEMqY1rsnRqrNlFJ5lbyDsLC8IhQouzARKNjuB0v6unpaX68Sum1ETj/Nf+jxe/DA6
         yMnAAWkjMeoZc0OamXO610mOVeNixHD1p+ZlirlWcaEDgTgmC3b+YJCWOeBbgaR/HIxB
         +EyqvoIFZiaStY9Zi0ABGQpngRJc8FugkbyiHE2kC3dFqkDVus1NWHvaW03w41BPMWKX
         8NfQqLYFghmlTswMfcRHG2czro87FSjVGih0l4BHIvI8i0IilecVi+h3Kc/sGjjQSkWD
         pxfIdgE8aOh0ItdRxIyEuhn4BM231MMArW1ouGD4H3M/eJiJWSZWdmGYFYfWfLMJjjMf
         +kPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769383; x=1798374183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=as7hQA3nNPtHJFp+DnbIUUMsX2rGOcnFISqaBpVeCcQ=;
        b=zglbOmtQAkdKg3i1xbm3UQxPDjw+1ZUJgsAajFap/UUTHSifHZtTrcBR0c+rBBaxPG
         b04LRwBNUUORBy/PL4XZh3kLc6RX+TkgyBHiPYJ6DvwUSPOz9/EHWqlxfLFBXAXsx3Fw
         XSewiLhGsFmirE1QA8cKigr5PIj5PjdGkVeqDb90k10UqLgmMdcCxlYMi9jAlo+sguul
         tx4ijxopvD7ghrSAYksGlGeHrD3JvYPqLgY0ocw0bOtkr1ICDdeBTx02BdzT9NCNnMfr
         ZQoTsCsEkd+odULwQhGA7URgOBW+FAgB9BW3LyisVO6NAKgTeg7A0Td4ZQh2Ou58zjfn
         krsA==
X-Forwarded-Encrypted: i=1; AL+hErHBLUZSjOkLfnybueO5nge1USdgBFAC3pq18meJT03FFMwgGyGXRD2NoZTvlhimM1DvNE/fUKZBQUH+hH1zOBgz@lists.infradead.org
X-Gm-Message-State: AB4q+uF5LCgih20qS6AI6INlbrSIoFD8+XvdUmLl239vjstLZcHD9b5C
	KBPBOih40vaQXk8tH9XXoswWLMSyW/CHULymsnsuB3dt4RsiXjz65oi6
X-Gm-Gg: AZFdTZdwGtBCQ0KvzcmHijSf3YaXam9/urIhwG074WrB+UZsABmJ+Oi+P7XcLytUBdh
	sNfR2WLnadfEmiPK/SblBJy0HumBg+FWQHaRsF4NNVW0ewKZnsgo82KuxRc15GumznWliKYBZzj
	8RaMhd2oHqBo2OqAeBrEjzZnPW2bWrBiig85N8gic0XiCPH7mY0fxWFFmxxOnsDn2eecfYD5gMz
	R5aXzYywZZQqI7FobyVE7Ud47qMLOCIaFxZRGPnmA92oOzrhYOJ80HEhQAd5xgf6ltJeDlQLLss
	07CWWa0ma5/ku7nXDqHgrZnnGHM+XLmE9UGAsOT25amBhMwxBu8fgX7NKlguSyhYGSJGR2w6Iex
	IgWzD+z/xSwBvJyOt7M5MLVjfUOjo0rvu7J0RaBSwtPpDxLiGccLFHJSOw7q1RKbobXZympGKsQ
	7187NjdiY3nwPY4qMeaXK/DxLbkrFjBlv1NWmGAVPdPm1+va6NvgRVGRkRvBfYEguMGSAvtRb8A
	dogUFBSUra25qzRvg1CtvTTcM6Ljg/u7bjwyh8uO9+NJ/oE6VmYW1QyKdAOUsI5yDqreMowZkUH
	W5FAH6XFpbERE4LmR/SUXUDSYsh9ornWqWpODUx4sXwa4Ssxw9duNV5TBRLCw3dvo4IM2qrB
X-Received: by 2002:a05:600c:6385:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdbf05ddfdmr20275615e9.2.1797769382895;
        Sun, 20 Dec 2026 04:23:02 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:01 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:21 +0200
Subject: [PATCH v7 07/10] iio: adc: at91_adc: use local struct device
 pointer in probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=5196;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=JfdlFtBt51hmN9it2CvHl3SK5e1qkdSxTu/pFgmug70=;
 b=4O50rb+fUEb3QU2sT1g9btjP6x/PSJSUwWELpYDgBVP1ZLNAR9BnJJFtDkqrGuRxNTHHJ2zqS
 hJct5sFwuyRAZf9kW+OCCtcMu6cXHrf7BqlGVSUNdGCp5mM9AtHZnjp
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042304_918778_066491CE 
X-CRM114-Status: GOOD (  15.35  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining &pdev->dev and &idev->dev uses in
at91_adc_probe() to the local dev pointer, and pass sizeof(*st) to
devm_iio_device_alloc().

The diagnostics that used &idev->dev now use dev: at this point idev has
not been registered with iio_device_register() yet, so its &idev->dev is
not the device that userspace sees, while dev is the parent platform
device that probe() runs for.  Using dev unifies the device pointer used
across probe().

While at it, reshape the devm_request_irq() calls.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 39 ++++++++++++++++++---------------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 565709010ae5..b4c9bff27941 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1004,13 +1004,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	struct at91_adc_state *st;
 	u32 reg, prop;
 
-	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
+	idev = devm_iio_device_alloc(dev, sizeof(*st));
 	if (!idev)
 		return -ENOMEM;
 
 	st = iio_priv(idev);
 
-	st->caps = device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(dev);
 	if (!st->caps)
 		return -ENODATA;
 
@@ -1051,7 +1051,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
-	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
+	dev_info(dev, "Resolution used: %u bits\n", st->res);
 
 	st->registers = &st->caps->registers;
 	st->num_channels = st->caps->num_channels;
@@ -1065,7 +1065,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, idev);
 
-	idev->name = dev_name(&pdev->dev);
+	idev->name = dev_name(dev);
 	idev->modes = INDIO_DIRECT_MODE;
 	idev->info = &at91_adc_info;
 
@@ -1084,24 +1084,22 @@ static int at91_adc_probe(struct platform_device *pdev)
 	at91_adc_writel(st, AT91_ADC_IDR, 0xFFFFFFFF);
 
 	if (st->caps->has_tsmr)
-		ret = devm_request_irq(&pdev->dev, st->irq,
-				       at91_adc_9x5_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+		ret = devm_request_irq(dev, st->irq, at91_adc_9x5_interrupt, 0,
+				       dev->driver->name, idev);
 	else
-		ret = devm_request_irq(&pdev->dev, st->irq,
-				       at91_adc_rl_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+		ret = devm_request_irq(dev, st->irq, at91_adc_rl_interrupt, 0,
+				       dev->driver->name, idev);
 	if (ret)
 		return ret;
 
-	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
+	st->clk = devm_clk_get_enabled(dev, "adc_clk");
 	if (IS_ERR(st->clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(st->clk),
+		return dev_err_probe(dev, PTR_ERR(st->clk),
 				     "Could not prepare or enable the clock.\n");
 
-	st->adc_clk = devm_clk_get_enabled(&pdev->dev, "adc_op_clk");
+	st->adc_clk = devm_clk_get_enabled(dev, "adc_op_clk");
 	if (IS_ERR(st->adc_clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(st->adc_clk),
+		return dev_err_probe(dev, PTR_ERR(st->adc_clk),
 				     "Could not prepare or enable the ADC clock.\n");
 
 	/*
@@ -1113,14 +1111,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	adc_clk = clk_get_rate(st->adc_clk);
 	adc_clk_khz = adc_clk / 1000;
 
-	dev_dbg(&pdev->dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
+	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);
 
 	prsc = (mstrclk / (2 * adc_clk)) - 1;
 
 	if (!st->startup_time)
-		return dev_err_probe(&pdev->dev, -EINVAL,
-				     "No startup time available.\n");
+		return dev_err_probe(dev, -EINVAL, "No startup time available.\n");
 	ticks = (*st->caps->calc_startup_ticks)(st->startup_time, adc_clk_khz);
 
 	/*
@@ -1146,7 +1143,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	/* Setup the ADC channels available on the board */
 	ret = at91_adc_channel_init(idev);
 	if (ret < 0)
-		return dev_err_probe(&pdev->dev, ret,
+		return dev_err_probe(dev, ret,
 				     "Couldn't initialize the channels.\n");
 
 	init_waitqueue_head(&st->wq_data_avail);
@@ -1160,12 +1157,12 @@ static int at91_adc_probe(struct platform_device *pdev)
 	if (!st->touchscreen_type) {
 		ret = at91_adc_buffer_init(idev);
 		if (ret < 0)
-			return dev_err_probe(&pdev->dev, ret,
+			return dev_err_probe(dev, ret,
 					     "Couldn't initialize the buffer.\n");
 
 		ret = at91_adc_trigger_init(idev);
 		if (ret < 0) {
-			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
+			dev_err(dev, "Couldn't setup the triggers.\n");
 			at91_adc_buffer_remove(idev);
 			return ret;
 		}
@@ -1179,7 +1176,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	ret = iio_device_register(idev);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Couldn't register the device.\n");
+		dev_err(dev, "Couldn't register the device.\n");
 		goto error_iio_device_register;
 	}
 

-- 
2.56.1


