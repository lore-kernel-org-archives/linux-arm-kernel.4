Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA07606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ku5uZUgu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+OoNeBe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=; b=Ku5uZUgufRyHTZ
	rSUFUtRuXsD7KH02T589GYqHJt9wW+CHW4HA50uxD+1eHrGybtKaHG/yErvihg9VmxfX2UvqOHh74
	1CogcdhuYKwGO/VJL+cf4If9qG0DT/PDFNwPny/EyFauNDjiBvdvNcIhzQiyW02HgIxU8UB0iE7NI
	NRUTR/Y+Wtg44PcyUbCIENgMou9TYrwiyWd78ukSosw+DOpLpu4jqVEXcyx8/ocXw8etnKUvQyiUv
	i9naNnBGZQ+0v2eYTMr2iNIJK2/yXIr1MWOYDHXcLuYSPpLE3N8+TOhJftNymBQM6nQIYsdyg5hOj
	cD/vIA4ANshLX8igeAtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgi-0000000FSs5-0khw;
	Thu, 03 Dec 2026 17:33:48 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgd-0000000FSnH-3zi0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:42 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so146485e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319218; x=1796924018; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
        b=c+OoNeBelVzdl7aaN5Y7xqNP216/CNwrrUBAqBqRW/BU04PjJkkElmgvPKuRilFSWt
         lwC2VpGwF38kZsotuFXsliIKIonNDcGwbexOi7vmf+b0v5nqbn41JGkGGG4PqvuW8eoa
         ZU7fAV+eUwE/J9sCgsrutAZwttA9mDfSL966Eyziqu5QJqSVBZcp9x2oechILx5nhVk+
         WoQ/Ii3YXexX+/iW2rZ60J4QXJp8uWpNdDCtilU4dQshCaO8GQU23Iuwr9lAYDApFO7O
         vNZCXYP3hR1KtdutTYCeEWGKKt71BLpPMf+B02oGaXq1sxdyKmxd75fcp+xonhjEn9/q
         xeog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319218; x=1796924018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iu8XMUPNqiSfje3PNtu41S7LelUuj7ndSbDM3jrt8To=;
        b=h8pZj6xBViR4ckZpthS1eIecog7cjaJczKNE8LmC2FL+OEzbPyo87a6PdaiAfvfH0J
         3lK+w/8v4A8nKNiulFskcaim4sMWx0dE721oe/dXTmRQSZOcro15BosNPuzFeG2AK/BI
         iIP84zgp/WLhc/+o/CnNiDvDkMb93fFqvGQ9Nm+HSSeRbGvHDN/8sHI3+AKzH9gw4amk
         CJ6azMwUd30jGefC6FtMx6PCd9abX43D8MaXlu+A4ovf8YVJ1FbEZMZoO00ti9RnDCVk
         N3ss9nZ1jzxKHI0eXhufxhcXoVf4yIJ8LF5bLb5HOfqCiWNtYn4OMUagD0rbBBTnz2Lf
         TZCA==
X-Forwarded-Encrypted: i=1; AL+hErFF4AEeCYv0dcgnZiIPAVOxLP6Kd1+WtDLQpfU8ah7npIvQcy80R3gHvyDnfxY1C++eARSlETewjQbWFC8ikeLe@lists.infradead.org
X-Gm-Message-State: APuU4Z/nIGS1yXjTvucl+3V6zcTlAaun2MEamcdpswYZmX/nurEZoflg
	BVLELFt99aAYr+yeUQafl7fLhNOFF4lEfuQ9ocTl372UmxQeGcXSRo6V
X-Gm-Gg: AZFdTZdJOl0GdH5hhXWHRYEdUxisFUQs0jmPXrHEw/dWccFpHi80OpadJJ0pVfQIjKu
	ESv69M9DqUtMz8oqTeVbZySUcXl0P3uksXvqkVue+H8Z4xWdzeEK78eWPRPOeQylTH98RXn6pWD
	4yxyMelVzYB26jRM6F/H8F51jawjt4zp0iMDnweUzHf2wBgLq8i3t/TtLPWbNfGnJHLLjVjlUaB
	MB2G/vGDFdwbm4gM7AneWx09836XUR8d4DK19oYBwvIu9fleOnheczZI72fZljtoIvLVNivvIN5
	so+ff4Fn4JxeM0lqHdsNT2XUmbD1ulPzmq9suHFmIxQqIdB+fCd4r2j9cH+Cq94VZ8Gk6wYq4lr
	Wdoya6dsBLvCPyXVz5sFgYDWmPY6nMAM0EQr0x78zTr+8I+QNAUpq9jkxo3A2vUFx7nvMBwrnj7
	znpoKzRC65Biz5CF7x031WQgdyNPg6awr7ucMjYQ/1gty4/KrtiefPVV9iZ95+qZ0weJqV932yd
	9Wmi1fqbfWOh0lav67j6HORPPblHlSjRNpB1vjPY28Q2198FB2umBUDnM69fbzceGUboKr5G5bg
	goEj0ZNJQapA9xGVhGeWNyLwbs2ezeV9hrjIo7THpmiK145Ni33K
X-Received: by 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr483763835e9.15.1796319218134;
        Thu, 03 Dec 2026 09:33:38 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:37 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:09 +0200
Subject: [PATCH v6 5/8] iio: adc: at91_adc: use local struct device pointer
 in probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=4812;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=rYD3qIrBz2/dEsdAm3Yp8CUAxmwrNxiXAyZgSP3llco=;
 b=pjP+CXpVTLHN/iyFf/gQiVU/0K/T6teZXgH/8UkUA0jTdBc6EMMbdRaJvuuVEces2huUt4HaX
 yUnnx5EJ8uSCwtfMSzp/CnwmQSCeSW7rRSjsOC0DvuDaobSHlLsKZYY
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093340_035423_2AB0CE09 
X-CRM114-Status: GOOD (  13.96  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining &pdev->dev and &idev->dev uses in at91_adc_probe()
to the local dev pointer, and pass sizeof(*st) to
devm_iio_device_alloc().

Diagnostics that previously used &idev->dev now use the platform device.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index cbaad9473239..2d49fb98fa47 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1010,13 +1010,13 @@ static int at91_adc_probe(struct platform_device *pdev)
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
 
@@ -1054,7 +1054,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
-	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);
+	dev_info(dev, "Resolution used: %u bits\n", st->res);
 
 	st->registers = &st->caps->registers;
 	st->num_channels = st->caps->num_channels;
@@ -1068,7 +1068,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, idev);
 
-	idev->name = dev_name(&pdev->dev);
+	idev->name = dev_name(dev);
 	idev->modes = INDIO_DIRECT_MODE;
 	idev->info = &at91_adc_info;
 
@@ -1087,24 +1087,24 @@ static int at91_adc_probe(struct platform_device *pdev)
 	at91_adc_writel(st, AT91_ADC_IDR, 0xFFFFFFFF);
 
 	if (st->caps->has_tsmr)
-		ret = devm_request_irq(&pdev->dev, st->irq,
+		ret = devm_request_irq(dev, st->irq,
 				       at91_adc_9x5_interrupt, 0,
-				       pdev->dev.driver->name, idev);
+				       dev->driver->name, idev);
 	else
-		ret = devm_request_irq(&pdev->dev, st->irq,
+		ret = devm_request_irq(dev, st->irq,
 				       at91_adc_rl_interrupt, 0,
-				       pdev->dev.driver->name, idev);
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
@@ -1116,13 +1116,13 @@ static int at91_adc_probe(struct platform_device *pdev)
 	adc_clk = clk_get_rate(st->adc_clk);
 	adc_clk_khz = adc_clk / 1000;
 
-	dev_dbg(&pdev->dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
+	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);
 
 	prsc = (mstrclk / (2 * adc_clk)) - 1;
 
 	if (!st->startup_time)
-		return dev_err_probe(&pdev->dev, -EINVAL,
+		return dev_err_probe(dev, -EINVAL,
 				     "No startup time available.\n");
 	ticks = (*st->caps->calc_startup_ticks)(st->startup_time, adc_clk_khz);
 
@@ -1149,7 +1149,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	/* Setup the ADC channels available on the board */
 	ret = at91_adc_channel_init(idev);
 	if (ret < 0)
-		return dev_err_probe(&pdev->dev, ret,
+		return dev_err_probe(dev, ret,
 				     "Couldn't initialize the channels.\n");
 
 	init_waitqueue_head(&st->wq_data_avail);
@@ -1163,12 +1163,12 @@ static int at91_adc_probe(struct platform_device *pdev)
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
@@ -1182,7 +1182,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	ret = iio_device_register(idev);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Couldn't register the device.\n");
+		dev_err(dev, "Couldn't register the device.\n");
 		goto error_iio_device_register;
 	}
 

-- 
2.56.0


