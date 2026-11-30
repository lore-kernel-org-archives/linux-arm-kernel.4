Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713E8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WVQooMwq;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RY2gj2bl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=; b=WVQooMwqV8YEnz
	x0YSvE0/a8bIqqHN4NyoqqeujB01JLeYsaUhB7ipx4YSKSmUul4DUQIlL/z7Aw9OPiF1bTSaMpdZx
	zIZzeLvGkPdBv9ZG/jSkapsUtOrnGt+4ty+cjle7FOUGrSV7qcJ8lPJAScZmgbRRN8j6P/Ohpam88
	d153AABJoezji+XslMYzbG5eOncfHCeyzmmbDRE8qGkEZfvLmoSF2+8rahqwS0d8dwiAMwb8pdAd7
	0jwKoiE1SOlv8My9ueEHPJ//ERG750TIYcD1D2eFBbeTvBSW6sXhuf40m8fQ8FOc0uSUrJegb7oT+
	eaWuuUS53aW8evIyVhxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Ol-00000005vPy-0iju;
	Mon, 30 Nov 2026 21:58:59 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Od-00000005vJy-1i5t
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:58:54 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso105786305e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075929; x=1796680729; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=;
        b=RY2gj2blRKGIjcXQeDomWW3tCSKWt3BWnL9f4T6Jdp8Dt4DO//qpCtk6qSMjtEy2Af
         yU6JG3DTBHgHKkIdh6Gg9sPe2DDSrPCuEfHlpU1FygrAkJ1v3h8kUu/vzfd9KFxVnJHU
         Jjaf6XxIDom2O9qrt3/OSsL57vUk7CtPwESRKguW67cOqqXZRVYUFIuY3KTAkMW5oQld
         gFfpamOM1DPY2MEXaq5PZz0CAFiJSw0AYNulB16I+N2CkCe76yDPm8NwWbQoHc/wEz+r
         vu1xOx2goctsGQ+fbxj8zU5cuMfQ3jlmOJp6wTsgb36tDr7k++yCEV241gqy+U843rOi
         3cyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075929; x=1796680729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=;
        b=I6VRfmjyf8a1YJgLRrOgIJFceYyQaHImoXVgxOE4RF1jNHjaa/7ONwK0iS1o80Du4+
         dPxsIHtnorKrLLj6pk/wpL0Fduc5CNrc/hHthfs4uwR1cOCCinCM/WLkmMEujEGLdGb0
         3i14Uvw+/zA8u2WZlvfrG6cuNpFVj+/kRIeuYynJA2hfkGeyA20UqSaup8gCo51Gm1bj
         B4pFmNAGj7yv78DwAEHP9oxjq+8gsLo50+4zZlGkJAQPuR5ziX3EcwUiaIs8tdcQBgpL
         AZECVPy/P5anQw0ZtNkKIzfXD00FXuVGrkzjZq202SuLZjZ0cG73bDdlc7oOGRQJytR9
         ri1Q==
X-Forwarded-Encrypted: i=1; AL+hErE/sKkHQsYv5wEa7D5cIFn4yFthQ5af2VPeP0piVWeoyXS2iVPzBvWEhKO3ra0RV9VVD+be8VZYl5gmCHvALiKY@lists.infradead.org
X-Gm-Message-State: APuU4Z+zvLfs1QtKioYkfqPtGxkeUL1mL123bxjq8/BlYl/Ji9RRoP/A
	dcM+u3MgwBL7PscgEqUTBKpbRL6pfPfBJ5g2bKEXlLWqX3PMkdKdsPqx7qFLXwLtP6lUCFQwJPI
	4LUB1
X-Gm-Gg: AZFdTZfMBhu7XwLsDUTCy0n9s8NdF5JVn7ZfNjBZbjHQGs3bAOP8sfkl3Y+09VoV/8R
	CqWKvXpObgOKfmLJlZSaFubKIiho2y+ZYaBMV8ksvMef9ZV5mCxh27gFLVN8WHEUNpfoL/PSxIv
	NShc0WuCOvCsv+kHi/yA/DYUY1RdqTuibuqEZvbmMuCdlL8wbj4YJg8Wn1mz77VG5n9cY8gEKK1
	5Y7EaHNPqIewiullh7LyuHl6W75gifpFWSO/BlQr/txrcljS6nJ5BEj3RfeuErXgGwqPJ2G9kfS
	O0xSce6cOzn1qtG8Z8uifXJnDnI8PTp7HEHf57hLiyl4i3rkSbJxGMVoAnDWNlJnfjfVEpE8Nms
	s1TesN1mW6IxhZGa1Fq4D/rSBeAc3INEmi2XiPD09OX7RyDV4RL9KpWiTfXv0Ns6NuxxZl0u1zO
	lJs+HFLEGggsnfiaijk1pL00AEevCJuMqdg6FWn1qUxi1Bt1osOzbjfwLvYkpXCy7cULUDLCjcB
	BMBdsEEWlHprv0FwS5N7R18ZbESKWn8NI5/Hly4IG+3knkl6KwgaerE50zrE/pIJBcbg7TJsBci
	xBAypx2aHbG4FS26fEaRDwDXhHjQotMGrLs01nB7zgx5rJ0h+Hs=
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr296996085e9.33.1796075929533;
        Mon, 30 Nov 2026 13:58:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:50 +0100
Subject: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=f1tDtREC0kCzfo4uGKAzy4ADx7iIahEw+ui+SHe8KH0=;
 b=03AGAXUbVsOc4L7hSVGccjIqQ9ZNmNyA90H7VKnyszpYiSgD5DUJGRZuRAj5jhCbA2fh5z2pO
 c8Gwznh0WZzBGEcijzo6u72CMqki5ABLLzzJ4hxO8K3u1jDIUCieesn
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135851_465966_E4854CC4 
X-CRM114-Status: GOOD (  12.04  )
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

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested buffer
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b80ad8a..639234d2f9d4 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


