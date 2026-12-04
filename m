Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D747E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2x309lE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GhTosy3I;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GG4mD+I0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/bZXpTgNtJ7raMfGQSZCEjEEi/k58N5yA76AMtz7Oj4=; b=U2x309lEqZDde7
	H47et0avaoGZQqpHW0YS41CgvA+4iV9yVxoornQy+xVodv1TK6fVVjiVMT7L/Dbk0/K92BicADJCY
	z3sz1mnQSfrfSO/69N/GWTuFbYS2b1O8XM9U3KjX90xUw8qCecd3skdF7gyrpeG8IZ/vU1vZFF34N
	u26/f+tq7lBnKDOrdKiB2A4L0DDhvFH8DAAmaRtWy9wd7by8TZ9qksRHo3AWKRf4Q/FrZXElYh0zR
	YZDmP5176MnzEOCJ4neuNOMUv/1oOlX7uGjaZS0QhUYbmWycRzRY8czJqZmZAaq1W2LD+YuJ/ycjO
	Pyh502+Tx0Idat18D08g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOL-0000000H3TK-02mq;
	Fri, 04 Dec 2026 08:11:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONw-0000000H3Hr-2RJM
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:11:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=/bZXpTgNtJ7raMfGQSZCEjEEi/k58N5yA76AMtz7Oj4=; b=GhTosy3IH7Ur3kd0sti+sKBeW8
	T2U2lnP3/oyjEb/9JF681ShwGx+G4IP7sRO2JISK4dMmQZvmdR682oN9nUb4qJc10aOW3oG6ZU0Ld
	yaTW4CVidpfb5nbHMq8gWEiU6Eqq+c8zINcUaZ/U28FkRtVm4x6iqAH3Cj8A20r9OQ6hbK9Za81w5
	7mJnfgRO5jfqZtMFLKVjftVnAvLcZBjcQzUIM4LJzn+afEisc3+BUirip5vFyvCFlvOBY/3CSluDf
	qixViEAE+ETf9wVzatFibBysdlyxGhDw/YoIIx0feTl6NQIsLaUVSjEcm1NCNsmPoUWFUq5eUSsJB
	RrwpPAmA==;
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONs-0000000E9Ou-3Zp2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:15 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so722183a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371871; x=1796976671; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bZXpTgNtJ7raMfGQSZCEjEEi/k58N5yA76AMtz7Oj4=;
        b=GG4mD+I0Zy3rTKkAxLKJ4rZ790Kf6JN/pLACPFWSs8e/wXP+bI+SsQ9QJPJj8YZQ1W
         vhcSL6vBD3H7u/vUjd7+NoWsHs/fmInaWsD1sUC8CarDkaFKz2zCbM25AIHLQLq6N6xG
         sSpnHYE7DTjEBVL6MRJThIN1SUQa4mlAvLcvP0ljue6TYsYTUF70xwBqRKKvMTo8oRw/
         k1xtVD98nLZPuYPYZNQZZkV2Zo8EJmQZ4ZIQspaOU10ShmZn05Bq0PxPhj7SebOTo8Md
         a3BJSeLQE0igTBv51zXK5dq8Kw2xRZiAWfVF/IJtPUyeCPOfVm8UHkx6kGnVLM+BHYQu
         lNyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371871; x=1796976671;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bZXpTgNtJ7raMfGQSZCEjEEi/k58N5yA76AMtz7Oj4=;
        b=czaqPvV7ym2NsWKQemltDcniuoA46PA7Wr079CtLlXzjzwj/FoPObg3WVPGJEr9ub6
         zt128jnkqSMmlb0j6dODU5u0abDkfccT3uGUkZ2G0CW+HaTM02tVlmhq6GVQGFJj46dx
         lzCbFSuQPtyod0Wle/6QuTDbgxwRkb0sMYgZ244MQuzurpetYktXs8SYfqYhGKpBIXpA
         v6coS73hAPIOUguuF1mR+w9STyqGuqRUwF3jWuDpV3Nx/gmXU1qYnbAMWgmF8SI9Ywhb
         WEILre373Z01NyL1JBPL0O5MptoS3xhe3X2fkVHSzp0sA8dHACuiywXKNGze1rsFBD39
         R8QQ==
X-Forwarded-Encrypted: i=1; AL+hErG0/HcAC1wGDMA08fAt93AoAq6uaCS1EU+ept4x00km+Kso6IScf5yAEeGyGf0GYGqWUVimMfUeOKf84HJOsjEw@lists.infradead.org
X-Gm-Message-State: APuU4Z8I/jfwFYWUmUkLarZ8MQJ9E6AGKGEckyRkSdSc2KP7kvog5Bum
	1oPTtoYJjln5o4vVygkA1O99hPtFBlDJR/UU7S2CkBg8/bxwg+HmmK3XTF+mxc9Tleo=
X-Gm-Gg: AZFdTZexP4aGRecpY4wrFaD7rlmi3aqyyeKC2tW1hWH3lnPK1ZlV1kxp4/hf0BHZva5
	+Be63gqDMrXjA0QRRF87bjsI+RQ2Uh1mLPberMxWK3QfJrM5wG19iVMeOi9E2ZM4WNv5SB2T3A/
	4sPDL6n8cGSAiXpO6vazWGn7WSRWkEpqg2iIi1FaoqizenWXpViHsp/5JHM41/Wr2XzVe2KmVEz
	Gx9ey9gagb66O8yEeZ/AhTCQENP3ez6rVmPQyjq4mNOMoseNbel8ibfVJpLpBLBFmTNm6ubEkqX
	qHMd5RTHCYcZbnP/TWabxyevwXpulp7/8LwWzEr+cOtM4six8ohWwNNOB/v6Ame8paG6SLkpcqB
	o6qB7F7xoSJqJxCIkjERz/odAJhQLjhkQdWj6koE4cN19W8UEZR8WFjGo3/RGklFqVF43bkCDjA
	R+4ycg+SjrxtABA5idIFXuDCqcuMD2TybOVydxPuu7n/mlx2d6sq0fxCdhi3n5pF391JOQJjk0E
	/XzdNgSSkULKWslUcRKS+ZlzMVLRihzofeCNUjehvr3u63HdYHtR3jyW2T1ItaXR5Qyiiz5qTCb
	8hRNXSLb7+UraJkGG71PjUL35RUcyIjpFPPG597GKjVPeBCk5H8=
X-Received: by 2002:a05:6402:c9f2:b0:6b7:d55:87d3 with SMTP id 4fb4d7f45d1cf-6bcc1d20ab7mr683018a12.36.1796371870805;
        Fri, 04 Dec 2026 00:11:10 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:10 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:10 +0100
Subject: [PATCH v4 9/9] drm/meson: add a linear RGB overlay on G12A OSD2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-9-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=23238;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=IHCUAIT+aOh4CXv+iHHjIXsfq8J2M/SEFv8VTwjUVYQ=;
 b=cFivYIqupYMaOgYQVOlA7kS+ZlEFX7yJvLIQpJHmLwD6h7ZirzBJpfvx4r4rRvM9qX3vOQ6HM
 +Qhh3C7bkIABg64Xjy1oMpCcOz/v6++BbXD0B1mh1jxNnr6zb+IJTPv
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081112_839165_4470919F 
X-CRM114-Status: GOOD (  22.54  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VD1 overlay cannot scan out the RGB buffers used by the UI. Expose
OSD2 above the primary plane on G12A, G12B and SM1 to allow hardware
composition of another RGB layer.

The RGB-to-YUV CSC expects straight RGB. Enable the alpha divider for
premultiplied buffers and use straight alpha at postblend. Limit this
plane to linear buffers without scaling or interlace.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c        |  68 +++++++++++++-
 drivers/gpu/drm/meson/meson_drv.c         |  17 +++-
 drivers/gpu/drm/meson/meson_drv.h         |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_plane.c       | 148 +++++++++++++++++++++---------
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  16 ++++
 7 files changed, 216 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6fefae538766..9e8a407d01f2 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -12,6 +12,7 @@
 #include <linux/bitfield.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_device.h>
 #include <drm/drm_print.h>
@@ -154,6 +155,18 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
 	unsigned int i;
 
+	if (!osd->enabled) {
+		writel_bits_relaxed(OSD_ENABLE | OSD_BLK0_ENABLE, 0,
+				    priv->io_base + _REG(ctrl_stat));
+		if (index) {
+			writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK, 0,
+					    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
+			writel_bits_relaxed(VIU_OSD_BLEND_DIN_EN(8), 0,
+					    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
+		}
+		return;
+	}
+
 	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
 	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
 	for (i = 0; i < 4; i++)
@@ -161,6 +174,44 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			       priv->io_base + _REG(blk0_cfg + i));
 
 	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
+
+	if (!index)
+		return;
+
+	meson_canvas_config(priv->canvas, priv->canvas_id_osd[index],
+			    osd->addr, osd->stride, osd->height,
+			    MESON_CANVAS_WRAP_NONE,
+			    MESON_CANVAS_BLKMODE_LINEAR, 0);
+
+	writel_bits_relaxed(OSD_MALI_ALPHA_DIV_EN,
+			    osd->alpha_div ? OSD_MALI_ALPHA_DIV_EN : 0,
+			    priv->io_base + _REG(VIU_OSD2_MALI_UNPACK_CTRL));
+	writel_relaxed(osd->blk0_cfg[3],
+		       priv->io_base + _REG(VIU_OSD_BLEND_DIN3_SCOPE_H));
+	writel_relaxed(osd->blk0_cfg[4],
+		       priv->io_base + _REG(VIU_OSD_BLEND_DIN3_SCOPE_V));
+	/*
+	 * DIN0 and DIN3 feed DOUT0 and DOUT1 directly. The BLEND1-to-BLEND2
+	 * route stays configured but is outside both bypass paths. DIN3 and
+	 * VPP scopes stay in CRTC coordinates; BLEND1_SIZE is the clipped
+	 * OSD2 raster size without the CRTC offset.
+	 */
+	writel_relaxed(osd->blend_size,
+		       priv->io_base + _REG(VIU_OSD_BLEND_BLEND1_SIZE));
+	writel_relaxed((osd->blk0_cfg[3] << 16) | (osd->blk0_cfg[3] >> 16),
+		       priv->io_base + _REG(VPP_OSD2_BLD_H_SCOPE));
+	writel_relaxed((osd->blk0_cfg[4] << 16) | (osd->blk0_cfg[4] >> 16),
+		       priv->io_base + _REG(VPP_OSD2_BLD_V_SCOPE));
+	writel_bits_relaxed(VIU_OSD_BLEND_REORDER(3, 0xf) |
+			    VIU_OSD_BLEND_DIN_EN(8),
+			    VIU_OSD_BLEND_REORDER(3, 2) |
+			    VIU_OSD_BLEND_DIN_EN(8),
+			    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
+	/* DIN3 bypasses the OSD blender, so VPP receives straight alpha. */
+	writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK |
+			    OSD_BLEND_POSTBLD_PREMULT_EN,
+			    OSD_BLEND_POSTBLD_SRC_OSD2,
+			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -177,6 +228,9 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	priv->viu.osd[1].enabled = false;
+	priv->viu.osd[1].commit = false;
+	meson_crtc_flush_osd(priv, 1);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
@@ -205,6 +259,8 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	priv->viu.osd[1].enabled = false;
+	priv->viu.osd[1].commit = false;
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -236,6 +292,9 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	if (priv->osd2_plane &&
+	    drm_atomic_get_new_plane_state(state, priv->osd2_plane))
+		priv->viu.osd[1].commit = true;
 	priv->viu.vd1_commit = true;
 	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
@@ -293,7 +352,8 @@ static void meson_g12a_crtc_enable_osd1(struct meson_drm *priv)
 	writel_relaxed(priv->viu.osd[0].blend_size,
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_BLEND0_SIZE));
-	writel_relaxed(priv->viu.osd[0].blend_size,
+	writel_relaxed(priv->viu.osd[1].enabled ? priv->viu.osd[1].blend_size :
+		       priv->viu.osd[0].blend_size,
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_BLEND1_SIZE));
 	writel_bits_relaxed(3 << 8, 3 << 8,
@@ -334,6 +394,12 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A) &&
+	    priv->viu.osd[1].commit) {
+		meson_crtc_flush_osd(priv, 1);
+		priv->viu.osd[1].commit = false;
+	}
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 8b5ad1598457..fdfd1e53bd73 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -250,9 +250,14 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd[0]);
 	if (ret)
 		goto free_drm;
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd[1]);
+		if (ret)
+			goto free_canvas_osd1;
+	}
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_vd1_0);
 	if (ret)
-		goto free_canvas_osd1;
+		goto free_canvas_osd2;
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_vd1_1);
 	if (ret)
 		goto free_canvas_vd1_0;
@@ -335,6 +340,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	ret = meson_overlay_create(priv);
 	if (ret)
 		goto exit_afbcd;
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		ret = meson_plane_create(priv, 1);
+		if (ret)
+			goto exit_afbcd;
+	}
 
 	ret = meson_crtc_create(priv);
 	if (ret)
@@ -371,6 +381,9 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
 free_canvas_vd1_0:
 	meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
+free_canvas_osd2:
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+		meson_canvas_free(priv->canvas, priv->canvas_id_osd[1]);
 free_canvas_osd1:
 	meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 free_drm:
@@ -398,6 +411,8 @@ static void meson_drv_unbind(struct device *dev)
 
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
+		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+			meson_canvas_free(priv->canvas, priv->canvas_id_osd[1]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index 77a5c5e792e9..0f2dcf9755b2 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -44,6 +44,7 @@ struct meson_drm_soc_limits {
  * struct meson_osd_state - RGB plane registers applied at vblank
  * @enabled: Whether the plane is visible
  * @commit: Whether the register cache is ready to be applied
+ * @alpha_div: Convert premultiplied RGB to straight RGB before the CSC
  * @ctrl_stat: OSD control and global alpha
  * @ctrl_stat2: Pixel alpha replacement control
  * @blk0_cfg: Format and source/destination rectangles
@@ -56,6 +57,7 @@ struct meson_drm_soc_limits {
 struct meson_osd_state {
 	bool enabled;
 	bool commit;
+	bool alpha_div;
 	u32 ctrl_stat;
 	u32 ctrl_stat2;
 	u32 blk0_cfg[5];
@@ -82,6 +84,7 @@ struct meson_drm {
 	struct drm_device *drm;
 	struct drm_crtc *crtc;
 	struct drm_plane *primary_plane;
+	struct drm_plane *osd2_plane;
 	struct drm_plane *overlay_plane;
 	void *encoders[MESON_ENC_LAST];
 
diff --git a/drivers/gpu/drm/meson/meson_encoder_dsi.c b/drivers/gpu/drm/meson/meson_encoder_dsi.c
index faa309cb97a6..8283734aedac 100644
--- a/drivers/gpu/drm/meson/meson_encoder_dsi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_dsi.c
@@ -74,6 +74,7 @@ static void meson_encoder_dsi_atomic_enable(struct drm_bridge *bridge,
 	writel_relaxed(0, priv->io_base + _REG(ENCL_TST_EN));
 
 	writel_bits_relaxed(BIT(0), 0, priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), 0, priv->io_base + _REG(VPP_WRAP_OSD2_MATRIX_EN_CTRL));
 
 	writel_relaxed(1, priv->io_base + _REG(ENCL_VIDEO_EN));
 }
@@ -88,6 +89,7 @@ static void meson_encoder_dsi_atomic_disable(struct drm_bridge *bridge,
 	writel_relaxed(0, priv->io_base + _REG(ENCL_VIDEO_EN));
 
 	writel_bits_relaxed(BIT(0), BIT(0), priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), BIT(0), priv->io_base + _REG(VPP_WRAP_OSD2_MATRIX_EN_CTRL));
 }
 
 static const struct drm_bridge_funcs meson_encoder_dsi_bridge_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 694c54fa52d8..489e6e34588d 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/sizes.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
@@ -93,16 +94,16 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	if (IS_ERR(crtc_state))
 		return PTR_ERR(crtc_state);
 
-	/*
-	 * Only allow :
-	 * - Upscaling up to 5x, vertical and horizontal
-	 * - Final coordinates must match crtc size
-	 */
-	ret = drm_atomic_helper_check_plane_state(new_plane_state,
-						  crtc_state,
-						  FRAC_16_16(1, 5),
+	if (meson_plane->index &&
+	    crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE)
+		return -EINVAL;
+
+	/* OSD1 can upscale up to 5x; OSD2 is positioned without scaling. */
+	ret = drm_atomic_helper_check_plane_state(new_plane_state, crtc_state,
+						  meson_plane->index ?
+						  DRM_PLANE_NO_SCALING : FRAC_16_16(1, 5),
 						  DRM_PLANE_NO_SCALING,
-						  false, true);
+						  meson_plane->index != 0, true);
 	if (ret || !new_plane_state->visible)
 		return ret;
 
@@ -114,6 +115,20 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
 		return -EINVAL;
 
+	if (!meson_plane->index)
+		return 0;
+
+	if ((new_plane_state->src.x1 | new_plane_state->src.y1 |
+	     new_plane_state->src.x2 | new_plane_state->src.y2) & 0xffff)
+		return -EINVAL;
+
+	/* The canvas stride is a 12-bit field in units of eight bytes. */
+	if (fb->pitches[0] >= SZ_32K)
+		return -EINVAL;
+
+	if (!IS_ALIGNED(fb->pitches[0], 8))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -274,6 +289,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	unsigned long flags;
 	unsigned int index = meson_plane->index;
 	struct meson_osd_state *osd = &priv->viu.osd[index];
+	bool afbcd = false;
 
 	/*
 	 * Update Coordinates
@@ -283,18 +299,27 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	 */
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
-	/* Check if AFBC decoder is required for this buffer */
-	if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
-	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
-	    fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
-		priv->viu.osd1_afbcd = true;
-	else
-		priv->viu.osd1_afbcd = false;
+	if (index && !new_state->visible) {
+		osd->enabled = false;
+		spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+		return;
+	}
+
+	if (index) {
+		dest = new_state->dst;
+	} else {
+		/* Only OSD1 has an AFBC decoder in this pipeline. */
+		if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
+		     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
+		    fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
+			afbcd = true;
+		priv->viu.osd1_afbcd = afbcd;
+	}
 
-	/* Enable OSD and BLK0, set max global alpha */
-	osd->ctrl_stat = OSD_ENABLE |
-				   (0x100 << OSD_GLOBAL_ALPHA_SHIFT) |
-				   OSD_BLK0_ENABLE;
+	/* Enable OSD and BLK0. */
+	osd->ctrl_stat = OSD_ENABLE | OSD_BLK0_ENABLE |
+		((index ? DIV_ROUND_CLOSEST(new_state->alpha * 256, 0xffff) :
+		  0x100) << OSD_GLOBAL_ALPHA_SHIFT);
 
 	osd->ctrl_stat2 = readl(priv->io_base +
 					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
@@ -302,7 +327,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Set up BLK0 to point to the right canvas */
 	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 			/* This is the internal decoding memory address */
 			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
@@ -326,7 +351,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
 		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
 
-	if (priv->viu.osd1_afbcd &&
+	if (afbcd &&
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
 			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
@@ -362,7 +387,14 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		/* Use the pixel's alpha */
 		osd->ctrl_stat2 &= ~OSD_REPLACE_EN;
 
-	meson_plane_setup_scaler(priv, new_state, &dest);
+	if (index) {
+		/* The RGB-to-YUV CSC requires straight RGB components. */
+		osd->alpha_div = fb->format->has_alpha &&
+			new_state->pixel_blend_mode == DRM_MODE_BLEND_PREMULTI;
+	}
+
+	if (!index)
+		meson_plane_setup_scaler(priv, new_state, &dest);
 
 	/*
 	 * The format of these registers is (x2 << 16 | x1),
@@ -382,8 +414,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		int dst_w = new_state->crtc_w;
 		int dst_h = new_state->crtc_h;
 
-		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+		if (index) {
+			dst_w = drm_rect_width(&dest);
+			dst_h = drm_rect_height(&dest);
+		} else if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
 			dst_h /= 2;
+		}
 
 		osd->blend_size = dst_h << 16 | dst_w;
 	}
@@ -396,7 +432,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	osd->height = fb->height;
 	osd->width = fb->width;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		priv->afbcd.modifier = fb->modifier;
 		priv->afbcd.format = fb->format->format;
 
@@ -406,7 +442,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				meson_g12a_afbcd_line_stride(priv);
 	}
 
-	if (!meson_plane->enabled) {
+	if (!index && !meson_plane->enabled) {
 		/* Reset OSD1 before enabling it on GXL+ SoCs */
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
 		    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
@@ -433,6 +469,9 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
+	if (meson_plane->index)
+		return;
+
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
 		priv->afbcd.ops->disable(priv);
@@ -466,6 +505,9 @@ static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
+	if (meson_plane->index)
+		return false;
+
 	if (!meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) &&
 	    !meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
 		return false;
@@ -508,6 +550,13 @@ static const uint32_t supported_drm_formats[] = {
 	DRM_FORMAT_RGB565,
 };
 
+static const u32 supported_drm_formats_osd2[] = {
+	DRM_FORMAT_ARGB8888,
+	DRM_FORMAT_ABGR8888,
+	DRM_FORMAT_XRGB8888,
+	DRM_FORMAT_XBGR8888,
+};
+
 static const uint64_t format_modifiers_afbc_gxm[] = {
 	DRM_FORMAT_MOD_ARM_AFBC(AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |
 				AFBC_FORMAT_MOD_SPARSE |
@@ -560,7 +609,7 @@ static const uint64_t format_modifiers_default[] = {
 /**
  * meson_plane_create - Register an RGB plane
  * @priv: Meson DRM device
- * @index: Zero-based OSD index
+ * @index: OSD index, 0 for the primary plane or 1 for the G12A overlay
  *
  * Return: 0 on success or a negative error code.
  */
@@ -569,8 +618,9 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 	struct meson_plane *meson_plane;
 	struct drm_plane *plane;
 	const uint64_t *format_modifiers = format_modifiers_default;
+	unsigned int blend_modes = BIT(DRM_MODE_BLEND_PIXEL_NONE) |
+				   BIT(DRM_MODE_BLEND_COVERAGE);
 	int ret;
-	unsigned int blend_modes = BIT(DRM_MODE_BLEND_PIXEL_NONE) | BIT(DRM_MODE_BLEND_COVERAGE);
 
 	meson_plane = devm_kzalloc_obj(priv->drm->dev, *meson_plane);
 	if (!meson_plane)
@@ -580,17 +630,21 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 	meson_plane->index = index;
 	plane = &meson_plane->base;
 
-	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
-		format_modifiers = format_modifiers_afbc_gxm;
-	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
-		format_modifiers = format_modifiers_afbc_g12a;
+	if (!index) {
+		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
+			format_modifiers = format_modifiers_afbc_gxm;
+		else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+			format_modifiers = format_modifiers_afbc_g12a;
+	}
 
 	ret = drm_universal_plane_init(priv->drm, plane, 0xFF,
 					&meson_plane_funcs,
-					supported_drm_formats,
-					ARRAY_SIZE(supported_drm_formats),
+					index ? supported_drm_formats_osd2 : supported_drm_formats,
+					index ? ARRAY_SIZE(supported_drm_formats_osd2) :
+						ARRAY_SIZE(supported_drm_formats),
 					format_modifiers,
-					DRM_PLANE_TYPE_PRIMARY, "meson_primary_plane");
+					index ? DRM_PLANE_TYPE_OVERLAY : DRM_PLANE_TYPE_PRIMARY,
+					index ? "meson_osd2_plane" : "meson_primary_plane");
 	if (ret) {
 		devm_kfree(priv->drm->dev, meson_plane);
 		return ret;
@@ -598,18 +652,30 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
-	/* For now, OSD Primary plane is always on the front */
 	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
-	if (ret) {
-		drm_plane_cleanup(plane);
-		return ret;
+	if (ret)
+		goto cleanup;
+
+	if (index) {
+		ret = drm_plane_create_alpha_property(plane);
+		if (ret)
+			goto cleanup;
+
+		blend_modes |= BIT(DRM_MODE_BLEND_PREMULTI);
 	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)
-		return ret;
+		goto cleanup;
 
-	priv->primary_plane = plane;
+	if (index)
+		priv->osd2_plane = plane;
+	else
+		priv->primary_plane = plane;
 
 	return 0;
+
+cleanup:
+	drm_plane_cleanup(plane);
+	return ret;
 }
diff --git a/drivers/gpu/drm/meson/meson_registers.h b/drivers/gpu/drm/meson/meson_registers.h
index 3d73d00a1f4c..4b882d628192 100644
--- a/drivers/gpu/drm/meson/meson_registers.h
+++ b/drivers/gpu/drm/meson/meson_registers.h
@@ -238,6 +238,9 @@
 #define VIU_OSD2_TEST_RDDATA 0x1a4c
 #define VIU_OSD2_PROT_CTRL 0x1a4e
 #define VIU_OSD2_MALI_UNPACK_CTRL 0x1abd
+#define		OSD_MALI_ALPHA_DIV_EN		BIT(28)
+#define		OSD_MALI_ALPHA_DIV_CLK_GATE	GENMASK(27, 26)
+#define		OSD_MALI_ALPHA_MAPPING		GENMASK(25, 24)
 #define VIU_OSD2_DIMM_CTRL 0x1acf
 
 #define VIU_OSD3_CTRL_STAT 0x3d80
@@ -1896,6 +1899,8 @@
 #define		VD_BLEND_POSTBLD_PREMULT_EN     BIT(16)
 #define OSD1_BLEND_SRC_CTRL 0x1dfd
 #define OSD2_BLEND_SRC_CTRL 0x1dfe
+#define		OSD_BLEND_POSTBLD_PREMULT_EN    BIT(16)
+#define		OSD_BLEND_POSTBLD_SRC_MASK      GENMASK(11, 8)
 #define		OSD_BLEND_POSTBLD_SRC_VD1       (1 << 8)
 #define		OSD_BLEND_POSTBLD_SRC_VD2       (2 << 8)
 #define		OSD_BLEND_POSTBLD_SRC_OSD1      (3 << 8)
diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index f618e6ba4731..9d10766c8bca 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -428,6 +428,7 @@ void meson_viu_init(struct meson_drm *priv)
 		meson_viu_load_matrix(priv);
 	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
+		meson_viu_set_g12a_osd_matrix(priv, 1, RGB709_to_YUV709l_coeff);
 		/* fix green/pink color distortion from vendor u-boot */
 		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
 				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
@@ -495,6 +496,19 @@ void meson_viu_init(struct meson_drm *priv)
 				    priv->io_base + _REG(DOLBY_PATH_CTRL));
 
 		meson_viu_g12a_disable_osd1_afbc(priv);
+
+		/* OSD2 uses the canvas path without its scaler or AFBC decoder. */
+		writel_relaxed(0, priv->io_base + _REG(OSD2_SC_CTRL0));
+		writel_relaxed(0, priv->io_base + _REG(OSD2_VSC_CTRL0));
+		writel_relaxed(0, priv->io_base + _REG(OSD2_HSC_CTRL0));
+		writel_relaxed(0, priv->io_base + _REG(VIU_OSD2_DIMM_CTRL));
+		writel_bits_relaxed(OSD_PATH_OSD_AXI_SEL_OSD2_AFBCD, 0,
+				    priv->io_base + _REG(OSD_PATH_MISC_CTRL));
+		writel_bits_relaxed(VIU_OSD1_MALI_UNPACK_EN |
+				    OSD_MALI_ALPHA_DIV_EN |
+				    OSD_MALI_ALPHA_DIV_CLK_GATE |
+				    OSD_MALI_ALPHA_MAPPING, 0,
+				    priv->io_base + _REG(VIU_OSD2_MALI_UNPACK_CTRL));
 	}
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -502,5 +516,7 @@ void meson_viu_init(struct meson_drm *priv)
 
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	priv->viu.osd[1].enabled = false;
+	priv->viu.osd[1].commit = false;
 	priv->viu.osd1_interlace = false;
 }

-- 
2.34.1


