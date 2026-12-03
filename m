Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6938606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KCyDj4mf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=I86F4qeO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=echke/D2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HtVzpjqpsWdgSiITZloiTrl307fGwUycaKlDNBaCjBo=; b=KCyDj4mfjE40/J
	qOXWAlVK7eXS9KGndgsJfcfyza8FlVyItqy8kG+Ss8B7mVQWgz9dClCET0MsnGbsbXFbDzGz32BPK
	16K7DnbkL2Rg6xnZ7GLcjDQG1nSMmY69cGluqs2GvHV/x4jsU+UR9PXdfDUhlxjTx/IlPWmjSHKvW
	Gulz4hrnztevvbefX1saERYf8xRmyi+zeUYzwK0lHRDHbyy1mlERswBdsaUQhvkITu9NKQVJby2Iq
	bkgKCU4gQYhhLWTVwTygWuUBIlGaymATEZnHvGbKLgGzSYFqI+GlQwnvRnrIxkg9Q2CL4ZgP7GZW7
	asgW03FOldd+wSmdZIqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNo-0000000Flhn-0s8H;
	Thu, 03 Dec 2026 19:22:20 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNi-0000000FlbC-3GIj
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=HtVzpjqpsWdgSiITZloiTrl307fGwUycaKlDNBaCjBo=; b=I86F4qeOJS/VPy9eCOl7X02Ieb
	jeJXDTQ3tdlKY28oNr6NOcvndg+zJror5wvLIvVq/amjbH1dbybzlOxLfTZnEOtIW+DB9vvxn1fM8
	sOfXTgluSsUYCClwwX9cwFguL3VDWcsNdsB7q9JDS8aFUWfiwddtE3cQBOOkcggsDQQmubAGsWcke
	mtt+tW+Qwc9A0BHTKgf6GHCDQCzLB5bS9JIKXzFeGKo8KqEI8Awsn3D/xNLONe4l1KGzc6is7ELic
	T5mO0VXz+sLwqKo5TRj9SYCv3VILDaC7stWFd+yBvcHo0MFGiyb3zF1/SJ2GP48C1Ww4u2pnQqmlD
	zZCK350g==;
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNd-00000008C7P-3orQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:13 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso92239f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325727; x=1796930527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtVzpjqpsWdgSiITZloiTrl307fGwUycaKlDNBaCjBo=;
        b=echke/D26rENYqO7Rn/jrxAjE9UFS7kbiQ6+dnEWXoZtXp82flYHl6uTXoNZI1A+xy
         TYFz5aVq6wOGCdzvP68nMUmDacxW16V99L/jSpqQqtz9LprlEiERSrJSDD3Lmbi6NY+A
         HxwH30q87JuWghm3eVXure2HPm6zWvxbR1RTu0CWb4XMzRJjxc4g6x6XtgOaZH6ER9ja
         qwszs+b5/syJoxkhuApoz3FQ/fyBUNROy1H4GF45XbzdryHjsR3vitYIR9wVXrPhhIlH
         VAmetsCALr4IUz+nQ3EHXQ4F0DjizC3LujXH38Z8+cauCx32rZ7lnc6d0GtV5p8mnaZx
         mUdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325727; x=1796930527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HtVzpjqpsWdgSiITZloiTrl307fGwUycaKlDNBaCjBo=;
        b=pTlpS7zG8BRR+yR+KKDh0ffgk078dZ4gjdbO+ziqmKN7FZCcfhY0+i/LbqdXPLbz3n
         OmWt9n+v9sbm5fWNOJyKDA9JeXVxx4AK2KWyzU+B+muh/G0v8l7W/9//Oz2Ddei1FDxg
         WlVcg5sFx99M429K0RL6bR6AuHo0gbxE7dPy/xR7AXEr5JYwXfHDf17TJdaerrH2cfSw
         Dr2qmXhkmtCf4M9VT7uNAB5N2nTLx4flnuNdmjElfCZkudEdX7pEh7myet1/ZoLep0QY
         wqe0O6in/lOcRfNS3iC8dz81Fpx+qh3lgXiHRYa3d1wTYOVS04PFvrfW2FRQZ+g4MxUi
         0AEA==
X-Forwarded-Encrypted: i=1; AL+hErEMU3FNST7GbSiZDSCRYUG3dOve9HRu2sbZqJAR5bUV/JWvhmeXU6r8HliHacQ4OYLoitwDZ8AnezXp3I6PkFt6@lists.infradead.org
X-Gm-Message-State: APuU4Z8xTtMdQci33FWkdh3yQQiz7Bd2N5J4mLVAWrOj3ERvTOW0kXOe
	5oeTjYLIsewOZADTZ3ylpmOOwbqu97b/87IP231K4LBnIjk/3h7tGJvXi4rbDZBgziQ=
X-Gm-Gg: AZFdTZeVfq8VBtosyTJGAxkJ90mlVkYci+78DtZQIjdbZeSgceI3Z1SkGi5MD5YI55P
	LJxgMzbfuP8WaSWyNVLPibsvFAWTTE86DrZMsR04Sj8OPaPtvmFIaRTnUfgWDwe50XOZwgyWCnH
	q0ts/iWAM04Gs5aXfom2UTzfLaY5QgKjxV0YLgLXi6jtiBReHwxqGSgjlLfLu0L9uISleNai00f
	ZtsoiUSZWWeUUTRForsg9/QjCRwZ62kPTv41/XsjTUxQVM/EOXSDLRZdRwTySjCfcdhRC7Ew5Wy
	8rOZFPLGk2marZLiA6PVDEN0vyWacxWFcxZ7mFokVYu5pEBvwo4tLE09kLhxnB/1KA6nKWD98ZM
	rVPkyKpqwMSK7KMAfAzTxKwIxYxeGZwf/s9sZwsoN5k1ZiIkTqqIi7BW4KyKD70cnZ1G6L2oHAX
	e+qL1CfF039SVUrkSw2cfDkgTUhyYRioX0Ln/ZxWNgHzFU3m/2VJ52tMJXl9g8X7gXTRIzEm3rc
	RFEH23jvSl84APce9BOuHUvzraTEFBqLKLXoUGoQt8GvETfyJKTe5blUt6mfd6KCab56z9AKYp7
	D8TXztJOlswrcZx1iNcgQeXxIJR2xIgaIpL+jBqCdrqCurb8T9c=
X-Received: by 2002:a05:6000:2902:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4bae2688342mr61982621f8f.6.1796325727414;
        Thu, 03 Dec 2026 11:22:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:06 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:53 +0100
Subject: [PATCH v2 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=li9ZGA7uYM392XTtbyuMkI9JTegs3Go9rrbrF6hJmM0=;
 b=1yyo6AJu8xqo/Rx8csldDtoWGHV2BtzKzb/5bCaOuNZaXUownp1njQ8S4VLl2k1xaJXWIE5kc
 WQM8Yj1FjVPAmG3HmtlFh/AnIEXx6PfgvRqQwkDtQowF8h2LoAl4yHJ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192210_007207_BDF7F3A3 
X-CRM114-Status: GOOD (  12.52  )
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
 drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 71efaa58c183..70acb034b812 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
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
@@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
 
@@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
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
@@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 4d8580263d36..ea198582ebbc 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -413,6 +413,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -426,9 +432,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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


