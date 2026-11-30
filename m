Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BFB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bE9WHkbp;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hke9Z7mL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=; b=bE9WHkbpy+Ld2c
	BRjx2e0ZHG9nZoqr27An9smZkQFpFqvWW/gYVq/FaNmznzrwDrk8nEIxeTljCNzgmQsIobFNXQx6Q
	sgPFs+AZM0BOyPWnmAdFD+SZ4yRpFnrWVrOYYSJ0my8VwimuQUUG2d2Yt1g2ong4s4KizP5Hyjowx
	uhsT4vVRiXHAuWkgMAi1pxsvChPj2mVdMXOhrVCmCkUm7HpXfjVCU8xpCmA2MJ7kZ+/ZnQ6N8rxhx
	EFqojcE8TtFqNgq7XxEPH7+E/Is9OSMpLeqr7CvGM9EmBLEJ5fd5xvWdSQOvL9JZlP7/CtJMkURtb
	Ta+9vv42c9vFbl6pqAHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Pv-00000005wBr-08W8;
	Mon, 30 Nov 2026 22:00:11 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Oi-00000005vNM-49CJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:59:01 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb606491faso57637315e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075935; x=1796680735; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=;
        b=Hke9Z7mLsrGcI2ap0+u7QbSS42/bGo8RPT15EXBxQsraVasrp8E21MpjINm9vPAFHG
         zngejGOOfhx3jgnUuXnPzPhKvHDWz3XvkKb/aPKbzB6dMt1RZTkJ9JcvyL3AaiK9BA/E
         lfcX4ElLcg6+pS7dxb2YTn8tgVecsF6T24DhDo7Vn5ZI/yWZoeb2NmY/GswuffSjYtPh
         2dmVaKPZenFv7YSOGZmaEia4WGnHEUCceU6OCFteSlRNndGM7Rn3DgKFqXWEoOrrXDLp
         C2DrIydyge2sfKyJVryxoiN9ooFeqgZfNr8oiSSv6pby86RyVckUfk28qrcc4S29oTVq
         hUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075935; x=1796680735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=;
        b=igKjwpPfur/CSAomf5oiWIEF0NRhL/avSFF5gCcuGZPW+/52EKE3yu8W511YXbftkJ
         /3lW6MyZHszLDXwz63jmQJlrFJ/BWF1IvzBz8oZttFxF+eGNd7WSTajeC4kWKLOlqfzu
         Ypm/ZJwvoApCCgOsnhjDlc7/t8zQYiAXLoOVFR56p0kCZIfE/H5RN+rugzbZ/vF9wg59
         c/gIVcibtPz6zuzsj4cDXKG9nJdbM3zD1EGrzjYhk6u/1pS0t9tfLE7+Tgu3wckGlQ3o
         XQKYkoeDMLJPJMRlmMFXo418pCRb+cl4fJZ5ZB4OHY3Eqs5rKi+bYdwGZvciYK9FV0VM
         hcEQ==
X-Forwarded-Encrypted: i=1; AL+hErHLKSy0rZvtcYU5BrNYkNvF8YXTtscSZhT0W6GPZk92ebfg9ad/2noLWnXtGoesB6l/GjQTWEQ+UdsSFVDlDbLR@lists.infradead.org
X-Gm-Message-State: APuU4Z/cin4Scz8sd8w7Pls6VahYiRAbjgvehXxretxMkz1mm2w2JOjE
	ix6T4JIlWo0nKD1DfYgBcktfdBcY1fSDxPMa5mQzZ4v/ACootd6H7WWGJKvIV9d2ScbFIFacAqd
	Z2zW3
X-Gm-Gg: AZFdTZdD7iBBU64fos0LYILRlvHxt+XNL6BDN2xP9vpHhsL21SaPsKJbNYue1lcoFRo
	DeExFmSScji9UIegPPXodFjQvFePGUXn28gFio8MB9Pe0VQegzcQyb69zYh2LVxBQHTrqrsDGk/
	ytPPncFRotVmLcfLqxyUYRHX0D2ffv8k3d1gDJDfopXxpauw6WmErF/+nVXFO2gFHgva0pNFjSW
	HOy7vEC8IthtNBeU35CFWT2dnG1vg5nn1fdsm1zyPueO7pxchgcNnsSdyXZqzjdxEVsKrOquID4
	GbMWI8QCSkU7Y5VrrIWy17S45Bvj1Hx5iTUJqyjos3YwIPxJF4XpvYiu4BTgSto4tWc+ZD0KAad
	lq7IJGl6lzIK4lLMAnOW5VwfL35cuzeCqnTUKg0b69dV5IYo8+BqB3C3f9u9/4qZUlDe6H7Lw3F
	AlAaNSEUlghFwLiRxZcEF69srhMi3UjHrz8qhe8OToR90dI6nYI/bL0LWzJxOyJjHORrELEBDcx
	5qsh0YUncsyMnW7NL8ESgnyR7J9nx+UIs2FTVCJ8wYuL1RK4oHgiv+/n94ms6siOOODk7ebsYQS
	7K4LJejGHgyaseh5zbhN/JX2P8LNTzxlkx8z5qZy/Wn6UfZnfoA=
X-Received: by 2002:a05:600c:840d:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bb88820cedmr729443775e9.22.1796075935184;
        Mon, 30 Nov 2026 13:58:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:54 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:56 +0100
Subject: [PATCH 7/8] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=3481;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CRre4rv454fwp/JOWiHRNtwGSzqFDQRR7KDlnaU/tvg=;
 b=xxPKwx/nai+Z9a3/pG9iEtJzVGEZWZzB8I3s/Gwq3WrqPEwRRDHwhb9VNXYeUkn4+xzMfjHkl
 tT4vL2TJFnZCwz2DjaC05hdt1EWbzZdpVyxmY6wJHMRDIL+Su6R3j1f
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135858_917994_E702C5B8 
X-CRM114-Status: GOOD (  13.93  )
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

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 10 ++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 55edb8e2e1af..b2181151acd6 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -170,13 +170,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -241,9 +244,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
@@ -335,6 +341,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -395,6 +403,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index dca295841728..1af65299497f 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -415,6 +415,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_plane *meson_plane = to_meson_plane(plane);
 	struct meson_drm *priv = meson_plane->priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	meson_plane->enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
@@ -428,9 +434,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	else
 		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
-	meson_plane->enabled = false;
-	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {

-- 
2.34.1


