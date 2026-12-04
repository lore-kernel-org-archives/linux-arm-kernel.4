Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B30606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYdvj1bS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WnMPxkFo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dOEiB9dspLfvtkPwzN2jYNkg0ffhSSa9tg6gafYOZdg=; b=sYdvj1bS0OYqZq
	QSHmzjqyVC8i3Q5nFWJ9iDnl+cPbWxColYcjCjVwgO/u4d12ImLFHlQwYu4nTKV77GYaTvygoY9dW
	DdAI2Wic8lkp1ktJp1czvtBvQfHBQqJ6pI+mEuu33ZsV825rGqwx4mX2JOEAYPjVwz07g+5QW4NC2
	AN/fW1jRpfjTetGTMW1OLL5PsL7Z7OcIU3CiVdHImT/IguFM8s9/1L2SRgoJ6vRNaU3PG13F2Kv0x
	3n5udj9HFNjMH+6mYtp6XOLC6k2VYyfnTsLPJuHgUDaHkOv81QVWxb+UPJr+cYMNS5RRgEk2dlMUj
	UpYqzfeXpyA8eXoS8k6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTs-000000016lR-0qOp;
	Fri, 04 Dec 2026 17:54:00 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXRB-000000016NJ-0xpK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:52:45 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso719497f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406671; x=1797011471; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dOEiB9dspLfvtkPwzN2jYNkg0ffhSSa9tg6gafYOZdg=;
        b=WnMPxkFoqHcsETb4UMxl9Vzzy4OVblwI1dSqsLdCVw/B4AUvPJg1GvJylDC4q1O8PA
         W9QK0MpEk7c8I7qgbXGym+H+KoFFqGikbJ0UTkqidiGFRnzojVaw9MATfe2FWeugL6zm
         l2hjauSDvcicCf3pEdCQpQr+FFCdZuVT1O+QtEE6gSNo30sTj8o5UgeAkS0QV2FPh2i8
         pAEikJTDQtErS+0WgY8VoxexAkjVxw79ddtn+it2OELc+rOjx+AuRVOmJNMSprtb3gdM
         8OoQmSqtjTz3y19ax+FQaE3wfJKiPzH/Fq7cxpXLCYljapXZJIgJLUSxRpNqiWUwDSam
         ll3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406671; x=1797011471;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOEiB9dspLfvtkPwzN2jYNkg0ffhSSa9tg6gafYOZdg=;
        b=IYVs1p8ZIx6X5MfHnHK2pQUf/8BmdbSEqtW1A/FDMoko1TJ1kd28o9x1I/m0/xcWEM
         3oQfvui9QcEU3VAEMjvHWoP4TjihxfR12yJqs/Tw3vPEkaf20QV8pI0cgMZ2LGvMzq4R
         654Bo/Lr06u2X5OPZg4eby4UYjgFCU3mnoPbgjkVYafYW5osDfuYGye2lpKkMpFK6TBk
         6ft2Bwn3IPDdPG/pb45Hloj3yITNMkXJB8BKzKo7IbFT1wSe3+OzuzCSxxp0Uut5Vb1Z
         ZKfvw4j4UhLGyUWOQTVUeIzOWau/rUjUmxtknMg9EimOlpCZ5xHXGgCVAOjYcSKtTosH
         Az6g==
X-Forwarded-Encrypted: i=1; AL+hErELnoyDnRv5rsYBAlrhdVYvUh/UQwqZA/VUlPog52LyDcqOl8O1esswEB50FOh1ng52kpWYY0RvkCpfMsttlbtn@lists.infradead.org
X-Gm-Message-State: AB4q+uHUN44Uln1fxw9OcuovEyaQ42t/TEd4RgSIWiS1T9SGRCmcfhYt
	Yavn2kKE7CKblPl+IEyz0XkfuX43ewrB02wEnEcDXTbDKlypCJPo0GEIcpMEa7sF9bg=
X-Gm-Gg: AZFdTZcJWxcfem1VeKceFXemmkJMZDBSa6NDCsRIuJHv+vQH8KT2VG1AkXZRvePa0tL
	MCLUUyWpSSMZc9hjVoD8uUIFGrL/M3O9IulFW1QBUuhpeNUJRLrLe6v/zD9nUnwGlz49KIi5Xj8
	s/aF+kpgBzekQEm5yQbKaHrtzpO3/oPlPFQAS4R2aLKRXloJDOXcv6eyMear8NtFavzzLCGy2m8
	fF7yIK/5nZWc7EhXzdlasaEbskdV3h9HEldazYdEmF+iQ8VnDpuACuf47JguYHZKEOpVQNpfV+b
	Isc86EqDetUx68IJbAkfqfg2Hj5Fh2ya7FwakNM8AZSqUn5iHsKBgQ3EJSzo14RF82hyAtx1PID
	S6u+57T7hmGiy5q9yrWi8jBmo6WX2ED5UjYSjkgs/7YSvT1JnpxSDqc2Tdgh/MDFTrO+Brlxvml
	b0i9TxSAqWoA+cxI857B5SFt7Qh6uBhgm6cY/l5TaRCLCUZWUSIP8lZE8WWBcRCARzIjtok+Q5a
	rg8ub1DrvKV14iWzI/+qNMSe6YQleHEckF2WqqnLGTZLB2LnYOL/l0pdqKViltKdL0p8t4Jred/
	jtwQlLlr7CC5Jc0tIZezWHG1rb9UoLVM7r0jZVLXX0GGZy3fCqxy0FMkAo3UTBAriy+cbioUNYI
	k94WZm5vzlB/SXPi/YlUEqCE5k9ehNr7lQXb8kg==
X-Received: by 2002:a05:6000:144d:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4d424e96915mr663925f8f.57.1796406671180;
        Fri, 04 Dec 2026 09:51:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1738cfa05sm6828377f8f.35.2026.12.04.09.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:51:10 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Sean Young <sean@mess.org>,
	linux-pwm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 1/2] pwm: bcm2835: Adapt register naming to BCM2835 manual
Date: Fri,  4 Dec 2026 18:50:58 +0100
Message-ID: <33eb5c9e51151f3c965e9702e613d859b7ab44f9.1796406346.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
References: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=4177; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=2XHPyvsucfeW6r+gtzKNWriAWe4vaysSd+3aoNZuocU=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEv2E1G1LRA5EdpLqpeZMbpRcYmHxZhQXLfXFA rO7HBMEM8mJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxL9hAAKCRCPgPtYfRL+ TjeDB/9aOOiTHXT/rinr3uldvruHICjbuaBQyMn0cLCjPkIZ9CAUm43deKUfvy1ZvC1lvJDASGM 325z1cQTi+PqXSxusfzNUIedbUVnCLZDtjdD0UHuzNxhkvByB+Nr3ylev7JHkTgFcmaUrVkErfp zAqa07ZrnEKbV4qAxXGL1iSBarlo7XFZrzJ1DXUHFRSHblHs8bP+rbyyXranDOH0kUS6T06Wybq FcD+wzYLEZG9hfvCacuvLM47JTqMT5A1d8lfzeVdsYhpg5vNi46HsSba+LlE2AoxZLBNNmbSD3T /Xl2PBl2LIHyjzdcoh8to07QDgBu67FLN1cGRyoXnrlUFfWe
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095241_982262_B126B356 
X-CRM114-Status: GOOD (  17.80  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use a common prefix "BCM2835_PWM_REG_" for the registers and the full
register name for the fields of the respective registers. Note that the
registers are numbered starting at 1, so there is some explicit +1 and
-1 involved that cancels out however.

Also add some description for the registers and a link to the manual.

There is no change in behaviour intended apart from a minor optimisation
where BCM2835_PWM_REG_CTL_PWEN(n) and BCM2835_PWM_REG_CTL_POLA(n) are
not cleared again after the whole channel's control byte was already
cleared a few lines above.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-bcm2835.c | 56 +++++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/drivers/pwm/pwm-bcm2835.c b/drivers/pwm/pwm-bcm2835.c
index a4fbf9cfc6f7..2d1b7cf3e16b 100644
--- a/drivers/pwm/pwm-bcm2835.c
+++ b/drivers/pwm/pwm-bcm2835.c
@@ -1,8 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Copyright 2014 Bart Tanghe <bart.tanghe@thomasmore.be>
+ *
+ * The hardware is (a bit sparsely) described in the document
+ * "BCM2835 ARM Peripherals". Currently it's available at
+ * https://pip.raspberrypi.com/documents/RP-008249-DS
  */
 
+#include <linux/bits.h>
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -11,17 +16,26 @@
 #include <linux/platform_device.h>
 #include <linux/pwm.h>
 
-#define PWM_CONTROL		0x000
-#define PWM_CONTROL_SHIFT(x)	((x) * 8)
-#define PWM_CONTROL_MASK	0xff
-#define PWM_MODE		0x80		/* set timer in PWM mode */
-#define PWM_ENABLE		(1 << 0)
-#define PWM_POLARITY		(1 << 4)
+/*
+ * CTL Register has 32 bits, each byte holds bits for one channel
+ */
+#define BCM2835_PWM_REG_CTL	0x000
+#define BCM2835_PWM_REG_CTL_MASK(n)	GENMASK(((n) - 1) * 8 + 7, ((n) - 1) * 8)
+#define BCM2835_PWM_REG_CTL_PWEN(n)	BIT(((n) - 1) * 8)
+#define BCM2835_PWM_REG_CTL_POLA(n)	BIT(((n) - 1) * 8 + 4)
+#define BCM2835_PWM_REG_CTL_MSEN(n)	BIT(((n) - 1) * 8 + 7)
 
-#define PERIOD(x)		(((x) * 0x10) + 0x10)
-#define DUTY(x)			(((x) * 0x10) + 0x14)
+/*
+ * RNG Register has 32 bits and holds the period length in clk ticks
+ */
+#define BCM2835_PWM_REG_RNG(n)	(0x010 + 0x10 * ((n) - 1))
+#define BCM2835_PWM_REG_RNG_MIN		0x2
+
+/*
+ * DAT Register has 32 bits and holds the duty length in clk ticks
+ */
+#define BCM2835_PWM_REG_DAT(n)	(0x014 + 0x10 * ((n) - 1))
 
-#define PERIOD_MIN		0x2
 
 struct bcm2835_pwm {
 	void __iomem *base;
@@ -67,33 +81,29 @@ static int bcm2835_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	period_cycles = DIV_ROUND_CLOSEST_ULL(state->period * pc->rate, NSEC_PER_SEC);
 
 	/* don't accept a period that is too small */
-	if (period_cycles < PERIOD_MIN)
+	if (period_cycles < BCM2835_PWM_REG_RNG_MIN)
 		return -EINVAL;
 
-	writel(period_cycles, pc->base + PERIOD(pwm->hwpwm));
+	writel(period_cycles, pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
 
 	/* set duty cycle */
 	val = DIV_ROUND_CLOSEST_ULL(state->duty_cycle * pc->rate, NSEC_PER_SEC);
-	writel(val, pc->base + DUTY(pwm->hwpwm));
+	writel(val, pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
 
 	/* set polarity */
-	val = readl(pc->base + PWM_CONTROL);
+	val = readl(pc->base + BCM2835_PWM_REG_CTL);
 
-	val &= ~(PWM_CONTROL_MASK << PWM_CONTROL_SHIFT(pwm->hwpwm));
-	val |= PWM_MODE << PWM_CONTROL_SHIFT(pwm->hwpwm);
+	val &= ~BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
+	val |= BCM2835_PWM_REG_CTL_MSEN(pwm->hwpwm + 1);
 
-	if (state->polarity == PWM_POLARITY_NORMAL)
-		val &= ~(PWM_POLARITY << PWM_CONTROL_SHIFT(pwm->hwpwm));
-	else
-		val |= PWM_POLARITY << PWM_CONTROL_SHIFT(pwm->hwpwm);
+	if (state->polarity != PWM_POLARITY_NORMAL)
+		val |= BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1);
 
 	/* enable/disable */
 	if (state->enabled)
-		val |= PWM_ENABLE << PWM_CONTROL_SHIFT(pwm->hwpwm);
-	else
-		val &= ~(PWM_ENABLE << PWM_CONTROL_SHIFT(pwm->hwpwm));
+		val |= BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1);
 
-	writel(val, pc->base + PWM_CONTROL);
+	writel(val, pc->base + BCM2835_PWM_REG_CTL);
 
 	return 0;
 }
-- 
2.47.3


