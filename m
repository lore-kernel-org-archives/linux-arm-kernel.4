Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC80606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B2s5Vay/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d2Emyr8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=; b=B2s5Vay/caoY2K
	zY7usMQ0wEI1n5z0qBUrQqXTyKBWElclpt6xRTjG+yC68MYW+H0/A30tM7313Co7CBP12j4Sh81u5
	z9hCdrwCfWsh0upxoJfEuTLSnfFWn+HFASgPdlv1b5vWRZm125VldLAJC+uZ6Etm6rVACr/b7x5fa
	Abg9eHc2or+mtXEExr6p7QoRcYuutMeyfXkd/yWcWQVCLjyMB0yz5NHVWTceR3no+hJi7OfPkmloP
	0bnZjxxV6bur1UcrcUHbuiRH+TEQgf2fif4He0nyCNd/Yr0cZgHmmCV/aQQ56EKfVN8C+y/VtAmYg
	C0omW5y4RINMOK+sohag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONm-0000000H39R-3UNw;
	Fri, 04 Dec 2026 08:11:06 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONj-0000000H37c-21dh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:06 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso496328f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371861; x=1796976661; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
        b=d2Emyr8Kaf/j7YQ+hmLBjJGcYWrFEkpXXo6RxWaBJsjFyiq3virNIK75CyJGozCT5r
         nrdEIJ9RU8F5YQQlgi+iCWZ10LYT/5XiGks/4fQi3+GmzRdp2hpy4mdKotbK22OGpxtV
         sDZ1TTOUgkGwvFuTbbmgMCV/j4IJbgiYrPzBbvoiw6dKNYMqoYUw0THFIfcVoe3jCQ9k
         scibShOnqq2vDnN5st3f3usYDyDd7lqQruKIuKbeC1Je+cy3+94+W45KyewedxGVNdXG
         FS4d5i0Phgj+VR0I4bb4YD5HTnJJhPv0z8xPDtQQgePBR+XBz/zTUaR632B1oEkRycKo
         UeAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371861; x=1796976661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
        b=iCmIyCtqNW4B8aXl3nakiUgMnc5TUDKDAnW2EyET8PlYT3WVvju+3R/MOwscMQD7N5
         ptGfK+iU3HrBjE9iC1+di+RrLBfsmmDawDzQp7Gb8SBToIkWxANB1PqyJifigFk+J8Ry
         I/FZvy/O7sPSJI7T99+DkqH1NIWixF29CSN1S33p2/Syo/l5/akOxC/0DUDa3HR2eGXu
         AFY1byA6LNhOTo0uAuJM4d5XygYbnOeyuGroae3gbwwgOFRzlpdaXVD4Vimnmdpsp9il
         nmBURdcy1O6grrNhxpWNKF0OC+M6umHu+Gt5ftfxhcCGeWypR2TvGG+jP2jdX0kFUygc
         ccow==
X-Forwarded-Encrypted: i=1; AL+hErFO4+Q4mARqiSURtdDbb8531BR4MeLwgS8mncNgRpUuzVk2DXj8inCrkXWPj0KBuK8hnrpWiKRSaZ0OjsZzwKpX@lists.infradead.org
X-Gm-Message-State: APuU4Z/X1aCeI0mO+NWme+/q9wpVjoxPAxUY7f0re53NEUc+U7wVp3QG
	79yO+4uALGgZFJ8dBqkAhrF3RE5xowiH/fNvzhVrQgmv4L7oyHsuSDOBSESylHL00dk=
X-Gm-Gg: AZFdTZejMzfOXVaH/acOojihTOz91o4wtK7jdOeOBEJapC+3NA4OePwQY/7RIs/iqwk
	qq7B65sG4w7LcWONg6ZKl2P7yV+938uhZimyQ8OqetxAeVrOppXuXvf+qY2e6k1jyZw9Bk8HpVS
	uXjwx2i1Hi/ATLnGt1ECSWnmOFz1hbPpth2auf6bsj6KfhYQZ83X6e0omk2ohR/876tN5HwPxRZ
	H61NeWTprqmFG+bmvTA5nDDay0TtUNJ98gOc/Ijkfwh23ouxHxpQdWhYZRZJIey9rECVm+rdfvY
	dz3TPh/bAsDTfHFE2l7FhEP3TbLEAEVOSX+yX9eIZMUTAKBxlsE4QcECMEmWBFCKhUDOzOWu7p4
	eRyXLMHqe70EJzAoea+q5aRudsRVl9jS6jLIDiMUcFvbzp333EhUj930HZoa4GDg+O/J1KcCDZB
	Ar61V4t1x2zoAl+XfCgCtIvSlV4QXTNLEaR3FD/1O5q+b1SP0e0hVulM5C1U8XiR1n9oPcTV9BW
	ifA9T4nDtUDOQY0LXWhGJOu7zZmIXEUW98G8BBEqAtVY0gcaKTiExLkBeos6q6ehVN/SQ4zSLZI
	3WjxlyHfnBf8C4RgqDjc41Fz+PO0IdLkj1OSRHPXNuqRj3II8Fc=
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4d1ead4f8b9mr2518330f8f.38.1796371861627;
        Fri, 04 Dec 2026 00:11:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:01 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:02 +0100
Subject: [PATCH v4 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=2590;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3IbULi5BZthASJS7eKek8t7j+MRvPpSCr8G7p+qQBXE=;
 b=FIId/vPB43yQjFVCsZ7L7NQe39Oaa0towRZKjx0ONWtLjfaLWay1NPGg42a9CW3Ban22osYBn
 P2Ie+Tv0firAu+wVFRzFzScGxnD89qFQZbCLQruQ4Nli+9xBFwptVnc
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001103_784202_A61CD239 
X-CRM114-Status: GOOD (  13.89  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Reject unaligned scanout addresses, since the canvas rounds them up and
the AFBC decoder requires aligned headers.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..30afeadc7e01 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -77,7 +77,12 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 {
 	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state,
 										 plane);
+	struct meson_plane *meson_plane = to_meson_plane(plane);
+	struct drm_framebuffer *fb = new_plane_state->fb;
+	struct drm_gem_dma_object *gem;
 	struct drm_crtc_state *crtc_state;
+	u32 alignment = 8;
+	int ret;
 
 	if (!new_plane_state->crtc)
 		return 0;
@@ -92,11 +97,23 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	 * - Upscaling up to 5x, vertical and horizontal
 	 * - Final coordinates must match crtc size
 	 */
-	return drm_atomic_helper_check_plane_state(new_plane_state,
-						   crtc_state,
-						   FRAC_16_16(1, 5),
-						   DRM_PLANE_NO_SCALING,
-						   false, true);
+	ret = drm_atomic_helper_check_plane_state(new_plane_state,
+						  crtc_state,
+						  FRAC_16_16(1, 5),
+						  DRM_PLANE_NO_SCALING,
+						  false, true);
+	if (ret || !new_plane_state->visible)
+		return ret;
+
+	if (fb->modifier != DRM_FORMAT_MOD_LINEAR)
+		alignment = meson_vpu_is_compatible(meson_plane->priv,
+						    VPU_COMPATIBLE_G12A) ? 64 : 16;
+
+	gem = drm_fb_dma_get_gem_obj(fb, 0);
+	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
+		return -EINVAL;
+
+	return 0;
 }
 
 #define MESON_MOD_AFBC_VALID_BITS (AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |	\
@@ -363,7 +380,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


