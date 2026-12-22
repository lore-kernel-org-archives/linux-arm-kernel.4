Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D95A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yx7tUohw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ikJL+2yU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5XvAHlY95iNizqJBJXxVKodoR7i7YZqsDNkuAZDxqnM=; b=yx7tUohwlwqR68
	MLgpeaE7pTx9w92qB3GlxtoJaljBaDwBc0gM8U2Af3yp+BDEkLlw731hGoob4OmFaVaOeMab4wjIB
	fFnzUekB+SBLZCkRIqjNdFs8i6oP3ALibbhUWoB4HOPNm2bK219Foid2Cs3NZUPtiIrVe/WEDNgxM
	xndARCUwo1uOgn7AsLO75F/QoAYzvCFIl3t3V/ViJytf08t/N1lKP1njjJN0cAO/bS1VZFfYlW5ed
	Pa5E6cTs9qFGmJZHdr9+SljJP/iu/sC+mh6JO/7PhqA+bnSPNngRvr0IS8QL1odOq9flJ9ChN8hEq
	2xa7M+ryfsF7TyZBq3mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg69A-0000000BRKY-0NNn;
	Tue, 22 Dec 2026 20:07:44 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68D-0000000BQXG-08CR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:47 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so363897f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970003; x=1798574803; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XvAHlY95iNizqJBJXxVKodoR7i7YZqsDNkuAZDxqnM=;
        b=ikJL+2yURjAAcSjxnaAVbe2rlTU9buVPPT++NkaH8NqtxO3oC/uRGlRACNvuu4ML3h
         PXm6BRJkDYloZrSq+cHzoXk9VNx+o2Z8Ne09a5vAA3H2+k3SSoSknglgQqd/gZEFEkmd
         lBretbnT5dPpLtM36z1aoUqT3ly9ffXLv4yOPXKcO73C0qFULDAfzB8K5RzeTTLmsPxx
         VMQCEX+leqtlGqEcmPuZxxYxUm2OAxwJFf8aq0zuXykDhekhty0bvXESoiq+7/eywjxL
         DwaZfsK6rPklN5XxY8OEHA8wVazudR6t6U9eypfIYdTiO3xzGGXHiB1MwTt6+RmEhUyZ
         3ETg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970003; x=1798574803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XvAHlY95iNizqJBJXxVKodoR7i7YZqsDNkuAZDxqnM=;
        b=nWYzHAhzroUFkw0lm46RKPlpWhvWBr6PLEEzmRDamxa/nKs48j0mWneZQQSdXifGuk
         tEKdZiJdBTgOPpdRrz2hkeNIkwwhwO1iA18+Pd6VD/SknotOu0xxA6IquHLqAZ/TpJdB
         jY3hpoUP37hBCNGOqwoDfcbsZhpVoujIHxHC6qbMfM4/qduiW5m64n389Y8mZywrbEE8
         rC93xj6PcbpCf9KQPAhOvY1kqPsoUAJ1P8lJbYAzL3adjIfLVVY1CgFMQuLuHRc4nhTV
         GrP7+YbNNqRgwIR2FO3RV4tnIX1U0DQJ7hqe1h7u5guolFidb54buv/nc7fT9ozYnYvV
         +k5g==
X-Forwarded-Encrypted: i=1; AL+hErFahX9FSi8mNoPq1s/HvBFCcm11jmWOjsM1mkXl2QBLeCEX7riIpDVBFizn+o+XEdOKVGj49cJSC0Dlz4xS3Em3@lists.infradead.org
X-Gm-Message-State: AB4q+uEFtDbnDZSBbXqGDfK3p5K17Z7+ck3YKEgIO5xwhAFlijbOh//0
	zn43SXhrUZcqAYu4J4nt+6Ij3gu/4LW1fDlljtIsmrHB8/n54EiUEzoCfMdZF7Npfps=
X-Gm-Gg: AZFdTZfN5qcxpJAEjoeNNVJJ61sO90/wvH8BdANV+jFdhqIWjLktwk62Ksab2DQZJ7J
	diCT3HhAhEzA7wtV5Luh6zFlDCDEuaBbHt4bc5aKyzqYDLFR5VRFvKoe7/YbNPQ7/y17z3uP7gi
	And0jKuEWCVuQgiFmZmBlVA1RT4tm17ND7K0ZRvJpaPo4m51aKXJMo/Uo/h/kOoE0oUVcJ/CmoW
	vlUj6xWQY/xxLPgV9p25Zr5zlc+1rCrWJxF9V8USeH8yU95oh6LlEKEcsDy4/KBJ9N+hzENh9yo
	sTtP40ElDdHbyXpkpeokST7UiJXnMcuBu4socP+EwE8cNutwSItt2T8mhN7hyfirXMOx72gFCW5
	fjsGLERQ94YIYSKNY7E84ufCTt6UrVCV974a5D7ta3Tf1o8Ghp3iJVtrCxzhQjXAVzS8Q0Fij5S
	YNEBzKCNFA7I5mXjF9hGZa6guv81hRp3Tx/q/NnudxWT1yoixohKvyeExW3kZ/ZCOTdadEJBqh4
	vljQ1kd9dS9cQp0oJ+q1LlJIkYt8J+Rn4D4BHQf9ZJLouWqnjEusTkhds9Q8QG8Xg/0zlobnMhI
	QBjEJc+kshuZf8I+C5RFfiIblRI84qGTlkQA9ejz+DBhvR4Q/IVNh8WuNdk43Ejw+eqj3cV1
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr63174495e9.13.1797970003088;
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:42 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:49 +0100
Subject: [PATCH 5/8] drm/meson: keep the CRTC and planes alive until DRM
 device release
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-5-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=9215;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=9sBUBTPCfgRrpyYnLguEaj+qJLCJRK+OH2B3x+IK1Q8=;
 b=CqRqu8+7+I+eINhBMOe6sLZUtE/SRfJXSazm3KCMuVIIprkbH/CVQkBg2/uGp/Lj8Cj86VGOr
 IxmHcizPmVMB0dwHeWGQqJlavIvIpq9FVtCmZaRVwiTgsQjQ5w1f7xm
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120645_114386_1680168D 
X-CRM114-Status: GOOD (  18.28  )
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

An open DRM file can keep the DRM device alive after unbind. By the
time drm_mode_config_cleanup() runs, devres may already have freed
the CRTC and planes.

Allocate the CRTC with drmm_kzalloc() before drmm_mode_config_init()
so it outlives mode config cleanup. If CRC setup fails, the CRTC is
already on the list. The managed CRTC helper only registers its
cleanup action after CRC setup succeeds.

Use drmm_universal_plane_alloc() for OSD and VD1. The modifier
callback runs before the allocator returns, so use the plane type and
DRM device there.

Fixes: bd9ff7b521a6 ("drm/meson: Drop explicit drm_mode_config_cleanup call")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c    | 21 +++++++++-----
 drivers/gpu/drm/meson/meson_crtc.h    |  1 +
 drivers/gpu/drm/meson/meson_drv.c     |  5 ++++
 drivers/gpu/drm/meson/meson_overlay.c | 20 ++++++--------
 drivers/gpu/drm/meson/meson_plane.c   | 52 ++++++++++++++---------------------
 5 files changed, 49 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index b13067fce43a..6cd0b9eed6c8 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -16,6 +16,7 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_device.h>
+#include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
@@ -828,18 +829,26 @@ void meson_crtc_irq(struct meson_drm *priv)
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
-int meson_crtc_create(struct meson_drm *priv)
+int meson_crtc_alloc(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc;
-	struct drm_crtc *crtc;
-	int ret;
 
-	meson_crtc = devm_kzalloc_obj(priv->drm->dev, *meson_crtc);
+	meson_crtc = drmm_kzalloc(priv->drm, sizeof(*meson_crtc), GFP_KERNEL);
 	if (!meson_crtc)
 		return -ENOMEM;
 
 	meson_crtc->priv = priv;
-	crtc = &meson_crtc->base;
+	priv->crtc = &meson_crtc->base;
+
+	return 0;
+}
+
+int meson_crtc_create(struct meson_drm *priv)
+{
+	struct drm_crtc *crtc = priv->crtc;
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	int ret;
+
 	ret = drm_crtc_init_with_planes(priv->drm, crtc,
 					priv->primary_plane, NULL,
 					&meson_crtc_funcs, "meson_crtc");
@@ -869,7 +878,5 @@ int meson_crtc_create(struct meson_drm *priv)
 		drm_crtc_helper_add(crtc, &meson_crtc_helper_funcs);
 	}
 
-	priv->crtc = crtc;
-
 	return 0;
 }
diff --git a/drivers/gpu/drm/meson/meson_crtc.h b/drivers/gpu/drm/meson/meson_crtc.h
index 8e3998cabf14..4ae35690d446 100644
--- a/drivers/gpu/drm/meson/meson_crtc.h
+++ b/drivers/gpu/drm/meson/meson_crtc.h
@@ -13,6 +13,7 @@
 
 #include "meson_drv.h"
 
+int meson_crtc_alloc(struct meson_drm *priv);
 int meson_crtc_create(struct meson_drm *priv);
 
 void meson_crtc_irq(struct meson_drm *priv);
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index bbff709b1644..910dc3b5be46 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -384,6 +384,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto free_canvas_vd1_2;
 
+	/* Keep CRTC storage valid through drm_mode_config_cleanup(). */
+	ret = meson_crtc_alloc(priv);
+	if (ret)
+		goto free_canvas_vd1_2;
+
 	ret = drmm_mode_config_init(drm);
 	if (ret)
 		goto free_canvas_vd1_2;
diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meson/meson_overlay.c
index 8a13b4ee3332..9c8f53f76320 100644
--- a/drivers/gpu/drm/meson/meson_overlay.c
+++ b/drivers/gpu/drm/meson/meson_overlay.c
@@ -804,7 +804,6 @@ static bool meson_overlay_format_mod_supported(struct drm_plane *plane,
 static const struct drm_plane_funcs meson_overlay_funcs = {
 	.update_plane		= drm_atomic_helper_update_plane,
 	.disable_plane		= drm_atomic_helper_disable_plane,
-	.destroy		= drm_plane_cleanup,
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
 	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
@@ -842,20 +841,17 @@ int meson_overlay_create(struct meson_drm *priv)
 
 	DRM_DEBUG_DRIVER("\n");
 
-	meson_overlay = devm_kzalloc_obj(priv->drm->dev, *meson_overlay);
-	if (!meson_overlay)
-		return -ENOMEM;
+	meson_overlay = drmm_universal_plane_alloc(priv->drm, struct meson_overlay, base,
+						   0xFF, &meson_overlay_funcs,
+						   supported_drm_formats,
+						   ARRAY_SIZE(supported_drm_formats),
+						   format_modifiers, DRM_PLANE_TYPE_OVERLAY,
+						   "meson_overlay_plane");
+	if (IS_ERR(meson_overlay))
+		return PTR_ERR(meson_overlay);
 
 	meson_overlay->priv = priv;
 	plane = &meson_overlay->base;
-
-	drm_universal_plane_init(priv->drm, plane, 0xFF,
-				 &meson_overlay_funcs,
-				 supported_drm_formats,
-				 ARRAY_SIZE(supported_drm_formats),
-				 format_modifiers,
-				 DRM_PLANE_TYPE_OVERLAY, "meson_overlay_plane");
-
 	drm_plane_helper_add(plane, &meson_overlay_helper_funcs);
 
 	/* For now, VD Overlay plane is always on the back */
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index a99aca2fff2a..4fed797916ae 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -486,8 +486,7 @@ static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
 static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 					     u32 format, u64 modifier)
 {
-	struct meson_plane *meson_plane = to_meson_plane(plane);
-	struct meson_drm *priv = meson_plane->priv;
+	struct meson_drm *priv = plane->dev->dev_private;
 	int i;
 
 	if (modifier == DRM_FORMAT_MOD_INVALID)
@@ -496,7 +495,7 @@ static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
-	if (meson_plane->index)
+	if (plane->type != DRM_PLANE_TYPE_PRIMARY)
 		return false;
 
 	if (!meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) &&
@@ -525,7 +524,6 @@ static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 static const struct drm_plane_funcs meson_plane_funcs = {
 	.update_plane		= drm_atomic_helper_update_plane,
 	.disable_plane		= drm_atomic_helper_disable_plane,
-	.destroy		= drm_plane_cleanup,
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
 	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
@@ -613,14 +611,6 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 				   BIT(DRM_MODE_BLEND_COVERAGE);
 	int ret;
 
-	meson_plane = devm_kzalloc_obj(priv->drm->dev, *meson_plane);
-	if (!meson_plane)
-		return -ENOMEM;
-
-	meson_plane->priv = priv;
-	meson_plane->index = index;
-	plane = &meson_plane->base;
-
 	if (!index) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
 			format_modifiers = format_modifiers_afbc_gxm;
@@ -628,36 +618,40 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 			format_modifiers = format_modifiers_afbc_g12a;
 	}
 
-	ret = drm_universal_plane_init(priv->drm, plane, BIT(0),
-				       &meson_plane_funcs,
-				       index ? supported_drm_formats_osd2 : supported_drm_formats,
-				       index ? ARRAY_SIZE(supported_drm_formats_osd2) :
-					       ARRAY_SIZE(supported_drm_formats),
-				       format_modifiers,
-				       index ? DRM_PLANE_TYPE_OVERLAY : DRM_PLANE_TYPE_PRIMARY,
-				       index ? "meson_osd2_plane" : "meson_primary_plane");
-	if (ret) {
-		devm_kfree(priv->drm->dev, meson_plane);
-		return ret;
-	}
+	meson_plane = drmm_universal_plane_alloc(priv->drm, struct meson_plane, base,
+						 BIT(0), &meson_plane_funcs,
+						 index ? supported_drm_formats_osd2 :
+							 supported_drm_formats,
+						 index ? ARRAY_SIZE(supported_drm_formats_osd2) :
+							 ARRAY_SIZE(supported_drm_formats),
+						 format_modifiers,
+						 index ? DRM_PLANE_TYPE_OVERLAY :
+							 DRM_PLANE_TYPE_PRIMARY,
+						 index ? "meson_osd2_plane" :
+							 "meson_primary_plane");
+	if (IS_ERR(meson_plane))
+		return PTR_ERR(meson_plane);
 
+	meson_plane->priv = priv;
+	meson_plane->index = index;
+	plane = &meson_plane->base;
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
 	if (ret)
-		goto cleanup;
+		return ret;
 
 	if (index) {
 		ret = drm_plane_create_alpha_property(plane);
 		if (ret)
-			goto cleanup;
+			return ret;
 
 		blend_modes |= BIT(DRM_MODE_BLEND_PREMULTI);
 	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)
-		goto cleanup;
+		return ret;
 
 	if (index)
 		priv->osd2_plane = plane;
@@ -665,8 +659,4 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 		priv->primary_plane = plane;
 
 	return 0;
-
-cleanup:
-	drm_plane_cleanup(plane);
-	return ret;
 }

-- 
2.34.1


