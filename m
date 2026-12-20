Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACCD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teFKh2oe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9WSVLo2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iKqU7uB32S1PWv1Q4NVoDvvEhOjGeqXAvHVPGx8IDYQ=; b=teFKh2oejgGp06
	eO01j0x1H/x+MgiwpKJNwKm+mAMeT2GP3I8WfU7iGMr9nJDcwLMgWe3+F436nBN+aoBKeG9lH5uB6
	xl3Ou0xdgHk3e7mRLuiPXWKSQEZWNnPFaetnaArPr7REIG3qU2l2XKGppmEAqqdqEtfAZ4hcpNii/
	Mm/z0JbHPwW2bUTS4WY2RnGRxTPeudJmjFfZ0ER2hpxz1X4FIazvxs/SkUEYN0lAaMTVxgEL8klWj
	zEo3SYZRWGza4EAaIZLpvohg3W/N+p/Z9y/P3HbeQHozMFL2GLeBo2G6CkohfmT+9+DK8S1BWiBoV
	vxuj32fc7jQwCJ78SJlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFxE-00000006AHN-0SiJ;
	Sun, 20 Dec 2026 12:23:56 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwW-000000069ex-0nxF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:23:15 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23214855e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769390; x=1798374190; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iKqU7uB32S1PWv1Q4NVoDvvEhOjGeqXAvHVPGx8IDYQ=;
        b=D9WSVLo2w+PjTvhsQS6R9l3M/Z5hPvBV76AcB859vIC/ElQWSJm7pBUZRZQTBY6C7Z
         9usRljzXNJsj1WPBIRvj+nYZIEp6BubW+BW5aT+nTyTi+Z5icZ+3jubly2dpIKg1GsaV
         34bB4ZohVL6dFTdj1v3YgrVuUzEpKv+Lgc6vhhObbUpNKDaLxy8QGVxO/+CmxzOK72v5
         cBvgVBkz0kdyLFrbD0R9z+rPfHsrz6Anae5jWPOP1WY+25W3IUHnQCkeeii+JuN+9blJ
         JAHZFuLYlsZ5d8SmCrGY3PigLWBI2fnX5IJMpMdd8BTu38mMkrf1xIDvFrBLfpK3je7F
         LsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769390; x=1798374190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKqU7uB32S1PWv1Q4NVoDvvEhOjGeqXAvHVPGx8IDYQ=;
        b=1HLcYqPYitTudsm0CaTWwmhdKnvSdORIcTIqYvhm+L817W5MBW9fhivIYxuqLlYhBF
         QcSXrwgd6C4Xa6IKK6im9UPg/b6qp+2qrw6BRE5CP9u8Oq24uDZjCxPzrjQzPPqbV7xk
         Cgs0CTHUUpNEMEFSKifDGPY2LD8SS0TCl/TklekbYMuJIg8smgkhczbgPK3OUp7yDbXz
         FC1YK/FNQtpLKK+Ztgtb/lxUsZ7pXJbTxIW2dA8qN/yUDXS1vL1DHbcJD8NRh60l9BF7
         Xwq13j2oiXDPzoYy0/bw3x/LY/168fKqVakqXi6P8R6gYfCthiCWfXGv8XIT5onvWKyE
         af1g==
X-Forwarded-Encrypted: i=1; AL+hErFeUwUx4MgkFo3fRqwPnXP1r1bLoVvdPHKY8n+2HjlYesuQIa/ALdcekem4dWozNgltjMUamvDkiF1MdHa1yweg@lists.infradead.org
X-Gm-Message-State: AB4q+uEVxi5UwdU4TkzD00SBUwWPpSrzxE4+ATjNjn6i1JWRmLZ7c3GE
	yOj3gDKSSaQ/JQkfRHi+kLfFn95qrCsa+Hxfz1LzEVE9X/oTzbLZTDSe
X-Gm-Gg: AZFdTZc1hukWQe6y7Ivja6Ur4ATolFnSWecBD72kJothQU+4a6XQF3eI3pkfrgbTbII
	19OHYpwzGE5KJglDppJqJirSKjtSr+VQGTyZE1KY24AOSOSMaB7rPs+dh2XO7wmyi8kf2jJ8T0I
	HodJFGLc1fCRJJnzJiOjpuIW3YsM3pMoN2s2Bf2soR+y8oXy5Ca6eHwanpMOKK9Szpa8qYLhwqp
	D6dnSKAH+pLxnE5U3EHIyFS7ayUenTr9aL9pkq1PYp8sf5ovdw8VdzzmHNioULdvMNTbXwsKKRO
	3qQZg2plbo89whVrJrM1lIHEX7NOGCtwlvy6fyG75LrpzLHTSf+U3et5H6X8UqgiUutUZYdSWhe
	SpKTx+f/oZGgIUo33yQd/kAPRpv6DzFIEw5V9us7R6PmQHUYZ6sNYGw+bE1ujbM19l3vAMZzH29
	pg9Z0E7f9N/LiFgChG37bKLvJJvgNF3EQSxLAYctcoCGI1Bdwja+jxQAzlV8+RXvyYW4dKlFQwj
	e14rCvwh36bGSZpa5aYWycAQ/EFO/LQ2MDV5EYoD8e+ss2Z8CCd8EwLd4a332PGqr1Fa+bdkzeP
	Z0WHevlcPG1tM868yMqW0FxLDK6rknzSqMeW5Veo1FT0nBEquHps8D8eykugnBYcy0h9lbtL
X-Received: by 2002:a05:600c:e554:b0:4bd:b769:a387 with SMTP id 5b1f17b1804b1-4bdb769a4cdmr36934045e9.23.1797769390323;
        Sun, 20 Dec 2026 04:23:10 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:23:09 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:23 +0200
Subject: [PATCH v7 09/10] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-9-9ef936d4e3d9@gmail.com>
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
 Joshua Crofts <crofts@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1090;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=RSf13n7h//IXAi2xar+JuCaPuGBod/hLXNjgr49ZLxE=;
 b=eZ+t+i6EainP2va/PBkHkDu0tAjCAdPDwhnykFt4H+JAbSKQOqdll10BOGdLH1O7ixjDfYIko
 mSQXuLDVRBvDn6N57e4y+z5fH302katZ0Ki6Al1vauAPoNZ66e8p0NA
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042312_351858_C0501554 
X-CRM114-Status: GOOD (  12.09  )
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

Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
divisor in at91_adc_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 84b985c18d27..8751de76c339 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -20,6 +20,7 @@
 #include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 #include <linux/wait.h>
 
 #include <linux/iio/iio.h>
@@ -1108,7 +1109,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 */
 	mstrclk = clk_get_rate(st->clk);
 	adc_clk = clk_get_rate(st->adc_clk);
-	adc_clk_khz = adc_clk / 1000;
+	adc_clk_khz = adc_clk / HZ_PER_KHZ;
 
 	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);

-- 
2.56.1


