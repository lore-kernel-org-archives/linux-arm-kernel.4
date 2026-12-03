Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6470B60A2619
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIc2bUWH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5PuVnkV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=; b=kIc2bUWHRkjEBa
	gGHg3T65HBesKNw355uzfo0oDHrqqxv3WY6oZmZ+c84JfFme+uJgk0PXEE7QBNa39/nV+lEh4DuZ4
	HPl0nH9c00LcgaPUoV98cm9JH5enR2jmNR7xIOX90qZ6HJiojOnTZK+DBTfQ1d+8GT9kkp+gCE4M4
	/y/aDJv/76bwodSdkeKfru6vCaGPn5bxyMUB1qA+NXj1CHvULFqtkdsW1p29O5F/BzrZ7z4bWqNNn
	qfejuHV9CKEC8CCDj3K5OScCJYsut/bPSw31m9ZfPChIKGrSZ3PH55PkXWGmUM/ta9Xcif/QJkpVC
	T1sBZ/7IKr/+CeTuqmww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgf-0000000FSos-11if;
	Thu, 03 Dec 2026 17:33:41 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgZ-0000000FSke-1KKg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:37 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso180445e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319213; x=1796924013; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
        b=t5PuVnkVKjOJOWFDNMwF4ldEJe81x5amx7EBY88XVronOtiLOEu6u8Xx2XSvhZ99kV
         06VnmWV9/tBP5hgBEOZpvCgCvRhaZPw3LVxdtSECi+B1DVSMLfJMegLZjsBu29LeH13v
         Bse4yX8QYlaFG4h5fmsin1DaDiy1Cq0Enc6KfDumzZT/7ehQfRcXM4wsYCj5RN6/Nh13
         5MIzccLZQ9FbQfFrHFibEOQbU2VpPL3Bl++1/lj7EMytpBfN6w1MuW4j0OgYjmdzJD/V
         j0SRrkGBAD2lfPkEH9m5I8RGVH+bO7pBjRiafO0hAxP6s5x5igr44V+jLnv16B5U6kbf
         fN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319213; x=1796924013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
        b=0yTGVvJImOnNafbU3kDQRUXcKwtvTP2L4gkUX7lQVzZCkn5nYd0AiN80St5z12wIX5
         NyahaXLvADwyf+gzV3pkPLVvVu9SEyuySNG1QhZgx57TnbIue0v3X/SXhO0fVSOseRya
         58t95KYsV7watA7TOJOowuVChqpEQcOU93m4//u25R2R126p4xghAehW4oXnHnm0Luuf
         BoQ11cvVEGkiXhZ6MsoEMGU/4DtH217PGMqdkizhygXCcRBVFevApPf5+JOlFmrQUbXA
         V1kqZZ54eRun1Q/CgS+T6uRGnJnzqTryGTvn+LCeFjACiwftqn+xXFC09y8jgah68t9Q
         feAg==
X-Forwarded-Encrypted: i=1; AL+hErFrO06aTa8GM5e1xYP/rcem/FVyGnaempigwQzkEdcSwAVRwb6KUSvU6IdcNVaHXChP6pMwl1SD8KU0pZUh4oQb@lists.infradead.org
X-Gm-Message-State: APuU4Z/EU4mKnnxWC3Ibg2R44wiL4f32i6Ecf6id6cYM2MgYEnaNCmeu
	L5jskVPMO2MKMbLOB22cQbVQxksCSqTmzfbCQAS0AAbIiUMaU5/mcwt5
X-Gm-Gg: AZFdTZfL92rooGIPcd26v5erZurIqIN1qdtZLi3KzP5c8fGxNjHKwLUiL8yJy3eGr2v
	ir8S0T27lP6NH+9qYJ7/miYye035XGMj1KF2H/AUrRPtdKLzx4mhzbLsYpchSEyS9baBp3UxtWq
	Q5TWQZMdKT+o+phIueuPPZBq8lb1YEbf9tKNuX7tQpgMPgigzCYkWShZzaa47Awvrs6AqBRrAmc
	rYLngWnZUlqPLs9+o5x36o/QJhj39lBccDgKggKBWawIbOP29fKi3NxnLEir82lcigWjPFCZ6Al
	zsD5MDxWwUFoETkBb10VUsYV7joKPGwaNxPYPhnFFoH+I0bL21SeH14PutNzpQnOiuONv761B1v
	GUcx4r3wvbGH0gTBHcgEtpTZF1Pr8AYrqmtSjyTp6ORhJvZZx4w11sPlLLMYBrlOg0h1ggoeBDk
	B5V9zAvi2LKGgci+4+a/bsWXsq+fzcDNJw3zEXAgKxZ4fNar4SMdzxx7AUJZaZ7P14qbdsyUJIp
	rdBeRvewChMzzCt/2Nge9bFHCK+Ftbh0M0ztunLgtVvXCgk6An2n9FpVPYEFrv+tJLbMY1+M5H8
	Ij6T4AL7WNUk1x3nqrwBvnxGYYdZ9V9NFokT8cTWHS+PVOyiCF07Ow==
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bb88820e06mr882698025e9.26.1796319213521;
        Thu, 03 Dec 2026 09:33:33 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:33 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:07 +0200
Subject: [PATCH v6 3/8] iio: adc: at91_adc: switch to
 device_get_match_data()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1094;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=6/D9wcx7kB20KhDkUZTYcYG2A0XHXOEPOcFLF30Hulc=;
 b=HZgHmZbPLMXv788/BUcfkbS4VssDbyI+NievHCrNrhboNUspwB2+HHu4iJcWK5z63/QZh0NkH
 YAgoCrOYu82CiRTCw9nvF3P4jJ09B29O98F+Rg5up1uadBQZGBPVPm+
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093335_397742_B710BC0F 
X-CRM114-Status: GOOD (  13.93  )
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

Replace of_device_get_match_data() with device_get_match_data() and
reject a missing match with -ENODATA instead of deferring the failure to
the first st->caps dereference.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 9e7fa4adfc40..9439eef7b564 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
@@ -1010,7 +1011,9 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st = iio_priv(idev);
 
-	st->caps = of_device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(&pdev->dev);
+	if (!st->caps)
+		return -ENODATA;
 
 	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
 

-- 
2.56.0


