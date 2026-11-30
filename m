Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8F1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3+MwQic;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nJKBII4x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FtNtE5Kf7PXWIuxI6Y8+c5V7ZFWDFFZ43HBpkljhwKU=; b=E3+MwQiceE064w
	FzrNz3m3wUClwyRI05B80eZ3OLAQ/4FjbpAoBzyKjMX05Njl4ObiZ806Df++SEqNAcZa4+Gao/tvX
	JlmS9uBSryVdmMqMfdqymXviqiZIqDU+WnG2pNEUHRqcmVd+rD/1hb0KQek1jAd+4dnZfY6pgU9My
	8P5NDQAv9xCzrQsBnIhmuWDejWmM3J0Yjvsdp0NQsu+gaKTwz3P6go7y2CnP6ev6gNUGqqs2dmKih
	lU8f3wFoGwLMviHcIOjNXn+5eBpur5qXaQK5iR/Ytyoh3l7AQ+N78Fh+TUOCV7pG7Q7YAMy1h03n6
	evySLMHFWMuO+jdTCeTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Pv-00000005wC3-0arO;
	Mon, 30 Nov 2026 22:00:11 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Oi-00000005vNK-0tkA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:59:02 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6577940f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075934; x=1796680734; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtNtE5Kf7PXWIuxI6Y8+c5V7ZFWDFFZ43HBpkljhwKU=;
        b=nJKBII4xOUHN4bghIULXDCPhArMC2lBr9j8tEOrdVANe3QI03wy1hIVCMqEdcvSRSH
         dosybWnWFw9c77QkEb6AJJ1ruTNNXaSfD/VGXB4JF2DyFnvDGIHgwCVPiZxdH+F31jjE
         VKMFYT7qTGg4Ui3CGUTZq0IKWVKHZhRwzT8464jEyeToc2FRFtsZcMunWc3TJ2KT5Fh6
         /vlGkPb7DtgGWyOJvbCdg2uLmF74MKMR6zk+sZTd8ZFqi4XmDkg3QozKC9xg47ux9/UN
         SRZKWxJjEauY1S2wFtWM6+5Mb2fdYs0wcln0aLSUqaDCJpONgr4JvrObRoonH2uVB0La
         qi0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075934; x=1796680734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtNtE5Kf7PXWIuxI6Y8+c5V7ZFWDFFZ43HBpkljhwKU=;
        b=lcDtFUNuT9IyC5d7JQd8JV0zxgJkYHV9wSPup3nJxxtin3qZLMWlkAADt8O1LqgDAH
         7eL/rPtM2ALcmdzmjVS6zC20JdM+1SM0YvpKxwtLTCUK4mbkOkUgZVdbJs8cz2qA56wk
         49zog2Hj57lSTcl8fOpTVm8hlQ62w7AI3jQTownSlFxt0otf6+YkokyPurmbp/1Mlob+
         w98gPYCU1gMa38Tl05cEnHs7Fc3/ikSMQ52K4JwE4KX8oCbdZ3HuvHkEIoaFKWtVcto0
         ZLBq2i7TbpIbe1C9ScKMKQEVaaPjnmfi7HssGUdOGTk647FfwDaCABFXP++AZJS8sRv5
         lZLg==
X-Forwarded-Encrypted: i=1; AL+hErEKrMV94AuW79CyJL31Ni4hDn2EtRatnPSVFxwT8lpFd2OetPgq4lMvW/Qwzv4B9Ac6kCkm95Rx8qh81MudWsYQ@lists.infradead.org
X-Gm-Message-State: APuU4Z9jQZzBq/7mOo+wTOIz2JDSapCT1D68goryeMYB1usbe6avcmMp
	nsH7+jOEUIqljs0mtzLdTJMoLc0+GDyQOGLSfnv1p/JFrFUuz0tB5pfpHDXM3++OgUE=
X-Gm-Gg: AZFdTZcnZ7eRc45pG7ri6A3k1vNWFDLV+m1ZQCcpR+ubuj7Evb8Zl2QzMAL23sBQxqk
	dkvwSRd/H+xSVM4rTGe7wKqkLp4hH1TOVk2o5LHd5Kz/rhcu7PzeRDHxbmoBxwnwbJjRlgz/Cri
	ySx1SCekHrcYbzZ1U9mqXURvr7OCdCBCNw5Lp03BKT9DY6RJmEwoHzI3rfxoBoqk6r59TX5EV5B
	aOoJoDuwiDNm+UrApK4f3DJ6qSRBjnvtdQl7ZZtZ0ZlHjPqVJaZGigfDBnre0UgWWi9ZCxcESH4
	Qmt57Ub0GhM7VVhd4nkWlnrx3apD6Y98JGUJgTO9iPC1CVx51IYgolQ1+0SBaFrZOg7HgDm+OEg
	uokrfOl5Nqcrt8VDXzUzYZ+LAolJgRwfGnYhCZvYiJZbk26vl9MBIHXpageH6t1abCxT9g7L6wS
	kKIPVY7q/eWvFJ4HDZ6EpOH5PsI0RiO6RL6eqKODa30KzQ89WweIXySBIIC+/DUau0Fshivg5Vu
	vp+LOv0kbncQG5lkscsngc1swKOPGYBVzXw10mKDuRwBCuUyBXbF0Gb+QaYU6rRcWtp1pPxhHFs
	7vpBebFdlPz/P8aYF2AtHWqLhMxvOS+NpUGgzKWkH/dNSpjYWAk=
X-Received: by 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id ffacd0b85a97d-4abb27268e7mr48623982f8f.26.1796075934361;
        Mon, 30 Nov 2026 13:58:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:54 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:55 +0100
Subject: [PATCH 6/8] drm/meson: select RGB plane registers by OSD index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-6-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=8104;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=xTbBMu1SHM0qw2kZJXwrA+IdaqodCmDBIQc0FrTxLtk=;
 b=sV2Kr8SvTlVU62Eq5V2LJpW2mPIl/qz3OHZiqhJxpbs2nZHxHG+wCtxTspXPuYf3TE+x1e2a3
 f66mcQhB9f4A6//hN0cSHRsWJZrIVpNg6LmyfgEFGfuMZ+PnjeZfYuM
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135856_454929_F0B2E2EC 
X-CRM114-Status: GOOD (  20.94  )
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

Pass the OSD index through plane creation and use it to select the scanout
cache, canvas and control registers. Move the common register writes to
meson_crtc_flush_osd() so OSD2 can reuse them.

Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
hardware programming order.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 35 +++++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_drv.c   |  2 +-
 drivers/gpu/drm/meson/meson_plane.c | 37 +++++++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_plane.h |  2 +-
 4 files changed, 46 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 27a10508c56e..55edb8e2e1af 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -145,6 +145,26 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
 	drm_crtc_vblank_on(crtc);
 }
 
+static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
+{
+	struct meson_osd_state *osd = &priv->viu.osd[index];
+	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
+	u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
+	u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
+	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
+	unsigned int i;
+
+	writel_relaxed(osd->ctrl_stat,
+		       priv->io_base + _REG(ctrl_stat));
+	writel_relaxed(osd->ctrl_stat2,
+		       priv->io_base + _REG(ctrl_stat2));
+	for (i = 0; i < 4; i++)
+		writel_relaxed(osd->blk0_cfg[i],
+			       priv->io_base + _REG(blk0_cfg + i));
+
+	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -317,20 +337,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
-		writel_relaxed(priv->viu.osd[0].ctrl_stat,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
-		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
+		meson_crtc_flush_osd(priv, 0);
 
 		if (priv->viu.osd1_afbcd) {
 			if (meson_crtc->enable_osd1_afbc)
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 94d100d8963c..1a3215bf239c 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 			goto exit_afbcd;
 	}
 
-	ret = meson_plane_create(priv);
+	ret = meson_plane_create(priv, 0);
 	if (ret)
 		goto exit_afbcd;
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 1c65aedd3926..dca295841728 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -66,6 +66,7 @@
 struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
+	unsigned int index;
 	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
@@ -251,11 +252,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 									   plane);
 	struct drm_rect dest = drm_plane_state_dest(new_state);
 	struct meson_drm *priv = meson_plane->priv;
-	struct meson_osd_state *osd = &priv->viu.osd[0];
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
-	u8 canvas_id_osd1;
+	unsigned int index = meson_plane->index;
+	struct meson_osd_state *osd = &priv->viu.osd[index];
+	bool afbcd;
 
 	/*
 	 * Update Coordinates
@@ -269,9 +271,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
 	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
 	    fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
-		priv->viu.osd1_afbcd = true;
+		afbcd = true;
 	else
-		priv->viu.osd1_afbcd = false;
+		afbcd = false;
+	priv->viu.osd1_afbcd = afbcd;
 
 	/* Enable OSD and BLK0, set max global alpha */
 	osd->ctrl_stat = OSD_ENABLE |
@@ -279,14 +282,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				   OSD_BLK0_ENABLE;
 
 	osd->ctrl_stat2 = readl(priv->io_base +
-					  _REG(VIU_OSD1_CTRL_STAT2));
-
-	canvas_id_osd1 = priv->canvas_id_osd[0];
+					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
 
 	/* Set up BLK0 to point to the right canvas */
-	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
+	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 			/* This is the internal decoding memory address */
 			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
@@ -310,7 +311,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
 		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
 
-	if (priv->viu.osd1_afbcd &&
+	if (afbcd &&
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
 			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
@@ -385,7 +386,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	osd->height = fb->height;
 	osd->width = fb->width;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		priv->afbcd.modifier = fb->modifier;
 		priv->afbcd.format = fb->format->format;
 
@@ -429,7 +430,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -542,7 +543,14 @@ static const uint64_t format_modifiers_default[] = {
 	DRM_FORMAT_MOD_INVALID,
 };
 
-int meson_plane_create(struct meson_drm *priv)
+/**
+ * meson_plane_create - Register an RGB plane
+ * @priv: Meson DRM device
+ * @index: Zero-based OSD index
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int meson_plane_create(struct meson_drm *priv, unsigned int index)
 {
 	struct meson_plane *meson_plane;
 	struct drm_plane *plane;
@@ -554,6 +562,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -575,7 +584,7 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
 	if (ret) {
 		drm_plane_cleanup(plane);
 		return ret;
diff --git a/drivers/gpu/drm/meson/meson_plane.h b/drivers/gpu/drm/meson/meson_plane.h
index 1460e182cd22..6e891d54bb63 100644
--- a/drivers/gpu/drm/meson/meson_plane.h
+++ b/drivers/gpu/drm/meson/meson_plane.h
@@ -13,6 +13,6 @@
 
 #include "meson_drv.h"
 
-int meson_plane_create(struct meson_drm *priv);
+int meson_plane_create(struct meson_drm *priv, unsigned int index);
 
 #endif /* __MESON_PLANE_H */

-- 
2.34.1


