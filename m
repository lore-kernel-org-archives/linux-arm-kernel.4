Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D611606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yDO/oxA6;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=IpYpBZHi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jv69t6qY8zyBILJLLEXrysMepmivA84d6TfjUBPnJD0=; b=yDO/oxA6peVQlJ
	xGlYPhLqtRJgrEEnqaDeOhHv1TLwg1zCWnkJs4wb9xwyu7Dm1UPN95C/1GrtaaPHJ4JnvE/U2XFD+
	oW/9Vw78csUZmBBRhu9Pse/UJnaN05iGRwsxpvYN+bE3drsq7XcdmRwsPss9Wo0GCCt5mDUwa4Uk4
	O3FttvldLsI8toop4pxut+k0CyYy193bC31muk30yZiODen3zW6TEWfFC/i4rO4OE4w3jzTNJ5mIq
	jkkz+f7oZiMYXPjv9Ge8r0yODOauwKBIP/P+3sHtkilj8pbIdJiK/7kDv2Nk9W8eodPOv0oMF49Ms
	dB3xkt/LpgjGnhkj95cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhk5-0000000BBtm-3sl9;
	Wed, 02 Dec 2026 10:39:17 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhk3-0000000BBqe-0lRq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:39:16 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a358881793so6854580f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207953; x=1796812753; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jv69t6qY8zyBILJLLEXrysMepmivA84d6TfjUBPnJD0=;
        b=IpYpBZHitytWIpspIl5qNkyMTquEzfj3Boul5eyfMrnUfb6gsYyh8znq3NhD0TeXZF
         53fwt68z0K94s4P+IVlTEq8HZiaGDCNI3IV3VTwjbzoEzXOh4FudAJy8SdOGiU8fN/mv
         +4TEKtc0l0RarUYN9oa4GRI/IeyTPdudfS8sE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207953; x=1796812753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jv69t6qY8zyBILJLLEXrysMepmivA84d6TfjUBPnJD0=;
        b=LlThtzbb3Ve11VR/0FPyDLE8y3YAYOvwsf5T9dVn52DrTv204LckAEgBSzzPGuDiba
         ipg1sVhgIvNpPhi5dbrWeRBk8XA0/x+GEBNR0+0lcy2TYxSkynBNiHRSAdmEZcClE8lD
         8rf8BwJ/tox4F2wBHIe0pU2ULQFmztsE/ZULSjiS33PwlvDvoiXEatxGuIBkvz6w8u0y
         uFkLWPE7Z9jHbfZG7hDbEBo6eenxry0s149tY6JNRl6dLw3lNXPz5AR7dJPapPcZqYWy
         ocxgXXH2lj9Q1VpwTx7IV9PUoWZz370INLiGols6T9NCj00LclGIjNGymM0h7X556eCu
         8Z0Q==
X-Forwarded-Encrypted: i=1; AL+hErFtvp5dql/z9ZKlG7M5QQ+RhVWlhRYiDhtDjEM9yXFrmT7TRCk6R+rtHIwpCfDW14KIGACK1X3CZ6wnzJyfkFva@lists.infradead.org
X-Gm-Message-State: APuU4Z+lz+7n50IBqc3PvyWmrjtH3ux5E7PCk6dXXn41xKqhMH0BqX7C
	rQzKb4Av/oY6VUB0RAZmcDZLb7n7Pf9g+qoW73UIXbeeyf9xJ2hXMieeXlCENDryoOg=
X-Gm-Gg: AZFdTZe/zjAnTHtWckdHNjFFIds/NVnu7nnNNGk0h3LuqvudZPgU48HYEyTSntPhaAf
	lNvyYm4XUY7vobBQD+YjXQ0TYVWtPVQFHzZNhTsIt4BgNaCbn4YXJusl+dYJqxVX336EUdRCUe0
	nU8qHxIBsy/+l//tgsayHIDsaJdP2kSDMNWUgJFdjU0W3DYMfa7LE7SDHlnbDgfybvOE81TlVLT
	fik7a0/MoLZGsM/aKBJ7VPzY++LLnwdQE5a8IjwqVdB60nhxdsJuZ3nr9wE4h4Rorcw5le9y/75
	7zPZAZwSnIeKedow52xjaa3Xszg2EchfSOs4HWcSX4zqhgjSqCpTO71tvQRPfvVBsee3HZxcH4E
	NgyF312CvBYIK32c8vJMrPxtSD9RhSVgizXkGQpgkqwvop82eAl60TvWw8ylpiWTdvcNepwFJTv
	5kSXFFYjpVbG1x8/g9Xs/AVzKivxjli4zplZ2k0AHkfXI+HOoY/5f5zxsDS9+kgJ5i4kEHXZTWW
	9wdYzisXN5VSGUTpAlMrj21MnQGtLReZhlp0apPQtUUyHLwuEQ0YL+zXfIUHt2DX3fYB4Ihj00a
	uIBc7dAMpA0mb22KEemQZ8/a/TPs4ZftS7fu0FHHgJx50KH9KXVi53t6cj5tnY8GARFGN1/FYKH
	VmHXpWkOzPWe3uuWc/avdHxLH/44aSNQBbYN2U805RQ==
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr64308048f8f.55.1796207953326;
        Wed, 02 Dec 2026 02:39:13 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:12 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
Date: Wed,  2 Dec 2026 11:38:52 +0100
Message-ID: <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023915_380833_D07FA33A 
X-CRM114-Status: GOOD (  23.86  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read out the state of the CRTC and of the planes from the hardware,
so that the first modeset can be skipped when the bootloader has
already set up the display.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Set the atomic_sro_install_state hook of the mode config helpers
- Use drm_atomic_helper_sro_find_refresh_from_clk() for the mode
  clock
- Use drm_atomic_helper_sro_create_gem_dma_object() for the
  framebuffer read out
- Use drm_atomic_helper_plane_compare_state()

 drivers/gpu/drm/mxsfb/mxsfb_drv.c  |   4 +
 drivers/gpu/drm/mxsfb/mxsfb_kms.c  | 336 ++++++++++++++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h |   3 +
 3 files changed, 339 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index f0d4739f860f..0225b8823c11 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -22,6 +22,7 @@
 
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
@@ -112,10 +113,13 @@ static const struct drm_mode_config_funcs mxsfb_mode_config_funcs = {
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
 	.hw_reset		= drm_mode_config_helper_hw_reset,
+	.atomic_sro_readout_state = drm_atomic_helper_sro_readout_state,
 };
 
 static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+	.atomic_sro_build_state = drm_atomic_helper_sro_build_state,
+	.atomic_sro_install_state = drm_atomic_helper_sro_install_state,
 };
 
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index 96cd80c6e76c..61ce64d4bf8c 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -13,10 +13,14 @@
 #include <linux/iopoll.h>
 #include <linux/media-bus-format.h>
 #include <linux/pm_runtime.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
+#include <drm/drm_atomic_uapi.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_crtc.h>
 #include <drm/drm_encoder.h>
@@ -25,6 +29,7 @@
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_atomic_helper.h>
 #include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_plane.h>
 #include <drm/drm_print.h>
 #include <drm/drm_vblank.h>
@@ -47,6 +52,13 @@ static void mxsfb_hw_put(struct mxsfb_drm_private *mxsfb)
 	pm_runtime_put_sync(mxsfb->drm->dev);
 }
 
+/* The overlay plane starts 64 bytes within the framebuffer */
+#define MXSFB_AS_BUF_OFFSET	64
+
+static const struct drm_framebuffer_funcs mxsfb_readout_fb_funcs = {
+	.destroy = drm_gem_fb_destroy,
+};
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -463,6 +475,122 @@ static void mxsfb_crtc_hw_reset(struct drm_crtc *crtc)
 	mxsfb_hw_put(mxsfb);
 }
 
+static bool mxsfb_is_running(struct mxsfb_drm_private *mxsfb)
+{
+	u32 mask = CTRL_RUN | CTRL_DOTCLK_MODE;
+
+	/* A controller being stopped keeps running until the end of frame */
+	return (readl(mxsfb->base + LCDC_CTRL) & mask) == mask;
+}
+
+static int mxsfb_readout_mode(struct mxsfb_drm_private *mxsfb,
+			      struct drm_display_mode *mode)
+{
+	const struct mxsfb_devdata *devdata = mxsfb->devdata;
+	u32 ctrl, vdctrl0, vdctrl2, vdctrl3, reg;
+	unsigned long pixel_clock;
+	u16 hsync_len, vsync_len;
+
+	ctrl = readl(mxsfb->base + LCDC_CTRL);
+	if (!(ctrl & CTRL_DOTCLK_MODE) || !(ctrl & CTRL_MASTER))
+		return -EINVAL;
+
+	vdctrl0 = readl(mxsfb->base + LCDC_VDCTRL0);
+	if (!(vdctrl0 & VDCTRL0_ENABLE_PRESENT) ||
+	    !(vdctrl0 & VDCTRL0_VSYNC_PERIOD_UNIT) ||
+	    !(vdctrl0 & VDCTRL0_VSYNC_PULSE_WIDTH_UNIT))
+		return -EINVAL;
+
+	reg = readl(mxsfb->base + devdata->transfer_count);
+	mode->hdisplay = TRANSFER_COUNT_GET_HCOUNT(reg);
+	mode->vdisplay = TRANSFER_COUNT_GET_VCOUNT(reg);
+
+	mode->vtotal = readl(mxsfb->base + LCDC_VDCTRL1);
+
+	vdctrl2 = readl(mxsfb->base + LCDC_VDCTRL2);
+	mode->htotal = VDCTRL2_GET_HSYNC_PERIOD(vdctrl2);
+	hsync_len = (vdctrl2 >> devdata->hs_wdth_shift) & devdata->hs_wdth_mask;
+	vsync_len = VDCTRL0_GET_VSYNC_PULSE_WIDTH(vdctrl0);
+
+	vdctrl3 = readl(mxsfb->base + LCDC_VDCTRL3);
+	mode->hsync_start = mode->htotal - GET_HOR_WAIT_CNT(vdctrl3);
+	mode->hsync_end = mode->hsync_start + hsync_len;
+	mode->vsync_start = mode->vtotal - GET_VERT_WAIT_CNT(vdctrl3);
+	mode->vsync_end = mode->vsync_start + vsync_len;
+
+	if (!mode->hdisplay || !mode->vdisplay ||
+	    mode->hsync_start < mode->hdisplay ||
+	    mode->vsync_start < mode->vdisplay)
+		return -EINVAL;
+
+	/* The clock rate is rounded and may not match the one of the mode */
+	if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsfb->clk,
+							 mode->htotal,
+							 mode->vtotal,
+							 &pixel_clock))
+		return -EINVAL;
+
+	mode->clock = DIV_ROUND_CLOSEST(pixel_clock, 1000);
+
+	/* An active low sync signal can't be told from an unspecified one */
+	if (vdctrl0 & VDCTRL0_HSYNC_ACT_HIGH)
+		mode->flags |= DRM_MODE_FLAG_PHSYNC;
+	if (vdctrl0 & VDCTRL0_VSYNC_ACT_HIGH)
+		mode->flags |= DRM_MODE_FLAG_PVSYNC;
+
+	mode->type |= DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(mode);
+	drm_mode_set_crtcinfo(mode, 0);
+
+	return 0;
+}
+
+static int mxsfb_crtc_readout_state(struct drm_crtc *crtc,
+				    struct drm_atomic_sro_state *state,
+				    struct drm_crtc_state *crtc_state)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+	struct drm_display_mode mode = {};
+	int ret = 0;
+
+	mxsfb_hw_get(mxsfb);
+
+	if (!mxsfb_is_running(mxsfb))
+		goto out;
+
+	ret = mxsfb_readout_mode(mxsfb, &mode);
+	if (ret)
+		goto out;
+
+	ret = drm_atomic_set_mode_for_crtc(crtc_state, &mode);
+	if (ret)
+		goto out;
+
+	drm_mode_copy(&crtc_state->adjusted_mode, &mode);
+	crtc_state->active = true;
+
+out:
+	mxsfb_hw_put(mxsfb);
+	return ret;
+}
+
+static void mxsfb_crtc_install_state(struct drm_crtc *crtc,
+				     struct drm_crtc_state *crtc_state)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+
+	if (!crtc_state->active)
+		return;
+
+	/* Take the references mxsfb_crtc_atomic_enable() would have taken */
+	mxsfb_hw_get(mxsfb);
+	if (mxsfb->clk_disp_axi)
+		clk_prepare_enable(mxsfb->clk_disp_axi);
+	clk_prepare_enable(mxsfb->clk);
+
+	drm_crtc_vblank_on(crtc);
+}
+
 static int mxsfb_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
@@ -535,6 +663,9 @@ static const struct drm_crtc_funcs mxsfb_crtc_funcs = {
 	.atomic_destroy_state = drm_atomic_helper_crtc_destroy_state,
 	.enable_vblank = mxsfb_crtc_enable_vblank,
 	.disable_vblank = mxsfb_crtc_disable_vblank,
+	.atomic_sro_readout_state = mxsfb_crtc_readout_state,
+	.atomic_sro_install_state = mxsfb_crtc_install_state,
+	.atomic_sro_compare_state = drm_atomic_helper_crtc_compare_state,
 };
 
 static const struct drm_crtc_funcs mxsfb_crtc_with_crc_funcs = {
@@ -546,6 +677,9 @@ static const struct drm_crtc_funcs mxsfb_crtc_with_crc_funcs = {
 	.atomic_destroy_state = drm_atomic_helper_crtc_destroy_state,
 	.enable_vblank = mxsfb_crtc_enable_vblank,
 	.disable_vblank = mxsfb_crtc_disable_vblank,
+	.atomic_sro_readout_state = mxsfb_crtc_readout_state,
+	.atomic_sro_install_state = mxsfb_crtc_install_state,
+	.atomic_sro_compare_state = drm_atomic_helper_crtc_compare_state,
 	.set_crc_source = mxsfb_crtc_set_crc_source,
 	.verify_crc_source = mxsfb_crtc_verify_crc_source,
 };
@@ -554,8 +688,17 @@ static const struct drm_crtc_funcs mxsfb_crtc_with_crc_funcs = {
  * Encoder
  */
 
+static struct drm_crtc *
+mxsfb_encoder_get_current_crtc(struct drm_encoder *encoder)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(encoder->dev);
+
+	return &mxsfb->crtc;
+}
+
 static const struct drm_encoder_funcs mxsfb_encoder_funcs = {
 	.destroy = drm_encoder_cleanup,
+	.atomic_sro_get_current_crtc = mxsfb_encoder_get_current_crtc,
 };
 
 /* -----------------------------------------------------------------------------
@@ -615,7 +758,7 @@ static void mxsfb_plane_overlay_atomic_update(struct drm_plane *plane,
 	 * is understood, live with the 16 initial invalid pixels on the first
 	 * line and start 64 bytes within the framebuffer.
 	 */
-	dma_addr += 64;
+	dma_addr += MXSFB_AS_BUF_OFFSET;
 
 	writel(dma_addr, mxsfb->base + LCDC_AS_NEXT_BUF);
 
@@ -663,6 +806,177 @@ static void mxsfb_plane_overlay_atomic_disable(struct drm_plane *plane,
 	writel(0, mxsfb->base + LCDC_AS_CTRL);
 }
 
+static int mxsfb_plane_readout_state(struct drm_plane *plane,
+				     struct drm_atomic_sro_state *state,
+				     struct drm_plane_state *plane_state,
+				     u32 format, dma_addr_t dma_addr)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(plane->dev);
+	struct drm_crtc *crtc = &mxsfb->crtc;
+	struct drm_crtc_state *crtc_state;
+	struct drm_gem_dma_object *dma_obj;
+	struct drm_framebuffer *fb;
+	size_t size;
+	u32 reg;
+	int ret;
+
+	crtc_state = drm_atomic_sro_get_crtc_state(state, crtc);
+	if (!crtc_state)
+		return -ENODEV;
+
+	fb = kzalloc_obj(*fb);
+	if (!fb)
+		return -ENOMEM;
+
+	/* The planes can be neither scaled nor positioned */
+	reg = readl(mxsfb->base + mxsfb->devdata->transfer_count);
+
+	fb->dev = plane->dev;
+	fb->format = drm_format_info(format);
+	fb->width = TRANSFER_COUNT_GET_HCOUNT(reg);
+	fb->height = TRANSFER_COUNT_GET_VCOUNT(reg);
+	fb->pitches[0] = fb->width * fb->format->cpp[0];
+
+	size = (size_t)fb->pitches[0] * fb->height;
+	dma_obj = drm_atomic_helper_sro_create_gem_dma_object(plane->dev,
+							      dma_addr, size);
+	if (IS_ERR(dma_obj)) {
+		kfree(fb);
+		return PTR_ERR(dma_obj);
+	}
+
+	fb->obj[0] = &dma_obj->base;
+
+	ret = drm_framebuffer_init(plane->dev, fb, &mxsfb_readout_fb_funcs);
+	if (ret) {
+		drm_gem_object_put(fb->obj[0]);
+		kfree(fb);
+		return ret;
+	}
+
+	plane_state->fb = fb;
+	plane_state->crtc = crtc;
+	plane_state->visible = true;
+	plane_state->crtc_w = fb->width;
+	plane_state->crtc_h = fb->height;
+	plane_state->src_w = fb->width << 16;
+	plane_state->src_h = fb->height << 16;
+	plane_state->src.x2 = plane_state->src_w;
+	plane_state->src.y2 = plane_state->src_h;
+	plane_state->dst.x2 = plane_state->crtc_w;
+	plane_state->dst.y2 = plane_state->crtc_h;
+
+	crtc_state->plane_mask |= drm_plane_mask(plane);
+
+	return 0;
+}
+
+static int
+mxsfb_plane_primary_readout_state(struct drm_plane *plane,
+				  struct drm_atomic_sro_state *state,
+				  struct drm_plane_state *plane_state)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(plane->dev);
+	u32 ctrl, ctrl1, format;
+	dma_addr_t dma_addr;
+	int ret = 0;
+
+	mxsfb_hw_get(mxsfb);
+
+	if (!mxsfb_is_running(mxsfb))
+		goto out;
+
+	ctrl = readl(mxsfb->base + LCDC_CTRL);
+	ctrl1 = readl(mxsfb->base + LCDC_CTRL1);
+
+	switch (ctrl & CTRL_WORD_LENGTH_MASK) {
+	case CTRL_WORD_LENGTH_16:
+		format = DRM_FORMAT_RGB565;
+		break;
+	case CTRL_WORD_LENGTH_24:
+		/* Packed pixels are not supported */
+		if (CTRL1_GET_BYTE_PACKAGING(ctrl1) == 0x7) {
+			format = DRM_FORMAT_XRGB8888;
+			break;
+		}
+		fallthrough;
+	default:
+		ret = -EINVAL;
+		goto out;
+	}
+
+	dma_addr = readl(mxsfb->base + mxsfb->devdata->next_buf);
+	ret = mxsfb_plane_readout_state(plane, state, plane_state, format,
+					dma_addr);
+
+out:
+	mxsfb_hw_put(mxsfb);
+	return ret;
+}
+
+static int
+mxsfb_plane_overlay_readout_state(struct drm_plane *plane,
+				  struct drm_atomic_sro_state *state,
+				  struct drm_plane_state *plane_state)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(plane->dev);
+	dma_addr_t dma_addr;
+	u32 ctrl, format;
+	bool alpha;
+	int ret = 0;
+
+	mxsfb_hw_get(mxsfb);
+
+	if (!mxsfb_is_running(mxsfb))
+		goto out;
+
+	ctrl = readl(mxsfb->base + LCDC_AS_CTRL);
+	if (!(ctrl & AS_CTRL_AS_ENABLE))
+		goto out;
+
+	alpha = (ctrl & AS_CTRL_ALPHA_CTRL_MASK) == AS_CTRL_ALPHA_CTRL_EMBEDDED;
+
+	switch (ctrl & AS_CTRL_FORMAT_MASK) {
+	case AS_CTRL_FORMAT_RGB444:
+		format = DRM_FORMAT_XRGB4444;
+		break;
+	case AS_CTRL_FORMAT_ARGB4444:
+		format = DRM_FORMAT_ARGB4444;
+		break;
+	case AS_CTRL_FORMAT_RGB555:
+		format = DRM_FORMAT_XRGB1555;
+		break;
+	case AS_CTRL_FORMAT_ARGB1555:
+		format = DRM_FORMAT_ARGB1555;
+		break;
+	case AS_CTRL_FORMAT_RGB565:
+		format = DRM_FORMAT_RGB565;
+		break;
+	case AS_CTRL_FORMAT_RGB888:
+		format = DRM_FORMAT_XRGB8888;
+		break;
+	case AS_CTRL_FORMAT_ARGB8888:
+		format = DRM_FORMAT_ARGB8888;
+		break;
+	default:
+		ret = -EINVAL;
+		goto out;
+	}
+
+	if (alpha != drm_format_info(format)->has_alpha) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	dma_addr = readl(mxsfb->base + LCDC_AS_NEXT_BUF) - MXSFB_AS_BUF_OFFSET;
+	ret = mxsfb_plane_readout_state(plane, state, plane_state, format,
+					dma_addr);
+
+out:
+	mxsfb_hw_put(mxsfb);
+	return ret;
+}
+
 static bool mxsfb_format_mod_supported(struct drm_plane *plane,
 				       uint32_t format,
 				       uint64_t modifier)
@@ -681,7 +995,19 @@ static const struct drm_plane_helper_funcs mxsfb_plane_overlay_helper_funcs = {
 	.atomic_disable = mxsfb_plane_overlay_atomic_disable,
 };
 
-static const struct drm_plane_funcs mxsfb_plane_funcs = {
+static const struct drm_plane_funcs mxsfb_plane_primary_funcs = {
+	.format_mod_supported	= mxsfb_format_mod_supported,
+	.update_plane		= drm_atomic_helper_update_plane,
+	.disable_plane		= drm_atomic_helper_disable_plane,
+	.destroy		= drm_plane_cleanup,
+	.atomic_create_state = drm_atomic_helper_plane_create_state,
+	.atomic_duplicate_state	= drm_atomic_helper_plane_duplicate_state,
+	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
+	.atomic_sro_readout_state = mxsfb_plane_primary_readout_state,
+	.atomic_sro_compare_state = drm_atomic_helper_plane_compare_state,
+};
+
+static const struct drm_plane_funcs mxsfb_plane_overlay_funcs = {
 	.format_mod_supported	= mxsfb_format_mod_supported,
 	.update_plane		= drm_atomic_helper_update_plane,
 	.disable_plane		= drm_atomic_helper_disable_plane,
@@ -689,6 +1015,8 @@ static const struct drm_plane_funcs mxsfb_plane_funcs = {
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
 	.atomic_duplicate_state	= drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
+	.atomic_sro_readout_state = mxsfb_plane_overlay_readout_state,
+	.atomic_sro_compare_state = drm_atomic_helper_plane_compare_state,
 };
 
 static const uint32_t mxsfb_primary_plane_formats[] = {
@@ -724,7 +1052,7 @@ int mxsfb_kms_init(struct mxsfb_drm_private *mxsfb)
 	drm_plane_helper_add(&mxsfb->planes.primary,
 			     &mxsfb_plane_primary_helper_funcs);
 	ret = drm_universal_plane_init(mxsfb->drm, &mxsfb->planes.primary, 1,
-				       &mxsfb_plane_funcs,
+				       &mxsfb_plane_primary_funcs,
 				       mxsfb_primary_plane_formats,
 				       ARRAY_SIZE(mxsfb_primary_plane_formats),
 				       mxsfb_modifiers, DRM_PLANE_TYPE_PRIMARY,
@@ -737,7 +1065,7 @@ int mxsfb_kms_init(struct mxsfb_drm_private *mxsfb)
 				     &mxsfb_plane_overlay_helper_funcs);
 		ret = drm_universal_plane_init(mxsfb->drm,
 					       &mxsfb->planes.overlay, 1,
-					       &mxsfb_plane_funcs,
+					       &mxsfb_plane_overlay_funcs,
 					       mxsfb_overlay_plane_formats,
 					       ARRAY_SIZE(mxsfb_overlay_plane_formats),
 					       mxsfb_modifiers, DRM_PLANE_TYPE_OVERLAY,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_regs.h b/drivers/gpu/drm/mxsfb/mxsfb_regs.h
index cf813a1da1d7..cfbd13a64388 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_regs.h
+++ b/drivers/gpu/drm/mxsfb/mxsfb_regs.h
@@ -50,6 +50,7 @@
 #define CTRL_WORD_LENGTH_8		(1 << 8)
 #define CTRL_WORD_LENGTH_18		(2 << 8)
 #define CTRL_WORD_LENGTH_24		(3 << 8)
+#define CTRL_WORD_LENGTH_MASK		(0x3 << 8)
 #define CTRL_MASTER			BIT(5)
 #define CTRL_DF16			BIT(3)
 #define CTRL_DF18			BIT(2)
@@ -115,11 +116,13 @@
 #define AS_CTRL_FORMAT_ARGB1555		(0x8 << 4)
 #define AS_CTRL_FORMAT_RGB888		(0x4 << 4)
 #define AS_CTRL_FORMAT_ARGB8888		(0x0 << 4)
+#define AS_CTRL_FORMAT_MASK		(0xf << 4)
 #define AS_CTRL_ENABLE_COLORKEY		BIT(3)
 #define AS_CTRL_ALPHA_CTRL_ROP		(3 << 1)
 #define AS_CTRL_ALPHA_CTRL_MULTIPLY	(2 << 1)
 #define AS_CTRL_ALPHA_CTRL_OVERRIDE	(1 << 1)
 #define AS_CTRL_ALPHA_CTRL_EMBEDDED	(0 << 1)
+#define AS_CTRL_ALPHA_CTRL_MASK		(3 << 1)
 #define AS_CTRL_AS_ENABLE		BIT(0)
 
 #define MXSFB_MIN_XRES			120
-- 
2.43.0


