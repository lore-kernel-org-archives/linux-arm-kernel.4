Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B5E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=klcx9St0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WmLE4LUW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=; b=klcx9St0gk+U6R
	Zb//tB8nkn1yAr8Ell8RUEgxNnSQa7thdun314u/ZcCOqxDArGhd2Fqe3Kglxf66FvJvfhRfNYopp
	A8LKlT4dlFS5B3ouphIi+fuZVXTKYtVV+IAzu/wQIcWWUGCWcbSQFWnnDeZ5L/9qPat5xs3y4FoCa
	4IprsStt+ApRlsof2djJtNFQyY/ID+Z8mDo644F7xEfkR/KvHiW7MV/2NQyqGm0AQZUEQw9j3R7fW
	ewSp8IdVrdK0v75SFy3JdQADjMecpSeZHYq7ha40SdGYYVGwdxp08m4ix83wSxN7+wvQc2UJzRQ80
	FUzmnukH41bBH3eAnS3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabK7-00000006PIN-2bjp;
	Mon, 07 Dec 2026 16:12:19 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJj-00000006OWC-3uWq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:04 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so23971565e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659913; x=1797264713; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
        b=WmLE4LUWO0PVp1runJVQLFd2iZtpi/I3KRGNDxCgqSHWV+6iHtb1/6O9V6ZZcnkJHN
         uOfzv77bCaNBMDmBbrfoCOa+hAUqxwnrSo1H8nbr+qc5MQ7vwHDB+HkI2fWAHFAbw/sX
         8mzMIZAcsXVtFynDlS/Pe3Z70jo7zb/JNwR4Xe7II9h4ODZeITzfJmxx74MNlre8EW51
         BYamoxYTPdPVpcGfNlydMRX4OCDZbFwW2RekhFx8v27K4dkU1wUB63LjWRVbjY5qKOQ8
         Z8iJPxqJ+TLRCFqSSZMGV2m3COQFa26Kq6HPBXA++sBYGL2OZ5Zi039SGPbHtxuX0eiC
         HuOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659913; x=1797264713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
        b=x6eJMHWN/pDgtaFzzEncNDsgvQlHGcUUA1hHgM1LvEGmROmtfK2S+Bl5NSc7r+XxkW
         XUHcjTQRug+l28QX80VYOtyDTIJH2dHhsXWB6Y09j9spvlf64nw7aXtPf7Hw9Y+/YDQj
         3cG00VbbVBBrkwDLsJy7h8tise/OUKyPQvTm4pmYbib5RTu6oog9MtNGmZ9WX0mWu/mr
         yEmQ/KYPcvq3XkXoSF1T+qDm5PyBH+WjguaBh8ZQ3dEnsTmtguDNajqWgsgT+Wtt8ILx
         cb6aLGuUw+Usx5BILm5ocoVL+VTgUDl2r13eWj9oD79PO3yLf210cWWION6SSTwBBUOg
         mUSw==
X-Forwarded-Encrypted: i=1; AL+hErEMrGNtiIVXsxyOt5I32rrQaSNR+x/mwIIQ0oNIiAULZf/FQehPGtUK14bJEPd2h+DdlEFo+LmGixQKkdiS/28r@lists.infradead.org
X-Gm-Message-State: APuU4Z+WFyx5VMsBdzeG1Eo+wtUSH7F+9uAzX5708Bt74XRnq9/dpF9B
	piH2hbZkgzYk5JS4T0McvI5LcmqTxgSKXqziRJ6d+22lLbctCJRqN52TZfFY2UJgIQ4=
X-Gm-Gg: AZFdTZdqHcA+k8V2I+7TXbuN5q/Vxn1ARuAF5T8nUieNUxZrh/0WIbu5tNJHxY1GdnC
	72EObx54uu+MOCroZXvsQ2CntAFSP6NkL3GOAehixAs8jGHUrubuTl0aE/H1SmAef013tgjWVpb
	u8TTUJOJ5j3eVGBsrG5/Zb9jiWj/4Ln+d2UmVI5FcXdwGbziRrbRZw6xRARmb6Js84VLEaHoxbn
	0iGPN/z4DvidX8DFTPElI+z04Ha9WPXwjFmOwzFWwemCBccSFjlfdADVLlTgqzTCKL7oM6fNRau
	vUhbFz+9XcBYYOD9aEUaEgfbcIzypk5ZRoc9sQHogWNRM9ZY3gKHfDWDxOqFze5BlTKvvIB38fJ
	lrfUIyc/YdHzh7Zq24p5xFSJ7Ni4T5YNgvRq1Zq0+HkXFeSCXTfW3gnD+9etSCNDEb13K8UuuXk
	bv/PMjiofQTOLVBA8cqdYKqUQJoj3PH9ouAqJwQHEH3FwNPGR9VUpG1naFrer76GYx2cVYPfqz1
	FncrVvD+Ssc8AwjV9PjnJR25UN/JDbks7OHJri7MtpEftMiwI1ScggzPyMFBulpB+0z4m36B8Yv
	3DGVYnTYV5x/h4/bj/l/M5c1TIq1Z5ITkSkQCmzbw3SNPrcL9Ew=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr97622675e9.24.1796659913415;
        Mon, 07 Dec 2026 08:11:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:52 +0100
Subject: [PATCH v5 08/11] drm/meson: publish pending plane updates with the
 flip event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=11492;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WRgUe76p2e213P+1rYAD8l1LsHDKcHLRGnKNHhmlB4g=;
 b=jcOU4/XYAMcopNWK5579UW0JE8JB4nMqqt4ZBJOTMtFus2v1ZvJh1vmqIMtpA1DkpxlZ8Cdxf
 jfNHHgz8DtQCd4WNauKg96U2xWgSNpwi1JVLrx8Vo8MruWNC4Olmv05
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081156_116296_A5025F1F 
X-CRM114-Status: GOOD (  22.13  )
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

A vblank between atomic_begin and atomic_flush can send the flip event
while the hardware is still scanning out the old framebuffer.

Queue the event with the plane updates in atomic_flush and send it
after the IRQ programs OSD and VD1. Wait for flip completion before
reusing the register cache or releasing the old framebuffer. On CVBS
disable, stop ENCI before completing the pending flip.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c         | 70 +++++++++++++++++-------------
 drivers/gpu/drm/meson/meson_drv.c          | 47 +++++++++++++++++++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c |  3 ++
 drivers/gpu/drm/meson/meson_overlay.c      |  5 ++-
 drivers/gpu/drm/meson/meson_plane.c        |  1 +
 5 files changed, 93 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..b92fed015c39 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -52,7 +52,7 @@ static int meson_crtc_enable_vblank(struct drm_crtc *crtc)
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	meson_crtc->vsync_disabled = false;
+	WRITE_ONCE(meson_crtc->vsync_disabled, false);
 	meson_venc_enable_vsync(priv);
 
 	return 0;
@@ -64,7 +64,7 @@ static void meson_crtc_disable_vblank(struct drm_crtc *crtc)
 	struct meson_drm *priv = meson_crtc->priv;
 
 	if (!meson_crtc->vsync_forced) {
-		meson_crtc->vsync_disabled = true;
+		WRITE_ONCE(meson_crtc->vsync_disabled, true);
 		meson_venc_disable_vsync(priv);
 	}
 }
@@ -163,6 +163,18 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
 }
 
+static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
+{
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+
+	if (!meson_crtc->event)
+		return;
+
+	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
+	drm_crtc_vblank_put(crtc);
+	meson_crtc->event = NULL;
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
+	meson_crtc_send_pending_event(crtc);
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
@@ -224,44 +238,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 }
 
-static void meson_crtc_atomic_begin(struct drm_crtc *crtc,
+static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
 	unsigned long flags;
 
-	if (crtc->state->event) {
+	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
-		spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	priv->viu.vd1_commit = priv->viu.vd1_enabled;
+	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
-		spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 		crtc->state->event = NULL;
 	}
-}
-
-static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-{
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].commit = true;
-	priv->viu.vd1_commit = true;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_crtc_atomic_enable,
 	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
 	.atomic_disable	= meson_g12a_crtc_atomic_disable,
@@ -340,7 +343,9 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
+	bool vsync_disabled;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
@@ -400,11 +405,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
-
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = false;
 
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
@@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
 		if (meson_crtc->enable_vd1)
 			meson_crtc->enable_vd1(priv);
 
-		priv->viu.vd1_commit = false;
 	}
+	priv->viu.vd1_commit = false;
 
-	if (meson_crtc->vsync_disabled)
+	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
+	/* Complete only the event associated with the updates just applied. */
+	if (!vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
+	}
+
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
+	if (vsync_disabled)
 		return;
 
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	if (meson_crtc->event) {
-		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
+	if (event) {
+		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
-		meson_crtc->event = NULL;
 	}
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 9a766993c201..0f1552cd1875 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -17,6 +17,7 @@
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/clients/drm_client_setup.h>
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_file *file,
 	return ERR_PTR(ret);
 }
 
+static int meson_atomic_commit(struct drm_device *dev,
+			       struct drm_atomic_commit *state, bool nonblock)
+{
+	struct drm_crtc_state *old, *new;
+	struct drm_crtc *crtc;
+	int i, ret;
+
+	/* A running CRTC has one register cache and one pending event. */
+	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
+		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
+		    !old->commit || completion_done(&old->commit->flip_done))
+			continue;
+
+		if (nonblock)
+			return -EBUSY;
+
+		/* Input fences can delay programming the previous flip. */
+		ret = wait_for_completion_interruptible(&old->commit->hw_done);
+		if (ret)
+			return ret;
+
+		ret = drm_crtc_commit_wait(old->commit);
+		if (ret)
+			return ret;
+	}
+
+	return drm_atomic_helper_commit(dev, state, nonblock);
+}
+
 static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.atomic_check        = drm_atomic_helper_check,
-	.atomic_commit       = drm_atomic_helper_commit,
+	.atomic_commit       = meson_atomic_commit,
 	.fb_create           = meson_fb_create,
 };
 
+static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+
+	drm_atomic_helper_commit_modeset_disables(dev, state);
+	drm_atomic_helper_commit_modeset_enables(dev, state);
+	drm_atomic_helper_commit_planes(dev, state, DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
-	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+	.atomic_commit_tail = meson_atomic_commit_tail,
 };
 
 static irqreturn_t meson_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index cdb84d2283f8..f5de3d5c2dfb 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -204,6 +204,9 @@ static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
 		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
 		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
 	}
+
+	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
+	priv->venc.current_mode = MESON_VENC_MODE_NONE;
 }
 
 static const struct drm_bridge_funcs meson_encoder_cvbs_bridge_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meson/meson_overlay.c
index bb48cdf846bc..8a13b4ee3332 100644
--- a/drivers/gpu/drm/meson/meson_overlay.c
+++ b/drivers/gpu/drm/meson/meson_overlay.c
@@ -728,10 +728,13 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_overlay *meson_overlay = to_meson_overlay(plane);
 	struct meson_drm *priv = meson_overlay->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.vd1_enabled = false;
+	priv->viu.vd1_commit = false;
 
 	/* Disable VD1 */
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -742,7 +745,7 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 	} else
 		writel_bits_relaxed(VPP_VD1_POSTBLEND | VPP_VD1_PREBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_plane_helper_funcs meson_overlay_helper_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index ffefe5ee1ecf..a45255e6567d 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -432,6 +432,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1


