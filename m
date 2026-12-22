Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9DE606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vlvrJrYd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cwX1k9A2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8sfeznvovWV0UGb5SY3CLewdtB470rPtY+L/KdCLTmE=; b=vlvrJrYdI6gbNy
	GKkPmNCD8ZNA4fXpooR1tBTmMdL/5sZuZEuMiyQrOGMQYlqb3Snptt6Z0AwqgM5jM8oQKiclZ9VFy
	dwshoBt1TBIOt+/L/9B7O2fd3C4aQRZE3s/vBMEVXXgU4974XvY3yHplEaPDZdvYvdnfeBeIIMlft
	N62Ch/JpQ/wAMRi4lljl4mpn5+uROI2mh3wMpdQIvw09+zH//6TWu9m0zbFFiQj5XHY41gyH4JwCB
	AsglJQWxZ9GGEP2IDAwT/bfEghKUy37O98Q7/kmaiHGTN8EKC20qgV5c5VO/xW/q45haGjwH9Ao6F
	tx9a/4R5h8N0McaivoJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68b-0000000BQqU-1Uls;
	Tue, 22 Dec 2026 20:07:09 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68C-0000000BQWL-0psY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:45 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso924007f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970002; x=1798574802; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8sfeznvovWV0UGb5SY3CLewdtB470rPtY+L/KdCLTmE=;
        b=cwX1k9A2kZ1kgiIxs5HEk5pZ1Icjbg0PCvsKEggcRkUIOSReDo+8EXrMJayhHVk3xI
         c+xXpRW+S+FeVS5gMoIWCYG6bokhs7K3CDtYDnHxPW/dvy3KQz7SJtHOVe8YzkN+EKPW
         ULb5O84BIV10CQm4tsZyBAKq0ZbLCU4YuPIboZFUOQRextsTDJ9ycZCDaIAwaborU3dB
         8wVbgEYCVR+8amUpOICMaFFYksti9xs3JFpVFCr1QlU/d3ctuB+OHQf2EMVPQfAGXm3j
         UHeG9JEPWlgUuNkSX/kcVTZngzmKx9M9V3xsJInW4HkPcZ4Gn7NYUs65/Wou640w5PAa
         J+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970002; x=1798574802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sfeznvovWV0UGb5SY3CLewdtB470rPtY+L/KdCLTmE=;
        b=C8omf6zBOgF3heysgnSdy2cJ3j9qaS9Wu3sBlR7AsW8/TnigQfuYrxTGa+SU3CA7BU
         ze16TD73oMJ1jEkrSOJa1z4s4P8kftQFW3RWO9mi1O1mZzB1aNFRDIYeVrZ+sznqiQ7O
         1eCSW7cbXgFYXSq+TBBBvVfjpMqJ246T1E23EiCZ2PL8SpNW88ulTrjJS5XoT9nr9sCs
         ic0NNlRTGMaLPER5ai5w1LB7JMO9WQyEiEZrEE+S0iSBcUB+JzT27OCe8jsPRaY5iSGl
         mXJVyM2pyMBV8cvmWzy8dFcOcOwK2ZeKpR8bE/BNMGF9Qw6X4MSdve/O8F8vsMoiHyeU
         6wGg==
X-Forwarded-Encrypted: i=1; AL+hErGl9MpiaMrnv1qSW1TGEkm4OYlg4ncyMADpw2UnH2rMPpYAcioukWGNCcEglyqwRT/wl6aIviXq7dZR5jqosenn@lists.infradead.org
X-Gm-Message-State: AB4q+uFkJ/iEDp2Xi+h1tvoUojXpo9255s374J+VwudjLlrYE/wigyKm
	xbACMMPFLoO83WHbyEgnzZ3PT9MJmCmhOyyr8xuEFywjpVABzGGFENK4JNRJ1/rKKVx0fJfx3DJ
	TdK+J
X-Gm-Gg: AZFdTZfICIdaM1MHt7g+JFTin76KagK0O5KCWr97qqQWjEUoeDIHStGFz68rKfX9kkL
	2M22Pi0lSZLszyf5IJdSH6cUcLlbHT0odvcrNZonZS5Cxvoq+L4DGhQoVDvaBBT9PahXGjyuioR
	L51sANMgiRLM/Be+Q3PD8v84M55Brk+63NMrmKACaXkQOe37gv80tKRrbNCbvHxGaaP4JnkeDah
	rYUVZYNR33GFUoiRdt4JHktH1cjhHznv3y2xbv3xO166dlgp4S4h05JxsagZ8kynmsmlNNsz9K2
	wRORCNkNYdmSxLzp4BJ9mrNUkONDSeEWqEY1yz07wU32uJ8eC2uQskWTjkJpkYUj1IdhAwD2tap
	sv2Spt3SRCiiW4hcdkrQJZQjj/jb5QPYuwMA0uzT4Ijb2RPPMIFuKo6Cm8jx7uKRv05d5ajSXtb
	mEBmGnlEV5aCPgJHY356inCf6Z6nXtb9B/2Slj/qg6fLBb2Y6BMKuTus5+DW37QjnZmG6MgRsRb
	KUh7y4DUgyGDjFY8VnSRflt5Bfy17Z6Vp5ODIkESYYHTElzq414oCOU2z3i1SqfcbvRV8m2Z4xo
	yyViJrd6aTIOL6ZFh5OqJGRvarBmttBvKkGR66uCf2Vs4VBKg7jrcZSw+6goHafZpEXNhLQQ
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id ffacd0b85a97d-4eff7a21c2amr9809974f8f.5.1797970002211;
        Tue, 22 Dec 2026 12:06:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:41 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:48 +0100
Subject: [PATCH 4/8] drm/meson: stop vsync and planes before completing a
 pending flip
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-4-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=6924;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=90//sFDbXXB8ho3FqJhARSsn8V+Kc8jdfxW4JyCmQrw=;
 b=Vd7516SRfoiJtLUSuH+so+wBOJbTneJZsEfxU/Cz1o9tQDukvvwPzqtL37cCGeBXXTXLZy2pP
 nRFU3xWFG+yBRCrHNLi14yoYW5LtuV+yo1rPshEILBuwR9yMsv9s5DZ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120644_303381_557E4524 
X-CRM114-Status: GOOD (  18.22  )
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

After a flip timeout, the IRQ can take the pending event and drop
event_lock just before a modeset sends the disable event.

Drain the IRQ and disable the planes before sending either event.
The primary plane disable callback removes OSD1 from the blend but
leaves the block enabled. Clear its enable bits before completing
the flip so the encoder can restart without fetching the old buffer.
Skip the second plane disable in drm_atomic_helper_commit_planes().

Ignore a late IRQ before it can program the planes again. AFBC can
keep vsync running with vblank off, so clear vsync_forced and stop VENC
vsync directly. The vblank callback reads this flag outside event_lock.

On G12A, stop and reset RDMA before plane disable rewrites the AFBC
table. Reset alone leaves the trigger armed on VIM3.

Fixes: 031cb26cef49 ("drm/meson: publish pending plane updates with the flip event")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 64 +++++++++++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_drv.c  |  4 ++-
 2 files changed, 49 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 7756bd0c1a02..b13067fce43a 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/interrupt.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/drm_atomic.h>
@@ -64,7 +65,7 @@ static void meson_crtc_disable_vblank(struct drm_crtc *crtc)
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	if (!meson_crtc->vsync_forced) {
+	if (!READ_ONCE(meson_crtc->vsync_forced)) {
 		WRITE_ONCE(meson_crtc->vsync_disabled, true);
 		meson_venc_disable_vsync(priv);
 	}
@@ -252,6 +253,10 @@ static void meson_crtc_reset_planes(struct drm_crtc *crtc, struct drm_atomic_com
 	vd1 = active && priv->viu.vd1_enabled &&
 	       !drm_atomic_get_new_plane_state(state, priv->overlay_plane);
 
+	drm_atomic_helper_disable_planes_on_crtc(drm_atomic_get_old_crtc_state(state, crtc),
+						 false);
+
+	meson_crtc_disable_osd(priv, 0);
 	priv->viu.osd[0].enabled = osd1;
 	priv->viu.osd[0].commit = false;
 	if (priv->osd2_plane) {
@@ -263,6 +268,33 @@ static void meson_crtc_reset_planes(struct drm_crtc *crtc, struct drm_atomic_com
 	priv->viu.vd1_commit = false;
 }
 
+static void meson_crtc_stop_vsync(struct drm_crtc *crtc)
+{
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
+
+	drm_crtc_vblank_off(crtc);
+
+	/* AFBC can keep the VENC interrupt running with vblank off. */
+	spin_lock_irq(&crtc->dev->event_lock);
+	WRITE_ONCE(meson_crtc->vsync_forced, false);
+	if (!READ_ONCE(meson_crtc->vsync_disabled)) {
+		WRITE_ONCE(meson_crtc->vsync_disabled, true);
+		meson_venc_disable_vsync(priv);
+	}
+	readl(priv->io_base + _REG(VENC_INTFLAG));
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	/* The IRQ may have taken a flip event but not sent it yet. */
+	synchronize_irq(priv->vsync_irq);
+
+	/* Reset any replay already triggered before reusing the AFBC table. */
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		meson_rdma_stop(priv);
+		meson_rdma_setup(priv);
+	}
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -272,10 +304,10 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	DRM_DEBUG_DRIVER("\n");
 
-	drm_crtc_vblank_off(crtc);
+	meson_crtc_stop_vsync(crtc);
+	meson_crtc_reset_planes(crtc, state);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_crtc_reset_planes(crtc, state);
 	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
@@ -297,10 +329,10 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	DRM_DEBUG_DRIVER("\n");
 
-	drm_crtc_vblank_off(crtc);
+	meson_crtc_stop_vsync(crtc);
+	meson_crtc_reset_planes(crtc, state);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_crtc_reset_planes(crtc, state);
 
 	/* Disable VPP Postblend */
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
@@ -438,11 +470,14 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
-	struct drm_pending_vblank_event *event = NULL;
+	struct drm_pending_vblank_event *event;
 	unsigned long flags;
-	bool vsync_disabled;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	if (READ_ONCE(meson_crtc->vsync_disabled)) {
+		spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+		return;
+	}
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A) &&
 	    priv->viu.osd[1].commit) {
@@ -464,7 +499,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 				priv->afbcd.ops->reset(priv);
 				priv->afbcd.ops->disable(priv);
 			}
-			meson_crtc->vsync_forced = false;
+			WRITE_ONCE(meson_crtc->vsync_forced, false);
 		}
 
 		writel_relaxed(priv->viu.osd_sc_ctrl0,
@@ -504,7 +539,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->reset(priv);
 			priv->afbcd.ops->setup(priv);
 			priv->afbcd.ops->enable(priv);
-			meson_crtc->vsync_forced = true;
+			WRITE_ONCE(meson_crtc->vsync_forced, true);
 		}
 	}
 	priv->viu.osd[0].commit = false;
@@ -778,18 +813,11 @@ void meson_crtc_irq(struct meson_drm *priv)
 	}
 	priv->viu.vd1_commit = false;
 
-	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
 	/* Complete only the event associated with the updates just applied. */
-	if (!vsync_disabled) {
-		event = meson_crtc->event;
-		meson_crtc->event = NULL;
-	}
-
+	event = meson_crtc->event;
+	meson_crtc->event = NULL;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
-	if (vsync_disabled)
-		return;
-
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index ed6e45d02231..bbff709b1644 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -151,7 +151,9 @@ static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	drm_atomic_helper_commit_modeset_disables(dev, state);
 	drm_atomic_helper_commit_modeset_enables(dev, state);
-	drm_atomic_helper_commit_planes(dev, state, DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_commit_planes(dev, state,
+					DRM_PLANE_COMMIT_ACTIVE_ONLY |
+					DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET);
 	drm_atomic_helper_fake_vblank(state);
 	drm_atomic_helper_commit_hw_done(state);
 	drm_atomic_helper_wait_for_flip_done(dev, state);

-- 
2.34.1


