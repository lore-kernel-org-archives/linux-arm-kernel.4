Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1332606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oK1tTsxO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK2C4FRo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=; b=oK1tTsxO40zgRZ
	hrJSkO/36JlGnJDy9J11sUUE0b6KeiIsUPPVOMycsc1ud7b8n6k9xqd2qHIaEj2Kxv9WVUYg/YxR0
	ikTLMM4TjT2sf4SKl0W4lEWiSewSViaW+CakVD9l174NJjyKOMSX8zYFCIDh8kEchCANsJvB0ixuY
	+FpnNE/5f60vXXRBe0zKnVA6CPDfxeoRbi6dT7fXI0+S/CjfIONncXjMWVrXdiemDSjX9CtOrytdw
	s49NR++Km3k91h+lXE5DCKslzbsh+pedAK+k4x1RxNPwVEJaXb/NrAcgh/FMI1oEKV8CJF2EnU3RA
	ZFj4fmKeP7bAVlN7Jq+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAh3-0000000FT6V-3Vqm;
	Thu, 03 Dec 2026 17:34:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgj-0000000FSs4-1ohO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:54 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so264525e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319223; x=1796924023; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
        b=gK2C4FRoe06iowgbWE0qwKYPvx2PRD98HWzWdJpu0RWHUfibfhYgqy0BzUJGFLqV7g
         ChDivD0n0CJPIy9YtbGnVurbojNcw+mptpYaEFW82Irz2BbecOcqIXWhwErzKOA8a31D
         T46bJw4LaL/+LwYDIgEIjFTuO1O5BXiYciULQquuFuMKOcfBWREDTCebF1003hYMQLQl
         oZrE5rLLue1Gu3VN/Qyr6WpI+2xz2oNOPz/8Wgyn883qXSWrDyRzQs7WriH5JBoXTmgg
         RP/TPf9nMWiAsUh4HrfLABN30z9qJfqAVde5Jg0nqYyUgwn9pIOFg1WegfMVJLRugUEZ
         11kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319223; x=1796924023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cezUNlD1VoaZGmbzVMYFkd4P1TMbV8l09Ls6DJumjE=;
        b=WgYOVz7dGgFZq33OJ/UDQl1XReGjp4wQxInlfadq30/iM6LtF0SV8/B9HAL0dfS/BU
         Q2zj7w1noyI2nIxvACCB6lJD1BsrONA/mBtqjhSjQCrubID49dM85K1DNcUVbPnpnEdT
         XAm1E7/HemnuhZKq38BftV5i29yozFkmWN+HG+0oiiwF0TLAHcVlWCVc44yOKUEXUF2N
         BD3ItbyLxOdn44dGdfVlb2arjz2fKmP/9fvmFNfxH75DQpapU1VDpX0liOXIQUYfUXXw
         Gq1oSD4OM8AnG1geeHf+QB4/RGIK1+DMtfL5NvtEHTMl9RTyePbXLnuD6GflLg0ZY/XC
         iFpg==
X-Forwarded-Encrypted: i=1; AL+hErHN1JsESPxrX+RJzTB8TOpkCbD5VntVdgyctlg2tdc4RTVg0+TATGQPPLP2TQObnbGnyyB2V5LGh5zOW3fCfYn2@lists.infradead.org
X-Gm-Message-State: APuU4Z+Beyjclfm6zfHj6DAp+fFtzY7tu255bWSbNlvX/KtuQ2ezHjTm
	0PQb6/NjmkRUo6Llr0dq1gZ6qROBxaEdQXevCSDij+nvxLwt5BuEWgku
X-Gm-Gg: AZFdTZfPhxZ/N8GtoErdffBPbmk0ArpD9+nC4o/FCAM53Q+X/zWbOnk3cizc7xHFCa+
	WyTHf+7AgiEaKrL4zdnBh9TY3rKgRnVchnx2+c7uphPlzhRA8JwbeFHirLM27RvzIK5VtXqihlp
	MAoDcdm96aKLZ5IEAxmnd8Au7vfl8jcAdm6uF8tBVA8CsnCMCJ2UrOKPfegfzLfJ6MbvHX2seON
	rJtTBsNYLTCx8jXAGTQT0T9wJepcyqXTgDTB8ltXNmOwmAVjsFelmBxcuLJG6mJajdVt5osm0em
	oFyRqraD+240NbVk47c7biVhL3SbyQbpRN0GKP95rxh5Hc8qNmY8+c00bX0pKdux19peiW+zf95
	CDIhV6AiVCrbGl53MGoWmVVt1ZKON3FADc7jKUIhgohhawPmcTFyTswLzfOio7aeV+tEMYKjyH2
	20yUTXlyjJlZ2zFHCLxQIuCGVx/s6KsS/RfFzwzaKlgW+6VFAreKDkJPuq3wmvM8JrVBglgzF9L
	+F8SjNgzwWsX10+xBfFNVj/8MfVeBpNVV3ywFuLB1qnvB12jkJH3x1JNQPMHHyS1CtBKZQ6YcR4
	ksnB9SLc27M87dGhZw777G8DmvsjnVcnlhq5Jv74yxbyUCYAvWn5bw==
X-Received: by 2002:a05:600c:8287:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bb887e064dmr873316145e9.1.1796319223571;
        Thu, 03 Dec 2026 09:33:43 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:43 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:11 +0200
Subject: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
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
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1030;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=oG8qkwxCI4wQrAsfDPnGNwoMGnfQxVgh/w+625MjTuI=;
 b=HU7NX60CHzTNx+TOrpRwWr1JM2d5AN/sVaDN03VXeTK4H3NbIn2m7APvtwqU2E1TwbtxXIKlq
 sGU//86LxRHAg0c4VvcZvOXxsqH56w1M6jJYTzjiqgR9VZ6STsklevt
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093349_080395_0B70EB77 
X-CRM114-Status: GOOD (  12.61  )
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

Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
divisor in at91_adc_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ca998dc91af4..ed3431b17ad8 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -20,6 +20,7 @@
 #include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 #include <linux/wait.h>
 
 #include <linux/iio/iio.h>
@@ -1113,7 +1114,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 	 */
 	mstrclk = clk_get_rate(st->clk);
 	adc_clk = clk_get_rate(st->adc_clk);
-	adc_clk_khz = adc_clk / 1000;
+	adc_clk_khz = adc_clk / HZ_PER_KHZ;
 
 	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
 		mstrclk, adc_clk);

-- 
2.56.0


