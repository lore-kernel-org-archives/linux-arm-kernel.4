Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77CE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l/ppX2Id;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiE9JaWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BvRd9TgcGklhjmCVaHzsSUJVgzhLOb90DM2dLLFYXnw=; b=l/ppX2IdkBfeha
	kpCeQaOaxMypdKh2X7utEJ4MyWnlTWOaGNCqgp7Gn7xQzuIO2kMAx8ZD5gH7EHp9LXsIXQ+kzkEvJ
	xD75ahvfIEiU2M9HHiB9OZN3N+CQGwjadhAM1rg7+j3+109JTnelwEoZ00FedGylTha7FQjY4H2aS
	7UmdLg/Vq4572XdU8dKKwQwacqtF2ckp3HTD/bGC4CfuNokbGOIN8+7GUpQ9khl4NP76AGhkeUodj
	QjFyndf3D5txpbHK1KWsPHwC7zrVWCTnQr867CUBmcRe8eVB9o/yVh6exsLCKXEKbwjXXyT4icADp
	kSETYSd2MZp05qKOjmVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwG-000000069TB-07Vm;
	Sun, 20 Dec 2026 12:22:56 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwD-000000069PX-1VDe
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:54 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4efb90d8790so136728f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769371; x=1798374171; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BvRd9TgcGklhjmCVaHzsSUJVgzhLOb90DM2dLLFYXnw=;
        b=ZiE9JaWbZu+GB6K9cdS0tYf0scaX0VPsfEEVpj8lS5fLOqRI3D1paR8uThxajRR36S
         TeHb2j+HMvjTfGJQHZIbdwJkLmwywE+9/rwIGBFV08hpxhfBS1aTwHU1nPAECsP3lszc
         kRlIl+qZVXv23OAIhlB+LaYT9OxgXtvy4PsLqHMAJybK3P+Z9WL1LMLDSqfjcwmo069L
         ZQ46H/oPlg0CaMYsxaw+hvBYiadgLnG9+48KO80GN84KyOwJ1ACvmZZxQUYkLf+AXhyr
         CZ+CABNrEwb16GsJbbDhp2R+KxBETeAW+SOOmY6tQktTcBqP2xjwGPtIEbih9P68I6qT
         C3tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769371; x=1798374171;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvRd9TgcGklhjmCVaHzsSUJVgzhLOb90DM2dLLFYXnw=;
        b=PB3JVmJrpo8eGqcLzFLS+JiIqZtCFFChQnEN8eZu+k02x+2YjmHe+6SLWHjfcHMT8Q
         i3kg8gpkOhXu/PEyb0uutskZ1sNDtK0QLVHMQzmdQ7nUDZ1OirdP4l0Z/+4tgdRZJiza
         QhdU3MllzW3g6DnYSbHryq6K7vfWZRvCgcvDYdkkBJmMxv8yU5WhvcdLkdt5QTwgXcdt
         bLtHlNqwM3BRTanNNTpQa5QYan0cAPiO9aM757B6NZY1fHr1Z6c6w8LzE0uifoiYuXZf
         F9+Wei2UmWZhLSujx1sNldFxE03GHIFhTQoEYysFZB6tJTrHPWW0ZUNlJDUwBEZw//X7
         v2Dg==
X-Forwarded-Encrypted: i=1; AL+hErGrew3zSWhxWTJrOnasdKS2aNRLvoegghslQiL0W8z355Oam+l7JPFQyPu/1IfINqCBSNOzxNoiX6nlAnj3xZBW@lists.infradead.org
X-Gm-Message-State: AB4q+uG1gAwjCm12GwTnkuhnItbNXOA5zIfTlIeIEjRO6BanK0f2QxQd
	2/HSGIcIAsC3AiQgrWYkAHbstxzopEaEhX7gnT7Slko5TScNwLtKoFYS
X-Gm-Gg: AZFdTZdNRvoXKIt7tcTgGFR9+MW92Lf2bH0G5qWUFHYBaJXYaO+cKUNCE1yZaoEWCFa
	L4MEC01GAO7GckmhBb2pn7R2jhyweRNMSkhVKv/oaEWceLrdPcKbpV0bad7wWxcFAt0R7kSwxo0
	84qfuIz6ir/QFHp8bH1m+z2/ORlEYTFlEj2y5eJYmgY8fsxTHL3dEbyKENlsn2t5QacQ+VqmUir
	kT1ZucTnMn7GFDat0VDZhDovRrBBf6JJiF3Kwesk3192EptdIrKpG21tJ//QolkWJMr3ivz+SDx
	Uk4+RDOgxnKkuL10aNqMSWRFVa1W3QS6HYLFhjl5CBXk0AfxqYuOilBiwR1pkldhaxTGcN8WTMT
	bHsg2rz5iEAWUV8a1e9AnUBzPuZvt4IESHCe0QexyT5ak2BaqEkbjDWB4zowxsBw6IWp/F8Vb3L
	kqRhThzVj8Sg72XY5PYJMB6ydeKj4OjZ8mOiYsfnzgcG2ob3uc+QeL+KrGGtEw9qtI2oMZgTzis
	N/YCar+d9wjyA8bqCvSH1PQCXiYseV31DfxVSO3ZWKvPIfhWPW321QmgVUWMWYKW6xdJiJkbbXq
	56f10PI+EwbT8ijw/msqa53aFkcQC88HviALQYPW2bN8wJoHD+VfKPwrBWzgNg8bc0xr1i4XCA=
	=
X-Received: by 2002:a05:6000:2601:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4eee17f5840mr7530465f8f.23.1797769371559;
        Sun, 20 Dec 2026 04:22:51 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:51 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:17 +0200
Subject: [PATCH v7 03/10] iio: adc: at91_adc: drop duplicate IRQ allocation
 error message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-3-9ef936d4e3d9@gmail.com>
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
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=885;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=L3yFuL0iPaqfehM7rlXv79TpTPBV2M4gIKAjDHkJly8=;
 b=HJ8jgWDzhp0Iw65+fW+cGPMQ20HaVdAdDuV7r9nfel30xhJvix9wzBBsjzu4hf/arNSRKAFOS
 y4FBBJQgLuiDKvugqfSjN2X57ZmdAHr4RFtRVYbb2iL/GRANxD2SxxF
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042253_455632_20B6F5BB 
X-CRM114-Status: GOOD (  10.93  )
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

Return the devm_request_irq() error directly from at91_adc_probe()
instead of reporting it again with dev_err_probe().

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index ad9b1c4796ba..6da6e79b9181 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -1075,8 +1075,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 				       at91_adc_rl_interrupt, 0,
 				       pdev->dev.driver->name, idev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret,
-				     "Failed to allocate IRQ.\n");
+		return ret;
 
 	st->clk = devm_clk_get_enabled(&pdev->dev, "adc_clk");
 	if (IS_ERR(st->clk))

-- 
2.56.1


