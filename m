Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104A8606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wAT2qoXE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asEqDlQC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=54Cb8WvzWmMPZpKTr4R6uWCqqg+87Yd1zT79R0IIsWQ=; b=wAT2qoXEsIs16x
	jGcCP2wvx4RK7/WrMA9KTsG9sFO5OW3f3xmGQR8ROhy5LOik0jN0YFn5oCoo/ClsxdgWdNNsg+6iu
	N8CIhDzcvJ20sUXmm0LDuK4cIImeKulQfbhBvedZMNRpylFapq51X8bbUGSoxYJo1HjwLhEvCLvEL
	daFyprBW1TqZXcG/wdqPHhV5BZIqRgdJ8bNo4LgvAFaAK5w4KXvPEaIs/qY8UWoNS/L/8tmP9Sggr
	8f8tDizCwKHfkE2xpVwqnEkcGYDmfxQq96/iAj1QNYOvQfwe8JkrELaXQzPILWmtmNJK6AY8XV7kQ
	fJYEZo+CoDaQtQfVfe6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwX-000000069hl-3sj8;
	Sun, 20 Dec 2026 12:23:13 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwT-000000069cf-0V5o
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:23:10 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so2155545e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769387; x=1798374187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54Cb8WvzWmMPZpKTr4R6uWCqqg+87Yd1zT79R0IIsWQ=;
        b=asEqDlQCuCdACe1ah0JV6eI6LpQ8TaWVK6BWwUvDuf7xEpW+oUszV+toD8hTiitWf7
         ruSVbgtbZtRl82Z9PwBPRkkD+kPM2u+B3ZIJCS/nkDORjMLBr6/cxlRoaebQJWu7v5Ct
         VXlzJQN/rgFMWM8tdDi2Urn+ci2AHYg+jdYo88+bWSVSVk4+Pu87nHyxRS/FbVz/Locs
         lvjItKgoEGguFhj1L50bUes+rXbiYKqqpAE8s4QxcA0qtA/3qNtmSgSOZRozg2LyJKWB
         yzb4nRmOGhJ9S6fWbMeXmkdmK14N6pXFcnSQLDcrPDTCAdXdbJU1Rl5PCVSQBV+cSx0M
         Q98A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769387; x=1798374187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54Cb8WvzWmMPZpKTr4R6uWCqqg+87Yd1zT79R0IIsWQ=;
        b=JqcCDr9fqXzWyetNJMUU7MtLnvsKs/qdSOPtfZYLrOWh48WXpPa4jseB81YdylkEMX
         UZYdIvXXweoUY503lOp3qr4nUSz4uLDVQYgwLBKAgLiouToE3AjW8llMvCIWcV9rR3T/
         alJoZOlXS0uZ3kwDy2ARwwfU/f02O/ao48eZaSWVigeJSInQ/grRNf3Hd++ckG1+fcS1
         z1yq81RBrsm1Xt5RCdXEtaeDK6xHBVD8EEZ9U+iQAgkqjKFX+6wltgQWqkbBuNzAC3Nv
         h2bviDBsJu0qKXAq8TkZ9nWH2D4wM1Fv9tx2mSCY32jrKNWIDN8YwnWtdKmokhRDICl2
         kFpw==
X-Forwarded-Encrypted: i=1; AL+hErHWJ7HR6TAAQB13WSNpJJevECu7KvY+Y4rvzrjYu2CIU4s6KGqdjWWgG7QkCTqg0y7qvI/238OuQ0MzPC4xzIck@lists.infradead.org
X-Gm-Message-State: AB4q+uEuTYZF8E4wFTn1ifrDS1QAWAvhK7yfNkI6HNjcd/r6mtXQ9y1f
	0/UwIZOmywp/fmHXHB+6eGbxOrWbcw586ZCaLvtoO0kMpgrkA0O11AC+
X-Gm-Gg: AZFdTZfZEprTsfZtSe5lXqYqA2f0nUTKe2XpgSyG1mXrELJuOE8FSvub+VKcIQm2utN
	UPCrBs6D+8Tv0IygEbVFALA6Xgkgv6EPJtJrdz43Jx1YhNwGfhfuJgy3eMw1pnV0s/YnEzIo4ix
	yiDWW4ROlS+52ICpZgvBg74nmt0G3WEj8n+E7KHPB1Sf+qT33Luq7SeWXOFtdmMY/0K6hT3nSP1
	3mQZzuEJxmuc4Uxmiar/8j8AIsjNHJWSGPBcS/Q68NKeWn5NvYhkhIAFo/pr9u2cArY/a4a2J9m
	Dexe8/e45uR2Ga2uBjGFXypftj0yFTAIPGR9V6g7tDKXmWc1ZemoLz4SqpWlqsYPWqzDvwCkXCV
	ot4HKW5S5NhK+0dEkubZ68Zm6xtpvTD0AdWhVk1/Tcpd5wguB0p3dZ2SRnT0mle5ucX+HbJ6Bmc
	MfiLtobQUzEUe2DX5brzMC5Ktgacn0Z7rEEI5o/5ST/x9tIT+VRPNIVwizSkMKL80UTGhAkWGCR
	y4gppfIytYLxmjpY98vAUrNU2KD6DWMQqhnzXMFqj13mFmU1qEBcXv4xVQQZZX3Dpgbr7QhYmHi
	aWm53dtUaLU9GEIdyxi4GfnkAFD7HIfVfW5LbnoCwMlEVYDn/9WIuH0ZMtaKFhOtBKSXEUna
X-Received: by 2002:a05:600c:4689:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bdb254bd50mr78629215e9.9.1797769387133;
        Sun, 20 Dec 2026 04:23:07 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:06 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:22 +0200
Subject: [PATCH v7 08/10] iio: adc: at91_adc: pass struct device to
 at91_ts_register()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-8-9ef936d4e3d9@gmail.com>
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
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1863;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=wf9HoYnPQUfPxE9mFWeoOCQO9Ebd/lPyz131Kl1bBts=;
 b=xuzRx4832gwR2qIMB1YYpolxX6y1inabDUXO26Rhhuv2o67QzsGoUXfpkG1jwZXkZbHZRTEu7
 ZbI+LaM+0fGB9lLwEPiApYOu0OqnnY6sDvskZrczb+Bo4A+s0wTg/Tc
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042309_203614_28EF4AF1 
X-CRM114-Status: GOOD (  12.83  )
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

at91_ts_register() only needs the parent struct device.  Pass it
directly from at91_adc_probe() and drop the platform_device round-trip.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index b4c9bff27941..84b985c18d27 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -933,8 +933,7 @@ static int at91_ts_hw_init(struct iio_dev *idev, u32 adc_clk_khz)
 	return 0;
 }
 
-static int at91_ts_register(struct iio_dev *idev,
-		struct platform_device *pdev)
+static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
@@ -948,7 +947,7 @@ static int at91_ts_register(struct iio_dev *idev,
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = &pdev->dev;
+	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -963,7 +962,7 @@ static int at91_ts_register(struct iio_dev *idev,
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
 		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(&pdev->dev,
+			dev_err(dev,
 				"This touchscreen controller only support 4 wires\n");
 			ret = -EINVAL;
 			goto err;
@@ -1167,7 +1166,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 			return ret;
 		}
 	} else {
-		ret = at91_ts_register(idev, pdev);
+		ret = at91_ts_register(idev, dev);
 		if (ret)
 			return ret;
 

-- 
2.56.1


