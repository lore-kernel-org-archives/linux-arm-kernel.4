Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0607E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pMT0izUf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k44f0HQB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=; b=pMT0izUfKm9pVN
	HyiiCCmWgdREBszMX+maSuZnwlBHIS0oy1kRGzXLSm4U8dAHg6Tk3H+WgZ2FJQKEY4R9Xpi6pGNrN
	mgyveaXEHAAcMCsgC1QWgo6YsDvponlh4GaEH5t62uCG0+ayxD6YqCAAoGqAAeneAhPljngd/aNnF
	t8NUYUfXNlFcMzh1bHy/0WyQI3pZip6tD5LY0T0jjWi2vpmysM8KTbTrT/E1pp6cFzrdbpV18pwVc
	cbfqmRzTVbqRe8oIV3Lf/yEZIYZtD6j95F/J5Qz8yQYMmAszKWVEUB+++Qa/qvWs/Vie1J8b0OV3e
	AGThrSWFnRwqnQ8sw61w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgr-0000000FSy7-1RfT;
	Thu, 03 Dec 2026 17:33:54 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgg-0000000FSot-26NR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:43 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso71733f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319221; x=1796924021; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
        b=k44f0HQB9M4sTyAX8PZqrGfjKmLV/umbO5airBjSEnC7d6YhOvbKuu7IJtuQ40G7TQ
         6zujcQnrqDvA52C/kWu8+0F4R7ubeVz679tgRgxDiFFDwSWLrphcCipbvTUIuprOLNg4
         7G0FqeM0B26zpMDK2qEI2PKLT6aePYt/jwUuVA2yvb+yV11ehs9JgDn8USPNwC7q6Lvh
         qTFqtTLOfsmnUGkYWGlG6vC/7qF8FORxommpTL+vLGGEGs4mrdxr/ASCjEn+sumWaqK4
         pu7QIzdvS6YkKrH53Miflg+cUKZeI16CxNnuYACyEmJ7DLBpgXONaEyODh1073Skhnom
         SazA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319221; x=1796924021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08InOcawRpsxYVM7zwSVXqbcMBbtWy9CufmG4rD1WbE=;
        b=WzpPh2beD4mYJrQEouYzqbCu/YefVm2JxK7q+VgBHndpxE5sXg2UEjFSg6msSLdRC4
         Yd7kzuzmx/R5fJl0Q2TU1WSxqBDU6w9mvF02MDFRslJSyJEyCgapfLbzkLT01D6z91ZK
         C97aLWNO32jsUA/ANihJhdAT9yPmW75oQdP625UXE+pLNtPEGJlZDwlUpf3AzsSQWNiW
         UajaO4Cfhm9aHhjfYKDzzbn/cbdmWtccZwfo5BrIDlUTOUlTkuK2D1d+6e0TGRmY4JgZ
         1t9FiDzunZ+3AKja/kY2yvoHemZwb2TbQgL2eyM/MiPrC5tc9kip1VboQElnUjl5ULBd
         O/RA==
X-Forwarded-Encrypted: i=1; AL+hErG9NaB3kEBzPIWcuHCh8YC1gnSNahxh/AyzjpDPADWf1NKOjDnGxqq3tyJQmjR1z87FG3CVwFApNFQVfvTuNVek@lists.infradead.org
X-Gm-Message-State: APuU4Z+QzHeIxE5T2FdFf2Wlgg3VkFRJnwjlS8vcQ5oVH5YI8U9A0DGe
	Q1M4QHjPBASUSYoFY1zfvyK6fwfOHMwfALq/QSSO1uWbwR8PcEkEUepD
X-Gm-Gg: AZFdTZdLke9gIENu4t0e2UNhbzKB1MgrFgpekW76+T1mr+5aIvdFO2dnRWAUQp4BD2f
	KwFBO3SR0LaZXEFWdyqUW/lhkQXFFTejceHJXapXeFYYQ/rS2FJPdQuKnuOHha41Rtd3SdH6Svj
	v+UrKpAmhO5hBGF909xo5cI9NlHfgXvF4Fgcf5kWNpOIsIrbjUHMavqasZ6TzIBHyPQecOoUuyh
	Nt/G+cLRpCh1+x7r6mHHA2EzGQSG0/x8soh+rQowI6QVhq+qKIGmC7iF8ljI2jMI9qJo+cmPE3K
	9YaC2CBBHjah+GA8F2NRpK1JD/Bt4WQKXg1MXEduRHdhHmCkYTydnGavBTxof7ssns8uaD1dty5
	Jbkfmkcrxes6+Uo4IZC0gRk/QdZdl2lg1bfYuMtfxesaiLEjfY7zFB8PbC5eYiZmdhghYZ0Yq2B
	WmMMs27yzmCviTnEwQ2DQ4mtdw3/Y0FIi7NpDxvFFUug5PLyRy9K28BqVLgc8cIxP6m/k1Rcxyx
	Xe7cTBZMLnMKFuOBFhbWBXUzRmr+mEqoGvsmIwvRVF7huHpXRLwsXHaKq/7HY+m/x+jh09lmm6y
	fSrimpJ03gGV5PUIwUp0ND1bnB58u57IQ0cpAGLWyYy9HSy8ZAMmx2C/q1me3t+YK8K1XRd1pA=
	=
X-Received: by 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr847256445e9.16.1796319220603;
        Thu, 03 Dec 2026 09:33:40 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:40 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:10 +0200
Subject: [PATCH v6 6/8] iio: adc: at91_adc: pass struct device to
 at91_ts_register()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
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
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1803;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=yZQairxRAnrh74wF69BT1z8ce95dC1Ta/QZFoaIeEAQ=;
 b=c1fsf8Mkq/UsApOvD5RBFF38SHfB5Swq33u2dN5Rnbc5xWoOtl7CsrxvnyjK1390H30scF33J
 m16SPXsAb9nBNFC9Uv6QiMGYGaUkd+yUxv8uGsys3I9wqivj+ZYz+c2
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093342_563125_399E4F97 
X-CRM114-Status: GOOD (  13.34  )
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

at91_ts_register() only needs the parent struct device.  Pass it
directly from at91_adc_probe() and drop the platform_device round-trip.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 2d49fb98fa47..ca998dc91af4 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -939,8 +939,7 @@ static int at91_ts_hw_init(struct iio_dev *idev, u32 adc_clk_khz)
 	return 0;
 }
 
-static int at91_ts_register(struct iio_dev *idev,
-		struct platform_device *pdev)
+static int at91_ts_register(struct iio_dev *idev, struct device *dev)
 {
 	struct at91_adc_state *st = iio_priv(idev);
 	struct input_dev *input;
@@ -954,7 +953,7 @@ static int at91_ts_register(struct iio_dev *idev,
 
 	input->name = DRIVER_NAME;
 	input->id.bustype = BUS_HOST;
-	input->dev.parent = &pdev->dev;
+	input->dev.parent = dev;
 	input->open = atmel_ts_open;
 	input->close = atmel_ts_close;
 
@@ -969,7 +968,7 @@ static int at91_ts_register(struct iio_dev *idev,
 		input_set_abs_params(input, ABS_PRESSURE, 0, 0xffffff, 0, 0);
 	} else {
 		if (st->touchscreen_type != ATMEL_ADC_TOUCHSCREEN_4WIRE) {
-			dev_err(&pdev->dev,
+			dev_err(dev,
 				"This touchscreen controller only support 4 wires\n");
 			ret = -EINVAL;
 			goto err;
@@ -1173,7 +1172,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 			return ret;
 		}
 	} else {
-		ret = at91_ts_register(idev, pdev);
+		ret = at91_ts_register(idev, dev);
 		if (ret)
 			return ret;
 

-- 
2.56.0


