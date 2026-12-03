Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9201B606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OcJnJSDy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gUwc5+h4;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ksb5cpCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=; b=OcJnJSDyQAKgLa
	5biIgB3UTvrxG9lGIsfaqaJ2CL/7nLWoghu303dZCO6VrMWqd52uw9lKg3QmgcZy6nstAJchcu3Ak
	PHywl1YXcDcznF3C3ZnDbBw3S9i6TsZaA1ycYsYysGRzBm1Sp9fz/uzscHxEEEj58tozQNN1kAgc3
	U1lXBMtumfuOexLwnfIunps9WqB6hgyoFtP/6LU+SBvznfn5sQgpftkmT2DbhinDljayndWv3j1PX
	lS5n0IivEyudkvD1pprIIolEKGE9gQYSnl5EGdVPciDBQIDJAURF1Aczfi4dR9ejYG6VIWCNtlxeP
	JTGMuJUi9gRHHtRlL0ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCO3-0000000Fm5x-1u28;
	Thu, 03 Dec 2026 19:22:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNj-0000000FlbV-1BLG
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=; b=gUwc5+h4HBWpNOtj2dCFFexDH2
	i8MnE0My1YjfHAPf6njnT+1aDDCuCne7Y+mNMGaOLcllngXEzl6omsCbAkKd6NUBx3Wp645J8iRET
	jgc9rHLiPQEQwBSOJah3siUGEi0TkpvLQ2pYVmgQWj1AbPWLfO75fRnmv3x7VytaO+9WZAIClv0qF
	REFXktmfuIJKawHj58l8yoKXjUNRWVGiOflpqw/6dwnKG2EPU/12BdDue+T5gkcWVRCm0dFcNorHN
	JtRbhazUNDzQMREeiYwfSo3osHhOklkcuNZXxo4JUkIK3HYrbSs7zcUerGRoJynCNtYmcLoUWBxHE
	vqfRa8Yw==;
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNc-0000000Dbhl-0yHh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:12 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso123639f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325726; x=1796930526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=;
        b=ksb5cpCg7F3opQKwW+t3+/r1eg24pHQEdyVH9pgbS0xPf8wPMwZ3MJrGOE2uLO/+rv
         vw750VpCrrtcrmhdh52VR+7/Rtwx54yFyxTRenN0qeY9MIOSjUKg2yauyALdXzEj2J2c
         aFF12vitfX12rgGxwzA89oO2317yt8zPWJKsXePKtwuXlJO9fLjaSbrg1DgmCxmzL4fa
         0UFJ2l85nCjkIXys3S9Oq7rRwqJH2oPShY4+Jw/Kztu5FaOdtUi4UprHu3ooggKVwQBs
         +HO+W1adjD3merRczg5omEjKFzWdhDrwkeyFzzIdzoa1pwr9ToO0Iy/qtreEZ/P4VjTJ
         QDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325726; x=1796930526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AckibczxpKy0D+WbjunK5izjBxvJwrNXDbI24xlgrs=;
        b=D0xCtlHPkSMQ2LZIpC32WqEc60+LHdSYWhFToe+EBQfWnfSp2PjEGWQ4Ze5FpOHi3f
         Cy5cGiVUJP9wcNoSr92OUi2F9B3D9vVyJu92o02WFEtRia/0EzSXjeM8ozhOv5znk+54
         q94/+9v6s8J5XlN5sprqW1H4bHvRsbib1oScWvA0NmMj+1pO5aUQw+rwlaXeGbQ96Myw
         1sWo+UWCSTJWdUlKZN6i7py/kMoHG7XbeSfiA1ygco5X4PaPzaXWJZ94v/35/FIW7POr
         1FJB3/8rxVLb7plfZyPVLsXQasOuM4Z9NOaETE1IY+9ywWtA0SW9mMqCg7FRWsXb7zjv
         AUTg==
X-Forwarded-Encrypted: i=1; AL+hErHCaPagxgIlt7pdz5zKKQ43RgAVFDuC8Kk4nmN2X/dPM2g2V4ZX/IzfHiDMU7TB3dEYOjKeUs3cHOEQ0FlEya/K@lists.infradead.org
X-Gm-Message-State: APuU4Z8yGZlcICzURp0UwSxLYAmvOhVLMRHD+0c4CaaKjmhYWxxjKeZp
	h0v65j9Cao5uPY+kccc5/rhJvjZwZrkA0vH8EQQBm4NhiAjfCrtRARAthcXS0sMrTfOzRA/Q3Ln
	eLesO3rE=
X-Gm-Gg: AZFdTZfa/t+93P9UElWaN3VRmdjJOoDtODixWnPGswWUS44eGZq/vs2UHyCgFf/y/tA
	7IaE4tDuVwgYQJPVpJRDlsoyKKg2zd74lZaVnYwXojmXfhHzrH6DR+UecRoacGodrSct13WOUy1
	+JIgZHA7F1+csD2FsF+ZqyQHMdBfAXPAkPitZBOSM1SKH8xPtMB39Fgr1/cNpW7C4NKp7X6WUzT
	npGjpsxDOr/sjLtOz9m879nEzw1eg+EHHrCsQIKPzgZ0Cg3erlpWUOfImJxpbY4AAlEmt7dyD79
	U39FfaZSpdzwRpbUHVFusRDN7CogCnYsTuiFmS9z0ccnvXp5Zk6IhCRdxahoHeJGzwfj0BuK5fa
	FSaeAxALowpPX8aRBNPLrjg1OwOUDVDLkgRjs7+MKvUpYLSN7588XPuCq6Lyf2OL6oa3VXGNMJH
	6rr8HTrRlFHEwS32h370N8aOWmhfwgU5PQbG1p2VZ+4mkDbVHcrJrZBaRTsPL1KhcJcmHLo/L/Z
	o5XszyP+n4cNmsOQ/DVj4NU+EkDjlMLLdaETptwABmPK6i3aCCGAPDdO8p8Hb3TQghuXGDTRPOk
	Wjd5jgchyMYqyV7F7BgX3FYyc1tC2C89MdXltbCWj9HMeyV7vbE=
X-Received: by 2002:a05:6000:470c:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4abb759dd4dmr83365570f8f.48.1796325726527;
        Thu, 03 Dec 2026 11:22:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:06 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:52 +0100
Subject: [PATCH v2 6/9] drm/meson: select RGB plane registers by OSD index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-6-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=6734;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=2Ihmez7Hpuf1HrDIUCbIdoWHAaY8HlHrCSljAiIzqaY=;
 b=3lyLw60PlzZpu1AFMJXY7eOj3RkDJVmSCUGrzxg3HOJMQSQZ/j1uCgeERHf4Rxy+SGTHLJ9Ux
 72bHC9B9qJzBmfz4oht9ORJkEU6F4ydcgOgAOB0A5uHyKCCUjnrftdv
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192209_607352_A895907F 
X-CRM114-Status: GOOD (  20.37  )
X-Spam-Score: -0.2 (/)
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
 drivers/gpu/drm/meson/meson_crtc.c  | 33 +++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_drv.c   |  2 +-
 drivers/gpu/drm/meson/meson_plane.c | 25 ++++++++++++++++---------
 drivers/gpu/drm/meson/meson_plane.h |  2 +-
 4 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 27a10508c56e..71efaa58c183 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -145,6 +145,24 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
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
+	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
+	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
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
@@ -317,20 +335,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 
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
index 1c65aedd3926..4d8580263d36 100644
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
@@ -251,11 +252,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
 
 	/*
 	 * Update Coordinates
@@ -279,12 +280,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				   OSD_BLK0_ENABLE;
 
 	osd->ctrl_stat2 = readl(priv->io_base +
-					  _REG(VIU_OSD1_CTRL_STAT2));
-
-	canvas_id_osd1 = priv->canvas_id_osd[0];
+					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
 
 	/* Set up BLK0 to point to the right canvas */
-	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
+	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
 	if (priv->viu.osd1_afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -429,7 +428,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -542,7 +541,14 @@ static const uint64_t format_modifiers_default[] = {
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
@@ -554,6 +560,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -575,7 +582,7 @@ int meson_plane_create(struct meson_drm *priv)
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


