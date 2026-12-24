Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC23606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RV5qxqms;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTSQpWWQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BHHjer/VqeYPamromATcB3EDibbGAy3YLdF7L0UNRjo=; b=RV5qxqms6UqnGn8sbHDM92KcMW
	rOgmA6UWbs7QzcbTHuKx20XlnjEGoAk7K/XQDWizJS5uJ8cmVr/4v/IedopG5jH3pRPlzciJ6vZ+3
	1ioqgPU0cXIRZUQ0dORbAsnbbL+v+H7xHR5QjWoKmY+IK35CAtK1i51Rh0JOkaKwpJMT0KRMAoOeC
	7UUDQepYj5UFZoQkW3lLr0Tx/hGh68fY0c8bVE7WUGVrPrZTse9bLUAn05wUVi4fY9EqPx9IFbBPC
	LzmLYY0slB8pl+OcIV6JJ7Vm0m8Ip3Oq+RzhQbUOSig/fDDwFzR7inQaVRh7smtWWHZevQcPpIQzS
	Ot+ZBYhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghfn-0000000F1wl-3kfX;
	Thu, 24 Dec 2026 12:11:55 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghfl-0000000F1wJ-0nBj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:11:54 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f14dee8137so517287f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 04:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114311; x=1798719111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHHjer/VqeYPamromATcB3EDibbGAy3YLdF7L0UNRjo=;
        b=jTSQpWWQ9RK+o3U3zusUGgSqQnER/8/sLP6jtHry/g3/nda5qS5qyvtFw4GujXXiJ4
         T1wysVUqofra7hNt4PwUwc0tTz8ky5pRJPY9yYlOpIBaPFsLVeOeU4GeP6G+WpuYk4M4
         dbl8UYnNXzf+VauxB+uM7X3HuoAe0hgem5oFXbcpiE4jHAffwaNMntXEYsSXC22XWZGA
         q/TkLtpkK6R1YlYiABZAxFrSe1A+OREXOqc//WmylDRcY4JGSbB4PcXxWz7HTtO/MVmf
         H5MkSdYv8GYYbYFKRKlRRN0jPUuvj9ZXicZwfBd6dSyUyWMvwTw+gewWGA4acHbqFzQ3
         EIXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114311; x=1798719111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHHjer/VqeYPamromATcB3EDibbGAy3YLdF7L0UNRjo=;
        b=FxSnM4yzQqL2/n3S6XGqvq44fo9wBKcnW66YbUMzLTcVuu9IeDxNcELOS6vSpbYZpF
         /9ml8cbsyPeyhQK/tUv8FiO7jzgXAtdrF6rGGIxEV0x78L6nfaQm0q1C3A74eLkwewVE
         V3/alzmjky7FQ9LA1qo9C48/4f/6RjOPmBEoarkdiiyaimY2KI6Rbad0HN+LZ+nsI82+
         /lGyggny4gr0OrSK2cDebc1KxpkW6TMU7DIjTCU0XLjm9bfD/fTg2Xb99JZ9UZQl6ynP
         6qvuIvXcw2uFaNdowX2Z9aI0ugdAJ5EVg9B+z4CEdWoRGQa7nmNopDDMOKy48NtBrzK/
         p5zQ==
X-Forwarded-Encrypted: i=1; AL+hErFt9XKyRtWvOPWP5g329lojHWYkhyrhPduGmyhQ4G1mqewek7ql/Jb033+GiDeyHl0ItX60Y7EpYvk6bQIR6tgH@lists.infradead.org
X-Gm-Message-State: AB4q+uHHjTOGLNIl0xrxgs8LkZW+OtfD0mYCBzUXzORLBEvTqCZvccaG
	2bWJ0RTE7PJxk0kSw/qejlOWCqaPw6r3jPqDsB28P/+vWD6K/8ZvFGeQ
X-Gm-Gg: AZFdTZcsT0yr3q5T4p+IhGGu55Qyn67kR2jK8nm0b8R2/PQZ+2nZ7YLJCZqbZ6VSidW
	+ovckXPmLL2iNckQ3V3S22Bm0qjAHoT0x2bQix6UUj0ChROk1MapPfHI5tXqVjQf13aiqmg5jFR
	rBhLUsI+V48iFBz45/9FdbxRPz6Xpy5YSxNo4mv69FLWDLMHaazgd5THK4ZL+nKY/MS8zpsKa+x
	cfQ53xc0iOuxKhqNOYV4FBaeRL0YdSzMdd4WCyftnu2xqoZ7q+rvgcmU2qZvLq08lJWHR+reZ28
	Un4U4bhbWS2/UmrtS+rxQekqdCkI+v0PzbiCIBa4PCWObBisOeMdfv06LOYPE9+S63AkjBWDlRT
	Ko7gRNIHLDhUlAm/Vgg+Do8VTb+q9FfwZNXyXfOYV6Mk/g2/5AZtiLWLwe883G6s/ngOTbdR1Kz
	rXKNSMvpoicIACKFdq0ISkXdFCjPqVjLy6/JeqJG6Zyvwa+kTd+g/Ngk5n95w0mWZUjg6JwvDVP
	yV3YbxGFZC+utkDgAvaSE4DaYdRw8wDGAMALxRzRkxtPwuzvZbkKRvC0U/2SXLjcCcN24qLWXNU
	/GIbkaz9jNw6RGnsr3yzKvh4sLDphHLn9D4/S7LEEhsvyZEtwL/uQRuhykrVGgJwKBTjLkEUs5S
	Gj3rB1xWkgUM9t146CQI4VezHAEgmDupv
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr17506632f8f.3.1798114310816;
        Thu, 24 Dec 2026 04:11:50 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at. [217.149.162.234])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm5676381f8f.2.2026.12.24.04.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:11:50 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>,
	Dharma Balasubiramani <dharma.b@microchip.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] drm/atmel-hlcdc: convert to drm_mode_config_helper_suspend/resume()
Date: Thu, 24 Dec 2026 13:11:46 +0100
Message-ID: <20261224121146.106905-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_041153_242676_A07829F5 
X-CRM114-Status: GOOD (  13.65  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use drm_mode_config_helper_suspend() and drm_mode_config_helper_resume()

instead of open-coding suspend/resume state handling with

drm_atomic_helper_suspend/resume(), and remove the now unused

suspend.state field from struct atmel_hlcdc_dc.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c | 13 ++++++-------
 drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h |  2 --
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c
index 2f41bce574..034c00c6c8 100644
--- a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c
+++ b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.c
@@ -24,6 +24,7 @@
 #include <drm/drm_fourcc.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -983,13 +984,11 @@ static int atmel_hlcdc_dc_drm_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct atmel_hlcdc_dc *dc = drm_dev->dev_private;
 	struct regmap *regmap = dc->hlcdc->regmap;
-	struct drm_atomic_commit *state;
-
-	state = drm_atomic_helper_suspend(drm_dev);
-	if (IS_ERR(state))
-		return PTR_ERR(state);
+	int ret;
 
-	dc->suspend.state = state;
+	ret = drm_mode_config_helper_suspend(drm_dev);
+	if (ret)
+		return ret;
 
 	regmap_read(regmap, ATMEL_HLCDC_IMR, &dc->suspend.imr);
 	regmap_write(regmap, ATMEL_HLCDC_IDR, dc->suspend.imr);
@@ -1006,7 +1005,7 @@ static int atmel_hlcdc_dc_drm_resume(struct device *dev)
 	clk_prepare_enable(dc->hlcdc->periph_clk);
 	regmap_write(dc->hlcdc->regmap, ATMEL_HLCDC_IER, dc->suspend.imr);
 
-	return drm_atomic_helper_resume(drm_dev, dc->suspend.state);
+	return drm_mode_config_helper_resume(drm_dev);
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(atmel_hlcdc_dc_drm_pm_ops,
diff --git a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h
index 390dfbf3c7..cbd44a2f24 100644
--- a/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h
+++ b/drivers/gpu/drm/atmel-hlcdc/atmel_hlcdc_dc.h
@@ -343,7 +343,6 @@ atmel_hlcdc_layer_to_plane(struct atmel_hlcdc_layer *layer)
  * @layers: active HLCDC layers
  * @suspend: used to store the HLCDC state when entering suspend
  * @suspend.imr: used to read/write LCDC Interrupt Mask Register
- * @suspend.state: Atomic commit structure
  */
 struct atmel_hlcdc_dc {
 	const struct atmel_hlcdc_dc_desc *desc;
@@ -354,7 +353,6 @@ struct atmel_hlcdc_dc {
 	struct atmel_hlcdc_layer *layers[ATMEL_HLCDC_MAX_LAYERS];
 	struct {
 		u32 imr;
-		struct drm_atomic_commit *state;
 	} suspend;
 };
 
-- 
2.53.0


