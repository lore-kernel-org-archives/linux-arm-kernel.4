Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0528606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kzMV+aDQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpt4lIQG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lLo9ENZC2HUfYKuRnPjTRe+32g+LUC3y39pzJDAn9wk=; b=kzMV+aDQrt6S51
	fHbGDl5OW1EnznULI2OvTQoJI5i9SOW/q/Fk+Qn22FCnvnrGJBRId/ZMRLbJT5DDD/X+D+edeVEH7
	mfZDwQBV5EWjO0WQwqwio2U+oBYzBhfVJG83hyg7ViVm4f2+HmEOTaqJE/pZuq0uakVuK1cfooqd9
	styD8D/WEAu8XsGRC1ULW7bDcCWcOjMwoyO+FSnoKH0lXYohWuGRj5B6zm3i71zIC6v/WOHfjrekP
	W+YSxRILDOLMVH1gkt2F37MRcnhKqE1MwRxNtWtg5gWvw1sFPLY7PdnfQSaxPx+KynmPF6L7ojH+Z
	ozTMNQYDXl79Hsv12gAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwX-000000069gi-1Q21;
	Sun, 20 Dec 2026 12:23:13 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwK-000000069WL-3DUd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:23:01 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso148496f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769379; x=1798374179; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLo9ENZC2HUfYKuRnPjTRe+32g+LUC3y39pzJDAn9wk=;
        b=dpt4lIQG1Dl/SBeFah+yyolRQTXSBK6db8wpiZfpuRdLEIuk0uc8PuINdFwfJxGCWL
         AbyVuNs+8bLcPc5nM2mzFkTeKof4W/l+Buv/y/XYbpO2YqTALi5hphm38dhvea77J6Fd
         ry9uVOk3b8iBHTCAypryrhpwAkDS61eUb/g65h+kfG2WQliFF3TRbLbvgL6PhvooT5or
         jChRc1GNVDW2MxIXc3jP1NNy+cifzmddt5scnf24i7Dcc/WDEVYe4bCfIx9rs9TZqmEA
         Nltkif9x+xJgk3pQfZ0Q4AZftQBa48uJ1G+dCzA8y5alUFkyUDTad3+g9hnu44Xhz1yO
         YBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769379; x=1798374179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLo9ENZC2HUfYKuRnPjTRe+32g+LUC3y39pzJDAn9wk=;
        b=oxmBUWHoVQq4/Gt5lqATh3W8GSANX1lgF1DbiRCkVb8EBtQgbDdZSyinNnZyPKRkus
         ASA+BFUC9dQOXBnz5ULnE0Ox5fb1XaIY4p6jrrNZ0KPtJloVMk7IBlwZhhU9eMM9JjSU
         LWZGcWqGeiq1lp53Y7U2rvOL7hlbvZfb4G7F5QeT12NWBOojXohMEWgu9fifuZtReDNX
         yG1HcQ9NmgyLlsH296mvle9B32kCfC/wMTZkm1ooBd6QLBTZ6Dxan2j+Dt5/iHnNsGuT
         2DJff8b17QeVny0FrjUg1iv7UUVtA2/u81Fb6k3KqbyQF7zgbwOA1U4kT3GfOB3UY35P
         +Zkw==
X-Forwarded-Encrypted: i=1; AL+hErHk+nySGzBfQ/ftwUTrN4PI5ZknwIiVYW4SZ6C9uqA3V8AoCclyb0XXaEI3x8OEw43ElgiOVHFUyQyp/DU6ewlA@lists.infradead.org
X-Gm-Message-State: AB4q+uFibYxfUFTxT/MuBBgmnetSSqZ69OxwxKzF70sp709zpiima0zn
	p2VPagOF5eiqcwsPO7IVApUMPDAdbqY2k/X9jeooq3FHLC9To2epongM
X-Gm-Gg: AZFdTZe9YBVyY80PW6PnvDHftEGLZrkkltqYj6tGV/kr9Kk7TOJEY/Kxoi7X2hjpeC8
	wU9aCrTrdihmogJMNfTmDLjXn0fgbk2KCOYHQSY/sWZVUu8S395W3yENyFNwGgFK3JU+CK6js/v
	KBumgMSClUt/4k7gYPN20INv8RlglwuSsQC2W7F4B6QfvfmkHBVoTMEtpl93PfnOFXyZ+qbIVDQ
	EwIehhMQmZY4YFMZjNRwBRnXi3BhWjKr+/gNirGW9VlQP42C9208vMM0HbKkK4Inindqx1W9bGQ
	7caYwvLhblV8TCGQ6eeCoOkEzjtl4+8M4+sfwqe99rYHyJ+YUdYayILWg1tgvOx4We9ozpZPZM0
	UicWbIzGatNMFxKqL/ettF2wAqZgE1eXqwZCtEAadnkKCX2syzx5irucNnx3XyscKDPJ7jLadU8
	Km36vCwjWaIaAI9HLtxC5RDIvW2r3DCEpHyUZ3DVUsMrExVKNtC2fzKnCHGFt6AoCj1WJWkANy6
	MwTLwMOWw50is84b4HcgyMyq8jPIc3HVLjPD69O6r1ZyGWRwQRbfmscUp8puYxv1Kye4coXKbHZ
	3tjZzmzyJETKqzJJGbgqwh4QV2EQgLjzexYJy1kmYLQbqUlmYS3xpPLTJ6BYz+O/M+739OAbJQ=
	=
X-Received: by 2002:a05:6000:29c2:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4ee5051445emr6977996f8f.4.1797769379155;
        Sun, 20 Dec 2026 04:22:59 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:58 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:20 +0200
Subject: [PATCH v7 06/10] iio: adc: at91_adc: use
 device_property_match_string() for resolution
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-6-9ef936d4e3d9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1891;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=PrlsfmjE3BT4ILgvcg/34Qoa0qrYTLQrTUicnaebo0M=;
 b=3xgd6UpL1uCqLW8ExcqWPcmphyb/KEkpWtDZ5aVNrDlmUDZfgrssIHe4xodJNpLV00hAS7AFh
 8ILoxzNMnyaBn8o9laZr0XDhiQJ/QJ6ct/xvYG3RaVU2qE85mR85BCt
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042300_836937_DFCB7071 
X-CRM114-Status: GOOD (  12.58  )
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

of_property_read_string() returns the raw string, which the driver then
compares with strcmp().  device_property_match_string() does both in one
step and uses the same firmware-agnostic property API as the rest of the
driver, so the local string pointer can go away.

This was the last OF-specific call, so drop the device_node and
<linux/of.h> as well.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index f69ec5653546..565709010ae5 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -16,7 +16,6 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/sched.h>
@@ -998,14 +997,12 @@ static void at91_ts_unregister(struct at91_adc_state *st)
 static int at91_adc_probe(struct platform_device *pdev)
 {
 	unsigned int prsc, mstrclk, ticks, adc_clk, adc_clk_khz, shtim;
-	struct device_node *node = pdev->dev.of_node;
 	struct device *dev = &pdev->dev;
 	const char *propname;
 	int ret;
 	struct iio_dev *idev;
 	struct at91_adc_state *st;
 	u32 reg, prop;
-	const char *s;
 
 	idev = devm_iio_device_alloc(&pdev->dev, sizeof(struct at91_adc_state));
 	if (!idev)
@@ -1051,8 +1048,7 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st->res = st->caps->high_res_bits;
 	if (st->caps->low_res_bits &&
-	    !of_property_read_string(node, "atmel,adc-use-res", &s)
-	    && !strcmp(s, "lowres"))
+	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
 		st->res = st->caps->low_res_bits;
 
 	dev_info(&idev->dev, "Resolution used: %u bits\n", st->res);

-- 
2.56.1


