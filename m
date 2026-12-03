Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425E3606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YnDX1PUw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ahps8TWn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MMqA5yOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=; b=YnDX1PUwUSl4Eg
	bOoCZH6/u3dNXDaUcxm2H6IQivalQWSW5wXIb9hNcOJfKKjUX2P1Z/Kj8HKkeLFKygIXP69azUUW/
	hPZnPTNku7tkLAL4qsiemRJeIa+B86Y173OktG5mWeirzYSEgvE8UtLYdJvHvllfPic5IQlDNxJnO
	jV8B9DSbPT7rlZgCptZcnGUP8NclUWqHCf6v+u7yZHg1HRq5SCU/GY7KuB789QnDIDap7UjvZD+/k
	Y/iHW1GEkRMRcGL797+ROmOSQAgamkTpzchpX0zPzrQT2fJ6F1N8HdkmM9N8V4k8t1w7NV2GYNuE/
	252Rmpgou8fQw41PZ81w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxH-0000000FsqN-0p1M;
	Thu, 03 Dec 2026 19:58:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCx0-0000000FsXK-4BFJ
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:58:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=; b=Ahps8TWnyg9kPTuyaEpL8gFM2N
	vhM4g1CXPDaLmGz5AJl6Q3HGT4JMTRHl9h5oBskjk9xC2eZDXiDRL/sB9nvUNss7i29ElQfZycenY
	yIPs7uGdDvUMB73ep9rynVB2SUQN5V1A2EvVgRwiK6mv5F5qTuAi5NGTgxm6nW8NDZ2ON5rvXi+6t
	1rin3z6ojWja+CA939thPa/nqm3nWGdqJ7N7nArabUBko6MT0dmj5hPf6WC0vCjSv/nAlPz011RxC
	m9bZX+IcBVONxmnmqhQGTA7qmQ/Ll6TXnMqOBFrmqjfz82KiY8UeqBrGo6yO5irmQoFh3w75FuGJl
	uf/a248g==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwx-0000000DdwP-2EAg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:41 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1456775e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327918; x=1796932718; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=;
        b=MMqA5yOIw7+REiNwZKDbEtDsMUF6IlVAfMDoqpHH+Cmwk8ktY5K0G4B6du5luGZrJR
         EhKc1jURjtvGoh2q9a6hNgthF/XKNpmWuYu8Bh6Wa/2kh+1S3EjPtXqB3XkYbHMFhrZr
         PhqFseTi5XUeY119RSc9hgy7Uo3SNprr4HGbdy7p+u+CVXGKIrr1ybWSdzRwhY3C9WE+
         B+o9Nl7zTLnXRXPBDHtxtLZjHR5pXuOFNk8dHCGoiO4+/Y7jd/1aC+4jqw2g6C5l4TZZ
         Em2aOqGHyCq6hcGzsO/dZ63Vv13tkbsi32dg5wjJalbJeCT68mIo9MLS59BJvUFI6sZT
         fdCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327918; x=1796932718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=;
        b=NUDsf6pQrGWt4a7PK7xa1+ReFd15gHorNEQvQgZmWCLkLdcKW2InyDkHUY5nUjFw3A
         DyqAmbHCNLmrztyKdzPCEJt+tM1oigvBBxkIREomeI0Uo9HhQFPF1uoc8+i/613a3JnY
         FxiXDaDI/VLM/ZyW5diha31MgByKI+t3i28xgKc9cuctYyGVTjboD7V/rttyYnTyZxpm
         RrF3mEEYGL+W0O3/2X9XRQqgarB7lDlYBJSd1Nb+BZ3s6E20dTmoEz9x1CyY3bH1aP3/
         RVOnqVhBRAQtC4R02QcLKqKUHlnMJV8uS5TQrcJ9p6xGNynh7ewQcI6U7+LuKHxkFy1t
         TTxA==
X-Forwarded-Encrypted: i=1; AL+hErGfnPirLjPsZQFBYzqZQH+8ierlgoG0U9BAwY1Q35i/G9fdRKMPNCb7lBb5ZXrxWgpofySToxdn5fEvx6razXax@lists.infradead.org
X-Gm-Message-State: APuU4Z+5t0oPVwBZ3ZGWkR5srLW3DrItsq38+YeeiSmv8IqOJjmOa3Rp
	Tv1I7ZOoN5U90BIHvWsqgYMzJMvXvSOw3d50MF+cgZU1d73+AJA3yFxCBcHp9d1weqg=
X-Gm-Gg: AZFdTZfUOhb8TjOX7f2boZj+YMlQf5dh08+x4RxCA4Vjn2nXno+Hl+oSQtjmghYpz+k
	bWkv05vTtfXeBXa7taFjjUIhxEAkTbndl6xi0cOoKk1qv7kYQ3g0RtqDaMCl1digKATWWwlBY+Z
	0aRDeapncSvnPlYZNcODa4epJT8c5kHrn5yB83F3WTMa6q7DInqpWooDNs0v8Z6wBhSlDEabiEl
	yrgAU3KiFgxR+jxgRaDyL5ZMcu3p+MmbPPEqHmrmlRH2ZmN6F10YtVZqaZSD7DKEk/j0Md6XY99
	CqeOPcDM2L+3Z/5vVlgdsdFW5nnV3QXxRG3Yo73x9Bs1bsP2H/vtctaoDZf6RmOzH3W8+Ispm+2
	t9Dkx8MSPZ8nGfYA9H1cgFURzRBoXUX+je8OiGAOu+pAx++WVL7tVP3riH3OMSrXuUcpkpyPLEu
	ZW6jCiWWPL6joLbki/PJV7awT0/LBQ7RaKE/AqXnJtNlvZ3AEJZxK1h0mklMQo0PW9rHgZxLMX1
	ZTFHEHQx6aS3nI/9/ZMhOckUZVlv60WJB3Pji/SS4X4cLfo0Q0bG6mbdt4i8oWCpvxIdMxPvHVj
	Ab9+yiyQ3mVqeKS6aJdRRZqQo7wKSUAzDNhY5WYMgHNEnS+XdNI=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr1034784855e9.30.1796327917758;
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:54 +0100
Subject: [PATCH v3 6/9] drm/meson: select RGB plane registers by OSD index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-6-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=6734;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=aVIV9KKk0P7NvuN+zCFtGRSQVn1106A5CxrAbK+3k38=;
 b=mxWx/Gn0ZNSawY/sOSzx8aq1jrNLz2Y5UQcxamlUYuRYe+YgivTtFB20lOHfRpZlvtbbYrbfy
 wzp1ZXJWSjbBmg6cChfux71gxgY7w1z5ojdGtQnWWcqe10umXuknJRn
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_195839_539572_3AC9B660 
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
index 4158f2b33ed6..8b5ad1598457 100644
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
index f52eefdd19cc..79b86d5338d8 100644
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
@@ -424,7 +423,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -537,7 +536,14 @@ static const uint64_t format_modifiers_default[] = {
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
@@ -550,6 +556,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -571,7 +578,7 @@ int meson_plane_create(struct meson_drm *priv)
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


