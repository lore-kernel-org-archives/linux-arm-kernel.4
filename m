Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF0606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xMuXWinv;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qW032R+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=; b=xMuXWinvtVSovH
	ujUC9AvUj6yk04vP+U+V6cgTsIJ84lIhFpTcc//7ljMjV9w1xV9jn918rUvEK4a921H/eQ08TriiH
	8VC2RE8MwOaiSzz3lLoxh2TPN6IN8azGmT7VaZHSNrI8xfQWScZj01uFEAI+wmyjH+pRfJiBsp0iw
	MWIgBbjba5peXbEKpDv7O/+0mJ+N3R0YwZL7Mb7MYA2S66D0VU8TFA1EdGW+AbGkxp07T+8U2wmDf
	kZrEnkfHu5suo5jDIZ7sXcaRRw4MiyQiPsNSKrJ2GRdqy4L5DQDauRC311Na6VYtdG6udmzS62vYA
	NgsLo08fj9YwD/Kius4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZu5-00000004F5O-2BNM;
	Tue, 29 Dec 2026 16:18:25 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZu0-00000004F2w-0D90
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:18:23 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso14567455e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561098; x=1799165898; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=qW032R+bcY/eUnXzfq0Cdbshg9C8F1vcmqAwSbDzQFJF1Rwe/cyQoh/AqX462dwiJs
         AY3MCSztotetzgxpa0+EsP6TYVv5uYPd928jyyM55nvPYRULmG1ie4Egiuf5LdrsCo6n
         1R4I6LeFEuRBavE8O6naLGnV/6GFJ/rv67s5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561098; x=1799165898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=CoSUsQpzgJx8thAwpz96C6IDTGdzqdHxYsT1cfFX9ff+HaONJ8y+n01+a3mAmS6K2a
         pgsn0F46T3VRQW59uIIi7dKkLn0TvyXUGj6vTBMvc8fJ9g6DbJ0kcAXI6sWAL0+ekU5j
         9VDeb/lHBUDcDxf6X4xAdMjMaVBJRx1HDaKkqZu4N0et1yOMH7lmMlRXxJumG2DEaXa3
         VJSQWZD0en9CkcasRHlxwCBquvSzuITEKqEdVMdap4jS3EcnB61hg1E5KxiMUHoUAtxG
         qcTdjutntHWBY12LmQut5XZxwP/t+BCTNWqAlYOz/jWDzeo2nz6OnqBaQroV9iGaE2UH
         5u6g==
X-Forwarded-Encrypted: i=1; AL+hErHU1p8DJULUS33Tn/QYd1iwHuPTK3U/ckzmkwXfn7zDxrMQWT+dlwuiJnxyzO9ppomV2O2bPiy4ei62Jbt3omGC@lists.infradead.org
X-Gm-Message-State: AB4q+uGJNn8leBICfBTjjyoGbQRbqhjZkDms4415ZjwUVqonEiYjzyjU
	nd3H0zkJkrVFqElbvFxjixfpZxAgSAxeiO8X+It4W19z+mv/asoMykkFyASBJvHs+UI=
X-Gm-Gg: AZFdTZdedhcZ6uUZEU2FyFFC+tQG8SoL+AuFGfJ7eOQySRYmaSHijznJe7YqEZk93ux
	EbFxoOtp/N60SdeYVsDyKZenwUpcZVLu4VR7oEvmIBlSIj5aEj+AMoiT0kWnO1lrn3qj5sugKJc
	U1bgRM6tKpvqs008ty2O1279Y9CwBVcDPSyHVOfUNtd4lMdjvuniFutluzVqjTl+UOAiP0TJfso
	lH/i/0Yo+JCbCR8VYjX0GhL21lKANUflCANPRs9m6WedVDRb3kxoDzbfPQ2vJZJrmx7z/BYB5Td
	r5S9cTlSlL/9e/wKfuvfV30z+WksDXbMmB9EjIOt05T9rYqN7QFPcoJe5WBbhi79W/TZx2wsDur
	VW5EvV08ydreZKg611xYhWtnjSnJi2h7JBI8k5saq1nvKBRN17iTOfj/JZyIXiooL4KV7fAUYsr
	wFJSpvQjdP9JUKykmqHFwgqzT7t9SYtT2YkkjebPmsMZt2qKj6wI+rJYev5cZcvHRybMcl3Hogp
	ztwoTnYWDaFnzZHE4JPhCTCEKIBvaAzaN7IEKFlBg792BFHCiZ/UrpTNSD3PqoNj1iQ0zJ07yxb
	0rQAUkR4JayQcOg3gUc1eHhrErIbmhVT0vPkifSTEYTMz0LK0xeGLOywcOyBfwtGLMN+0mBdCGI
	WoCf2S34lyv1M2uVgy7H8BhI7RLSw3BoXNjhtpNLsQ+5d/ahy886gYcmacZjMf2yCw0dqqjW8fd
	dz0Fu5a4gOLJooBBudhQ9a8ACwJCYdDkakDvZDCEY1845x
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr358812845e9.24.1798561098181;
        Tue, 29 Dec 2026 08:18:18 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:17 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:17:59 +0100
Message-ID: <20261229161806.384921-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_081820_160314_DDDF2123 
X-CRM114-Status: GOOD (  17.16  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/gpu/drm/mxsfb/mxsfb_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 33 ++++++++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 43d5590b1829..f0d4739f860f 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -31,6 +31,7 @@
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_panel.h>
@@ -110,6 +111,7 @@ static const struct drm_mode_config_funcs mxsfb_mode_config_funcs = {
 	.fb_create		= mxsfb_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..96cd80c6e76c 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -35,6 +35,18 @@
 /* 1 second delay should be plenty of time for block reset */
 #define RESET_TIMEOUT		1000000
 
+static void mxsfb_hw_get(struct mxsfb_drm_private *mxsfb)
+{
+	pm_runtime_get_sync(mxsfb->drm->dev);
+	mxsfb_enable_axi_clk(mxsfb);
+}
+
+static void mxsfb_hw_put(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_disable_axi_clk(mxsfb);
+	pm_runtime_put_sync(mxsfb->drm->dev);
+}
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -205,7 +217,7 @@ static void mxsfb_enable_controller(struct mxsfb_drm_private *mxsfb)
 	writel(CTRL_RUN, mxsfb->base + LCDC_CTRL + REG_SET);
 }
 
-static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+static void mxsfb_stop_controller(struct mxsfb_drm_private *mxsfb)
 {
 	u32 reg;
 
@@ -221,6 +233,11 @@ static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
 	reg = readl(mxsfb->base + LCDC_VDCTRL4);
 	reg &= ~VDCTRL4_SYNC_SIGNALS_ON;
 	writel(reg, mxsfb->base + LCDC_VDCTRL4);
+}
+
+static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_stop_controller(mxsfb);
 
 	clk_disable_unprepare(mxsfb->clk);
 	if (mxsfb->clk_disp_axi)
@@ -433,6 +450,19 @@ static void mxsfb_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void mxsfb_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+
+	mxsfb_hw_get(mxsfb);
+
+	/* The bootloader may have left the controller running */
+	if (readl(mxsfb->base + LCDC_CTRL) & CTRL_RUN)
+		mxsfb_stop_controller(mxsfb);
+
+	mxsfb_hw_put(mxsfb);
+}
+
 static int mxsfb_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
@@ -493,6 +523,7 @@ static const struct drm_crtc_helper_funcs mxsfb_crtc_helper_funcs = {
 	.atomic_flush = mxsfb_crtc_atomic_flush,
 	.atomic_enable = mxsfb_crtc_atomic_enable,
 	.atomic_disable = mxsfb_crtc_atomic_disable,
+	.hw_reset = mxsfb_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs mxsfb_crtc_funcs = {
-- 
2.43.0


