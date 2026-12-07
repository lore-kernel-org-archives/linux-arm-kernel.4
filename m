Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2BF606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jW9X3NYI;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QZhUIXEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=; b=jW9X3NYI64aqt7ii92qCdAlgAJ
	K94YqzzaCrvMB67LMJDbMmCxoNgbP8gws+PaAQv73d8GCn19mhTUXDjh47gEYu82KVUm+epj0UERq
	9TEaK2qQRXcv0a9K0uHr9m4VAd4pFzLmpCW4acCqQ442iggnBdH4+xVQZnVYgo8H/N6Gt8Hhtna+b
	K927GxjYHCmINOZF4XbhC/1hbAAqjDtPgGmeSm1Q2I8Gj/6oPjQxRRfJe+5PZhK8tk074vJhOlhpL
	D2J4ttADAUxk2okhGfS45+a7dEXIyPvojDZmYKwz1Xp6htv6xJVB49ov0CQ913H8PMO2Hsyxmyejl
	CeG3+08A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaahc-00000006DJA-0sWR;
	Mon, 07 Dec 2026 15:32:32 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaahZ-00000006DHe-1DZH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:32:30 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2308639f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796657547; x=1797262347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
        b=QZhUIXEbitAPSC9TC88T7YcgOZ7VVItv7oLIt7nVlSxflLrL8rw58ZrGEzOoaEPX4m
         W3X9XCUR1NwbhWXt28tptCxNKJ8lyZdr+riQZRkgu3mkCtFVCJe3/nuxLTgO4HhIdy7G
         2PuV5a2rqIg/C6IlB7yBpe07fc2mqJIP0Kol8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657547; x=1797262347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
        b=wc7P6h+VkuHXL+sGPrGv9aJR2Dqo8OlSXYt6qPcBpF1K00MldA2UK0yoNRxp8DJovi
         E/EX/9XYGFFQddUaTMcNidzkFfOY1VjpLkCAIsWM0yC1cHDW97P+6xUFHh8KKnGmx4Mi
         ddgeFJAQtyfMxR73Bk1gBijpAwB5apG5+GcRgq4E/dK3HiHPObCJg2/dFnexX57luzBY
         JVGo/NIWzd/NiLZOsBmjdY9LxkMorYGZqq21wbP1TjjLNh5gKshQo26/LFwhlkp18WLb
         5HDa7qcJY3lY8laS2VgDSRuY96CuDhZoLYL6zTTHlw9DY9ObACbXs0QwVzqNP6gNwomF
         x8lA==
X-Forwarded-Encrypted: i=1; AL+hErGXwMFh63zOWWHHneiBz4xL2/NdNjKkmHq/IRhbiHQq1iKYmzrnAInF21O12Xaxidh/OOiqZz15+Q6JaFfAEjNS@lists.infradead.org
X-Gm-Message-State: APuU4Z8hVdWlPisAKti3hKkLfqtAWergbNU1+tN9LyewhXYKasNT2NTZ
	0LLMthllR2QBgsL35BxUyRowFMr8WDMXVaRZeyieTDwSpvOcC/T+CzAuNvUfGnYUReqJawG6yHg
	VmGHu
X-Gm-Gg: AZFdTZfOhwKnDaYmHeoti8BHuQW0GF09mGOAyI8nlcUlydYSeqDdLR0uwqS7k7e6Ywr
	B8B/sff1IBryN7C1ZH9kqFX8ZvHNVHYkzmcrNb2+s/a/NH/bcvXFxsuuT4ZdJAHeMVfGb/dzabF
	lhBTzTFxR9G1BOtVl3p+DmMDgR88C+CHa/tvNLtGnKq8Ud8chArOY9yl4DcEG6hBDRJD7c+rOo6
	cuc/pR7dVHQ6RLbe7314g3Gp6hHX65rC8u5BEle65v8giKVenB83xhI0bG/e6UfFZ1gl5MAElzk
	kSWCNv5qP5CCW9usFAOnFA275c4GlVW3h+4QHb/kR4AK1oDzU7eo1P83i9LLzxnGy6yuW5cPBAZ
	RUSIgGYFSHwwuY8ATCm1Ks1VLE6T7t/tJOMzJWPyHvzikF2jrM95iUUAsmIFCsJgZqpf8R0MmyS
	DaJtQYkbp+lKtpPxPhfMVGTskTVq177E72tFBSDgu6GXakAMDKngeXdYAXna/hZeg99xJoVh+WI
	yahKmYIBsvPRbZLbEVJJfSrvi8+4REw3Lb2W9u2RNVAuwa3Dz82/mKiqG2F27/FGCiZ3eAIxczY
	EH+JKF/1vMBi+GDyeg+pES1xO1rz8wwduQvv4bqMA3pSmxq+zITu2qK5StZibe7ols1e7TKI3k+
	/5rz4cucgLPM/ad5awY5kE/VPO39pXqngbmhZ/iip5dSc8/T0mrYKZgMVCnRnjOotSCPC1MCNlb
	frtXMpmeGt9LFzx4/cWN3OvJyw3Q==
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbeb8fd385mr205298995e9.30.1796657547243;
        Mon, 07 Dec 2026 07:32:27 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm22898006f8f.14.2026.12.07.07.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:26 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Yannick Fertre <yannick.fertre@foss.st.com>,
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Philippe Cornu <philippe.cornu@foss.st.com>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [RFC PATCH] drm/stm: ltdc: disable the LTDC left enabled by the bootloader
Date: Mon,  7 Dec 2026 16:32:13 +0100
Message-ID: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073229_366324_646B0669 
X-CRM114-Status: GOOD (  18.78  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the firmware framebuffer releases the LTDC clocks. If the
bootloader left the LTDC enabled, they are gated while it is still
fetching the framebuffer, which may hang the system, as seen on the
Engicam MicroGEA-STM32MP257D-RMM.

Disable the LTDC before removing the firmware framebuffer and give
it time to stop, as gating the clocks right after disabling it is
not safe either.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam MicroGEA-STM32MP257D-RMM with the display left
on by U-Boot. Without the patch the board hung in 4 of about 780 cold
boots, with the patch in none of 639.

I do not know why gating the clocks of a running LTDC hangs this
board, hence the RFC. The ST downstream tree keeps the LTDC clocks
enabled across the removal of the firmware framebuffer instead. Would
you rather have that approach in mainline?

 drivers/gpu/drm/stm/drv.c  |  4 +++
 drivers/gpu/drm/stm/ltdc.c | 62 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h |  3 ++
 3 files changed, 69 insertions(+)

diff --git a/drivers/gpu/drm/stm/drv.c b/drivers/gpu/drm/stm/drv.c
index 0967b9b3451d..97a65e978a9b 100644
--- a/drivers/gpu/drm/stm/drv.c
+++ b/drivers/gpu/drm/stm/drv.c
@@ -190,6 +190,10 @@ static int stm_drm_platform_probe(struct platform_device *pdev)
 
 	DRM_DEBUG("%s\n", __func__);
 
+	ret = ltdc_stop(pdev);
+	if (ret)
+		return ret;
+
 	ret = aperture_remove_all_conflicting_devices(drv_driver.name);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 5311e0b3e8dc..c6b1c59a7c5e 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -12,6 +12,7 @@
 #include <linux/component.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/io.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -1921,6 +1922,67 @@ int ltdc_resume(struct drm_device *ddev)
 	return ret;
 }
 
+/*
+ * The clocks of an LTDC left enabled by the bootloader must not be gated while
+ * it is fetching the framebuffer, so disable it before they are released.
+ */
+int ltdc_stop(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk *pixel_clk, *bus_clk;
+	struct resource *res;
+	void __iomem *regs;
+	int ret;
+	u32 gcr;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	pixel_clk = clk_get(dev, "lcd");
+	if (IS_ERR(pixel_clk))
+		return PTR_ERR(pixel_clk);
+
+	bus_clk = clk_get_optional(dev, "bus");
+	if (IS_ERR(bus_clk)) {
+		ret = PTR_ERR(bus_clk);
+		goto put_pixel_clk;
+	}
+
+	ret = clk_prepare_enable(pixel_clk);
+	if (ret)
+		goto put_bus_clk;
+
+	ret = clk_prepare_enable(bus_clk);
+	if (ret)
+		goto disable_pixel_clk;
+
+	regs = ioremap(res->start, resource_size(res));
+	if (!regs) {
+		ret = -ENOMEM;
+		goto disable_bus_clk;
+	}
+
+	gcr = readl(regs + LTDC_GCR);
+	if (gcr & GCR_LTDCEN) {
+		writel(gcr & ~GCR_LTDCEN, regs + LTDC_GCR);
+		/* Let the LTDC stop before its clocks can be gated */
+		usleep_range(5000, 6000);
+	}
+
+	iounmap(regs);
+disable_bus_clk:
+	clk_disable_unprepare(bus_clk);
+disable_pixel_clk:
+	clk_disable_unprepare(pixel_clk);
+put_bus_clk:
+	clk_put(bus_clk);
+put_pixel_clk:
+	clk_put(pixel_clk);
+
+	return ret;
+}
+
 int ltdc_load(struct drm_device *ddev)
 {
 	struct platform_device *pdev = to_platform_device(ddev->dev);
diff --git a/drivers/gpu/drm/stm/ltdc.h b/drivers/gpu/drm/stm/ltdc.h
index 452352e645d7..d319fc054372 100644
--- a/drivers/gpu/drm/stm/ltdc.h
+++ b/drivers/gpu/drm/stm/ltdc.h
@@ -63,6 +63,9 @@ struct ltdc_device {
 	bool crc_active;
 };
 
+struct platform_device;
+
+int ltdc_stop(struct platform_device *pdev);
 int ltdc_load(struct drm_device *ddev);
 void ltdc_unload(struct drm_device *ddev);
 void ltdc_suspend(struct drm_device *ddev);
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
branch: drm-stm-ltdc-stop

-- 
2.43.0


