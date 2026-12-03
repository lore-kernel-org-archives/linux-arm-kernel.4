Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F63E606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EjGdUveQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:To:From:Date:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gvcIxM+AhvYczmBwZT2+FZMld/P+64Jm32Rh3BgoNWE=; b=EjGdUveQTqsPsjoCEuAZPKQ9MW
	8igj5GMMxUIRO/a9JAH0uCaw83uAYW3rD+sDiLL3uptB84ps/KX+q/H1ExQy599LN8pAGYMsFJiav
	mRHo5C5RiNQ+E51D6ixVizQg6T4iVAs2Inj8cLHolSFKCvRRf0s2+0nX1uuZFmzrokj9dXkbc30cS
	uS5ZXFrYsmMzZXje/8KfUXFnQ8rMDVspJFBrAfWKM70X6NZdHz4aJ774MaHp2J9Bc5qtadh5933O2
	zBHbyBvNiZAl38GCmAxAsyNCDUoRmYHz9Dp9VGp3lIw5oI+pcsXv1/R316ecr9xyktxDgtHhPGpGY
	hj5fCwPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7xY-0000000Eyxr-19kX;
	Thu, 03 Dec 2026 14:38:56 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7xV-0000000Eywr-1mYi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:38:54 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xZ6MP-000000003HD-2rzy;
	Thu, 03 Dec 2026 14:38:45 +0000
Date: Thu, 3 Dec 2026 14:38:42 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Samuel Holland <samuel@sholland.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: [PATCH] drm/sun4i: mixer: Disable layers of detached planes
Message-ID: <bec35b18caaf6ae11c56ca49e2bbd7666a9f6367.1796256748.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_063853_463226_4F7EF8BA 
X-CRM114-Status: GOOD (  15.67  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to
atomic_update"), only the atomic_update() of a plane disables its layer.

The driver commits with drm_atomic_helper_commit_tail_rpm(), which skips
the planes of an inactive CRTC, so a plane detached while its CRTC is
off keeps its layer enabled. When the CRTC is enabled again, that layer
scans out the last framebuffer of the plane, which userspace has freed
by then; on H616 this shows as a flood of IOMMU page faults and a
corrupted picture. Disable the layer of every plane which
sun8i_mixer_commit() finds disabled.

Fixes: fc9b4e3b78d9 ("drm/sun4i: mixer: Move layer enabling to atomic_update")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Disclosure: Issue found by LLM after being observed on real hardware;
LLM has also proposed the fix.

 drivers/gpu/drm/sun4i/sun8i_mixer.c    | 13 ++++++++++++-
 drivers/gpu/drm/sun4i/sun8i_ui_layer.c |  2 +-
 drivers/gpu/drm/sun4i/sun8i_ui_layer.h |  1 +
 drivers/gpu/drm/sun4i/sun8i_vi_layer.c |  2 +-
 drivers/gpu/drm/sun4i/sun8i_vi_layer.h |  1 +
 5 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun8i_mixer.c b/drivers/gpu/drm/sun4i/sun8i_mixer.c
index dbde80b320808..9e8b43a0c622e 100644
--- a/drivers/gpu/drm/sun4i/sun8i_mixer.c
+++ b/drivers/gpu/drm/sun4i/sun8i_mixer.c
@@ -251,6 +251,14 @@ int sun8i_mixer_drm_format_to_hw(u32 format, u32 *hw_format)
 	return -EINVAL;
 }
 
+static void sun8i_layer_disable(struct sun8i_layer *layer)
+{
+	if (layer->type == SUN8I_LAYER_TYPE_VI)
+		sun8i_vi_layer_disable(layer);
+	else
+		sun8i_ui_layer_disable(layer);
+}
+
 static void sun8i_mixer_commit(struct sunxi_engine *engine,
 			       struct drm_crtc *crtc,
 			       struct drm_atomic_commit *state)
@@ -287,8 +295,11 @@ static void sun8i_mixer_commit(struct sunxi_engine *engine,
 				 plane->base.id, layer->index, layer->overlay,
 				 enable, zpos, x, y, w, h);
 
-		if (!enable)
+		/* a plane detached while the CRTC was off missed atomic_update() */
+		if (!enable) {
+			sun8i_layer_disable(layer);
 			continue;
+		}
 
 		/* Route layer to pipe based on zpos */
 		route |= layer->index << SUN8I_MIXER_BLEND_ROUTE_PIPE_SHIFT(zpos);
diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
index cf66f676824e6..97c2cb0ae548e 100644
--- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
+++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
@@ -26,7 +26,7 @@
 #include "sun8i_ui_scaler.h"
 #include "sun8i_vi_scaler.h"
 
-static void sun8i_ui_layer_disable(struct sun8i_layer *layer)
+void sun8i_ui_layer_disable(struct sun8i_layer *layer)
 {
 	u32 ch_base = sun8i_channel_base(layer);
 
diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
index 1581ffc6d4e5c..3ff972ef5225b 100644
--- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
+++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.h
@@ -55,4 +55,5 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct drm_device *drm,
 					    int index, int phy_index,
 					    int plane_cnt,
 					    const struct sun8i_layer_cfg *cfg);
+void sun8i_ui_layer_disable(struct sun8i_layer *layer);
 #endif /* _SUN8I_UI_LAYER_H_ */
diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
index 6b19fafd50ad3..28c5b1c2b80af 100644
--- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
+++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
@@ -20,7 +20,7 @@
 #include "sun8i_vi_layer.h"
 #include "sun8i_vi_scaler.h"
 
-static void sun8i_vi_layer_disable(struct sun8i_layer *layer)
+void sun8i_vi_layer_disable(struct sun8i_layer *layer)
 {
 	u32 ch_base = sun8i_channel_base(layer);
 
diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
index 29cc5573691f9..53bb0c58cc879 100644
--- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
+++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.h
@@ -60,4 +60,5 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct drm_device *drm,
 					    int index, int phy_index,
 					    int plane_cnt,
 					    const struct sun8i_layer_cfg *cfg);
+void sun8i_vi_layer_disable(struct sun8i_layer *layer);
 #endif /* _SUN8I_VI_LAYER_H_ */

base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
-- 
2.56.1

