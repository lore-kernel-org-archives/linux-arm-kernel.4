Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E39606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ui4fHEnU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Q5+c09Mv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IrnFRrpgzI0GfIRotnKdEL1UO1458JZebx7CRy9Mprs=; b=ui4fHEnUZjbCz5
	zwn2L+xUFJV/lNdHCjHVRZAAvbLBRORB+qfXT8jtzac0rZtM3iov5lKIawqgb8CJua56ICr6r3Zbp
	dM8IcsreA8QNGznIfiCi59fdwLxB80cDA7tYpBsQyW7n6zgcrC9ENMqE+qzdY4juiVOpW/6KSAifG
	hChdhwLKNhnQUTCZguivKQcvmcYhpBU2Qt//Uv4yuLg26XXskN+uhGmKO2L5KN6r6uSk7m8mP3nrK
	siP/ZSoV60CAKTEv9XCv2W4gBIoiaxqFM3N1x4kbPhFZIxWkrzDtdXryu1vLRnpQiWEuPdsy2+zsh
	0LgGfoQ0NoN8K5oT6/yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68x-0000000BR93-1nj8;
	Tue, 22 Dec 2026 20:07:31 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68E-0000000BQZN-3Fmd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:48 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso723382f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970005; x=1798574805; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IrnFRrpgzI0GfIRotnKdEL1UO1458JZebx7CRy9Mprs=;
        b=Q5+c09MvpPs/S6NyhAhVaJ1fBdkLWkpHwp9hsKtK4tunPUhdJt/O4tKV55GwW44CVu
         5WT/kjPQuKI/npkv6nsGo533/C8zr7XlmD0NAjhZpU7EU/0NolUwjsUcTDuLwx5BsS6L
         NOm+AwRaoi/ARIxxn94hYD5jeYaC8wCVnOsg2g4Sp4VYvtsJoBbQcsTpV7+HVomqE7IG
         G8M49rbxMeIFJQBm6lC23Lm4jvkp/NmLaBSLc1w+GQ7EG3tB4t6iAx8x8/wAaEXElRk0
         omXp/gbADO8g6FmGJxSukddysTsF8OsTS9ocF9bFcJQVrFlv7kwq2lzIrEenVtDT3J40
         4teQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970005; x=1798574805;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IrnFRrpgzI0GfIRotnKdEL1UO1458JZebx7CRy9Mprs=;
        b=YyK2/AOpioI7l5vfjD6YeqfPIUSxT7RxPjU1BmR6mxHSVt/P3rVSrNRXsR0PIArQyY
         HJOMntvSNH6o9aZZkXz/s/06j5wIrICTmwGvpAAa8sFD1HGxpMFEqqw7uqC9i6Dk1M99
         c5pDxuj1yovSvGkiXma0bIAtxU4XTXwsMyOrAwm9g/3Jg6RXFWjRewljVILeCT6n5EES
         fC9i4fJDcZ+AL0nrEonSbLmw8nMddSJZNGK9U22tW8XksspeqjdHW+gC/IltGfz/8AWe
         ZFz0VAVzGhawuANjD45FQtoMxMMKqffcjKNLfRpHJpTfJpru9igvFIH2IDcleXZ2Oqb8
         lHLg==
X-Forwarded-Encrypted: i=1; AL+hErF5f/+31yBNpwTeew3d+Bfnprf5kujIREk4rQXI1bdU3X7rfAFj71SeA9zQxekmwSA2yfp5qkId2+x1AS2XqqPo@lists.infradead.org
X-Gm-Message-State: AB4q+uFl4JJpnqAG9rPfrGqW/agaqSj3jPS2TY0FertWmh2Y8O02Obw1
	mCBqz8igZQGml+VOxefl3VLKNOToDA8QAKhMMuXbKfSdachhPVWoKt4glZ+/rfUQMfI=
X-Gm-Gg: AZFdTZerSmouoONOHR/CJWKqM7YkLAWnVSX4/yOoGjW8D1fzOmRMdzuELsePEndqe3U
	P6lI9IawKjZHVLMlfZ8T+7Od/Bw1jpnRgaE71ss0fpJkrFaGji/f9R1CzDoLQGISWLUVnipkb2Y
	11//Knb1bhu0jib+3UhBzJg39tEhNbqpKXN7SMrxFw8f7kQ6dXIZcU0HcAlzD0aVtbJ8dRp6oaa
	MaaX2kxQ4yNyoO8AT2SSRhlZXNMo04Jgx/qDFMEpFgSfVVXzaYlI/tgreLiJOpsn00iBrOYZhsA
	zBvH7Eabx3E6NcVIiuXnctDlCLSnz/2qV9OetfVawPJisBmCSkI09wAROeaLceRsu5IeJkPB54z
	9GnlSIvNGh1NHUZunoXMymV9dQIDy7GWOv7HCl3ZcoZmXZ37M706PjPcV6WgDZ74+TtC9z81XXO
	5IBesLvkvkTba7aCRwjB7fOQ6dkQcSTOBXe9WE6beUVL+MXMHBEwBHfJfXYvpSE7Xp2WwTXHaAU
	5wyQ5C4+iHtZJsJPGbyZfoyS8sWsa306ZidV03s2EFmqbdzq+kXKHXKaSUOEtGDfZWzT+V4e/SB
	nJMqNT3gXmS6XkZ1Ad4DcsSTaDJD7jWYP6WvgZuN6WxOpWEbUyo0lzXNbYQsP1FO6HjYCZ93Mw=
	=
X-Received: by 2002:a05:6000:d83:b0:4ef:d9c8:f795 with SMTP id ffacd0b85a97d-4f00def0ceemr5010914f8f.33.1797970004732;
        Tue, 22 Dec 2026 12:06:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:51 +0100
Subject: [PATCH 7/8] drm/meson: serialize commit programming with IRQ
 removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-7-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=11677;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ojfFtCReaMWwE01I9taQUH1fGTSUqyhk6rt9c9bs1mI=;
 b=4OaviE6Or6XL+E6w0XcVQktKyLBXABQE+bfvC2JYc6Qhr/xlIMByapZ5KTw7TdisP5kXzYqtc
 9nRpjAV2K6OB5x95w7L9esH5PZ6h6IWwiczOXt7YTOQMYkdtUOvKnfq
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120646_950967_C548FFAF 
X-CRM114-Status: GOOD (  22.02  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An input fence can delay a commit past unbind. If atomic shutdown
fails, the commit can then program the VPU after the IRQ is gone.

Serialize the commit tail with IRQ removal. Reject new commits with
-ENODEV and complete delayed ones without touching the hardware.

Drain and free the IRQ on shutdown as well as unbind. If scanout is
still active, stop it before completing the pending flip. Use a devm
action to cover the direct probe path without components too.

Share the postblend shutdown code with the CRTC disable path. G12A
still skips the VPP_MISC write, so it can use the same disable hook.
Use the same helper to send the CRTC state event on disable and when
a delayed commit finds the IRQ gone.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 131 ++++++++++++++++++++++++++++---------
 drivers/gpu/drm/meson/meson_crtc.h |   5 ++
 drivers/gpu/drm/meson/meson_drv.c  |  46 +++++++------
 3 files changed, 126 insertions(+), 56 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6cd0b9eed6c8..6f2d93332273 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -37,12 +37,16 @@
 struct meson_crtc {
 	struct drm_crtc base;
 	struct drm_pending_vblank_event *event;
+	/* Serialize commit programming with IRQ removal. */
+	struct mutex hw_lock;
 	struct meson_drm *priv;
 	void (*enable_osd1)(struct meson_drm *priv);
 	void (*enable_vd1)(struct meson_drm *priv);
 	void (*enable_osd1_afbc)(struct meson_drm *priv);
 	void (*disable_osd1_afbc)(struct meson_drm *priv);
 	unsigned int viu_offset;
+	bool hw_active;
+	bool irq_removed;
 	bool vsync_forced;
 	bool vsync_disabled;
 };
@@ -225,6 +229,54 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
+static void meson_crtc_send_state_event(struct drm_crtc_state *state)
+{
+	struct drm_crtc *crtc = state->crtc;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	if (state->event) {
+		drm_crtc_send_vblank_event(crtc, state->event);
+		state->event = NULL;
+	}
+	spin_unlock_irq(&crtc->dev->event_lock);
+}
+
+void meson_crtc_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+	struct drm_crtc_state *new;
+	struct drm_crtc *crtc;
+	int i;
+
+	/* Meson has one CRTC. A fence can delay this commit past removal. */
+	for_each_new_crtc_in_state(state, crtc, new, i) {
+		struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+
+		mutex_lock(&meson_crtc->hw_lock);
+		if (meson_crtc->irq_removed) {
+			meson_crtc_send_state_event(new);
+		} else {
+			drm_atomic_helper_commit_modeset_disables(dev, state);
+			drm_atomic_helper_commit_modeset_enables(dev, state);
+			drm_atomic_helper_commit_planes(dev, state,
+							DRM_PLANE_COMMIT_ACTIVE_ONLY |
+							DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET);
+			meson_crtc->hw_active = new->active;
+		}
+		mutex_unlock(&meson_crtc->hw_lock);
+	}
+
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
+bool meson_crtc_is_removed(struct drm_crtc *crtc)
+{
+	return READ_ONCE(to_meson_crtc(crtc)->irq_removed);
+}
+
 static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
@@ -296,29 +348,52 @@ static void meson_crtc_stop_vsync(struct drm_crtc *crtc)
 	}
 }
 
-static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
-					   struct drm_atomic_commit *state)
+static void meson_crtc_disable_postblend(struct meson_drm *priv)
 {
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	DRM_DEBUG_DRIVER("\n");
-
-	meson_crtc_stop_vsync(crtc);
-	meson_crtc_reset_planes(crtc, state);
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_crtc_send_pending_event(crtc);
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+		return;
 
-	if (crtc->state->event && !crtc->state->active) {
-		spin_lock_irq(&crtc->dev->event_lock);
-		drm_crtc_send_vblank_event(crtc, crtc->state->event);
-		spin_unlock_irq(&crtc->dev->event_lock);
+	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
+			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
+			    priv->io_base + _REG(VPP_MISC));
+}
 
-		crtc->state->event = NULL;
+void meson_crtc_free_irq(void *data)
+{
+	struct meson_drm *priv = data;
+	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	void __iomem *vd = priv->io_base + meson_crtc->viu_offset;
+
+	mutex_lock(&meson_crtc->hw_lock);
+	WRITE_ONCE(meson_crtc->irq_removed, true);
+	if (meson_crtc->hw_active)
+		meson_crtc_stop_vsync(priv->crtc);
+	free_irq(priv->vsync_irq, priv->drm);
+
+	/* Atomic shutdown may have failed before disabling the planes. */
+	if (meson_crtc->hw_active) {
+		meson_venc_init(priv);
+		if (priv->afbcd.ops) {
+			priv->afbcd.ops->reset(priv);
+			priv->afbcd.ops->disable(priv);
+		}
+		priv->viu.osd[0].enabled = false;
+		meson_crtc_flush_osd(priv, 0);
+		if (priv->osd2_plane) {
+			priv->viu.osd[1].enabled = false;
+			meson_crtc_flush_osd(priv, 1);
+		}
+		writel_relaxed(0, priv->io_base + _REG(AFBC_ENABLE));
+		writel_relaxed(0, vd + _REG(VD1_IF0_GEN_REG));
+		writel_relaxed(0, vd + _REG(VD2_IF0_GEN_REG));
+		meson_crtc_disable_postblend(priv);
+		readl(vd + _REG(VD2_IF0_GEN_REG));
 	}
+
+	spin_lock_irq(&priv->drm->event_lock);
+	meson_crtc_send_pending_event(priv->crtc);
+	spin_unlock_irq(&priv->drm->event_lock);
+	mutex_unlock(&meson_crtc->hw_lock);
 }
 
 static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -335,20 +410,12 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
-	/* Disable VPP Postblend */
-	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
-			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
-			    priv->io_base + _REG(VPP_MISC));
+	meson_crtc_disable_postblend(priv);
 	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
-	if (crtc->state->event && !crtc->state->active) {
-		spin_lock_irq(&crtc->dev->event_lock);
-		drm_crtc_send_vblank_event(crtc, crtc->state->event);
-		spin_unlock_irq(&crtc->dev->event_lock);
-
-		crtc->state->event = NULL;
-	}
+	if (!crtc->state->active)
+		meson_crtc_send_state_event(crtc->state);
 }
 
 static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
@@ -394,7 +461,7 @@ static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
-	.atomic_disable	= meson_g12a_crtc_atomic_disable,
+	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static void meson_crtc_enable_osd1(struct meson_drm *priv)
@@ -840,7 +907,7 @@ int meson_crtc_alloc(struct meson_drm *priv)
 	meson_crtc->priv = priv;
 	priv->crtc = &meson_crtc->base;
 
-	return 0;
+	return drmm_mutex_init(priv->drm, &meson_crtc->hw_lock);
 }
 
 int meson_crtc_create(struct meson_drm *priv)
diff --git a/drivers/gpu/drm/meson/meson_crtc.h b/drivers/gpu/drm/meson/meson_crtc.h
index 4ae35690d446..2a8af8bab437 100644
--- a/drivers/gpu/drm/meson/meson_crtc.h
+++ b/drivers/gpu/drm/meson/meson_crtc.h
@@ -13,9 +13,14 @@
 
 #include "meson_drv.h"
 
+struct drm_atomic_commit;
+
 int meson_crtc_alloc(struct meson_drm *priv);
 int meson_crtc_create(struct meson_drm *priv);
 
+void meson_crtc_commit_tail(struct drm_atomic_commit *state);
 void meson_crtc_irq(struct meson_drm *priv);
+bool meson_crtc_is_removed(struct drm_crtc *crtc);
+void meson_crtc_free_irq(void *data);
 
 #endif /* __MESON_CRTC_H */
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index dbf5c75b5168..620c47ed18bb 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -119,6 +119,9 @@ static int meson_atomic_commit(struct drm_device *dev,
 
 	/* A running CRTC has one register cache and one pending event. */
 	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
+		if (meson_crtc_is_removed(crtc))
+			return -ENODEV;
+
 		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
 		    !old->commit || completion_done(&old->commit->flip_done))
 			continue;
@@ -145,23 +148,8 @@ static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.fb_create           = meson_fb_create,
 };
 
-static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
-{
-	struct drm_device *dev = state->dev;
-
-	drm_atomic_helper_commit_modeset_disables(dev, state);
-	drm_atomic_helper_commit_modeset_enables(dev, state);
-	drm_atomic_helper_commit_planes(dev, state,
-					DRM_PLANE_COMMIT_ACTIVE_ONLY |
-					DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET);
-	drm_atomic_helper_fake_vblank(state);
-	drm_atomic_helper_commit_hw_done(state);
-	drm_atomic_helper_wait_for_flip_done(dev, state);
-	drm_atomic_helper_cleanup_planes(dev, state);
-}
-
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
-	.atomic_commit_tail = meson_atomic_commit_tail,
+	.atomic_commit_tail = meson_crtc_commit_tail,
 };
 
 static irqreturn_t meson_irq(int irq, void *arg)
@@ -455,6 +443,10 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto exit_afbcd;
 
+	ret = devm_add_action_or_reset(dev, meson_crtc_free_irq, priv);
+	if (ret)
+		goto exit_afbcd;
+
 	ret = drm_mode_config_create_initial_state(drm);
 	if (ret)
 		goto uninstall_irq;
@@ -471,7 +463,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	return 0;
 
 uninstall_irq:
-	free_irq(priv->vsync_irq, drm);
+	devm_release_action(dev, meson_crtc_free_irq, priv);
 exit_afbcd:
 	if (priv->afbcd.ops)
 		priv->afbcd.ops->exit(priv);
@@ -507,6 +499,16 @@ static int meson_drv_bind(struct device *dev)
 /* Serialize shutdown with component unbind until drvdata is cleared. */
 static DEFINE_MUTEX(meson_shutdown_lock);
 
+static void meson_drv_stop(struct meson_drm *priv)
+{
+	if (meson_crtc_is_removed(priv->crtc))
+		return;
+
+	drm_kms_helper_poll_fini(priv->drm);
+	drm_atomic_helper_shutdown(priv->drm);
+	devm_release_action(priv->dev, meson_crtc_free_irq, priv);
+}
+
 static void meson_drv_unbind(struct device *dev)
 {
 	struct meson_drm *priv = dev_get_drvdata(dev);
@@ -514,9 +516,7 @@ static void meson_drv_unbind(struct device *dev)
 
 	mutex_lock(&meson_shutdown_lock);
 	drm_dev_unregister(drm);
-	drm_kms_helper_poll_fini(drm);
-	drm_atomic_helper_shutdown(drm);
-	free_irq(priv->vsync_irq, drm);
+	meson_drv_stop(priv);
 	dev_set_drvdata(dev, NULL);
 	mutex_unlock(&meson_shutdown_lock);
 
@@ -579,10 +579,8 @@ static void meson_drv_shutdown(struct platform_device *pdev)
 
 	mutex_lock(&meson_shutdown_lock);
 	priv = platform_get_drvdata(pdev);
-	if (priv) {
-		drm_kms_helper_poll_fini(priv->drm);
-		drm_atomic_helper_shutdown(priv->drm);
-	}
+	if (priv)
+		meson_drv_stop(priv);
 	mutex_unlock(&meson_shutdown_lock);
 }
 

-- 
2.34.1


