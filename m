Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15119606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=20SlMaSG;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GP7E7+jI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=; b=20SlMaSGxd2iXc
	5Fc2IPCw0VbYHpwuUkzkSHV4st9+umC/ASptH6gNVMCtKQjLCWxU081cqkgO5Gljyhz87X0y2wys9
	bdoIgw659gfXn0OG2kNnkGaBWYYc5NFvIO1yiYxMgZNExXOVzQTkat88PkAp/TViNTj5PtGSZ82R7
	t9O+wpmGHlU74co8FicTFu5i75b8bvkkwDADIBgB7TaVgrBwwNjKwZn/Pcmzqw56aed8D06A2suZq
	uanUZUUrl41pvWW1LGB0qI+GY2WSu6SY+XDJsNtUP+z9qhR9gGV2SdsnBj2xFrnrdBxBfYFadVzBf
	Z7jQfFADgq9k1NnR+hGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtw-00000009n4k-3fkg;
	Tue, 15 Dec 2026 07:24:44 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMto-00000009mzi-491z
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:24:38 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so211787a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319476; x=1797924276; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=GP7E7+jILDhviULunS+8Im+dij/8JNnjmvhlWq7Za6Rjas8MKiJBslBrwYAxbYTbpo
         OtoJqOn3FF98nU6VKEAZtf4VxGNy1nKqQNAFN1781Ft5zYeb3bRYYOjMEybdHUgJlGFS
         LIQOGtvhub5glI9VtvGeZ5SXBwtEtDfPFktI4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319476; x=1797924276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=okvNxt8xXgThqUQApNF2MYWOLhFa48cDGZCL7B9ySrKVuh2voSNzveYoABLZxwy6jA
         NZi1l5fhmPb24LBpGbXTPfZGlizcpZFiX0gS+hjtBWw8Q/Kv5YG+xX2BGRTxzVdBGACe
         YYd//4AbjcIQAnACCQPrpW9/hT+4TdUlQ2vOd9v/s37gGg6cCvpeR5CO/+B6lzAHKV5S
         beth17InFXGUTm8b4QM/er5XaTcB8B0rLDPGQVR39MPWNpNL70Bl4/+sj5W2Lsz1yFWe
         5OyLJ8FDP6gGecpmotnGaiRbQtvQkJqZwyHg7Ejsk1Qd56gi+ooEmw8EAOeQc9h/ny6n
         7VpQ==
X-Forwarded-Encrypted: i=1; AL+hErHKK9l+aFtlba9xuf13J5uBi7nIqlBBokWFbsGue0bJZH1mp/XLI1dI2gCZvnS2+3zZOwd/pY9E9trkI/lYOP5d@lists.infradead.org
X-Gm-Message-State: AB4q+uGQcT1KEzRScZHn1uHJ2/WgeipF/Bg1K+qVppYktnbEO97LWlyZ
	Qz6gCHI4mA9/Q61e+eT4PQ1yJ0BQrAkLrqLyDOJ4un3/FnqsP3fe9TJdlWFSpYA5uw==
X-Gm-Gg: AZFdTZcJQFdGuloHuKrA3sJLP/TlJi9+LLwGjeGSn4TNP4Z54taUUhlfmSfsDTKTUiD
	vH/JPirI6Cx1WK8QP/2ifnUCP3+I4m+UfixzC+SYK/eO1VdOJRnt5PHjSCXkh+ukSkPsEdV3jRO
	GqsJjMD/DNV6Uk9PM9kiZsA/vmLYlLZPnOhH7EVmuRF/6yTiSgrpQQpVNu36PDW883yCE+6QTcZ
	V6wzW7G+gHO9Kn8nlumfj1BO6mS1bdjd91+xv1buUqHvQkeVl9iFGZWCj0CnJYMGSg52hGwlfRp
	6AvC34s/uEQzrVKqJKzfoBhsPKxJakjiskRtzpByOZTgb6kUgl0f9ivSZ3euZiNwjbQBNHkc1TB
	4Uss1Sv/Np6xuCiw/QYQmUtHo2fRfCQ6/+drUrfKYV8+KIFN8XZcLeb1+3t6vHc78vReSXJc49O
	bjVOUWQtgokOFjhGLPh0Cm6rEaV/tjuOWRgru6tM8VS4v6GwyHlTLSVK0wdKd2BsfBLVvydMg9g
	Cc28zntxsgzSREqPxK1ns4n/SPxDMM9QaKQLBrDA2AO5e6Frwxy0uyz0YGx7S9YYSS9nb2lSV5m
	LB+gjumhZewYnzgQwomSiXQvB9lJR6S/OiBcu7dWYvY32s9CatoxiZcu5wgQSeKlhNr4fGB+t/Q
	h7LEwBA==
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr7058522a91.30.1797319476029;
        Mon, 14 Dec 2026 23:24:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934b95e13sm2057261a91.5.2026.12.14.23.24.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:35 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Tue, 15 Dec 2026 15:24:14 +0800
Message-ID: <20261215072415.2975393-4-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_232437_035360_5E95F733 
X-CRM114-Status: GOOD (  16.81  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In interlaced mode, vp_video_buffer() programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing checks that the framebuffer contains at least two
complete scanlines in both the luma and chroma planes (fb->height >=
2 * vsub, i.e. 4 lines for 4:2:0 formats). A linear NV12/NV21
framebuffer with height <= 2 has only one chroma scanline, so
VP_BOT_C_PTR points past the chroma buffer and causes out-of-bounds DMA
reads or SysMMU page faults (and height < 4 leaves VP_IMG_SIZE_C with
fb->height / 2 < 2). When using drm_gem_fb_create(), a 1-line plane also
drops pitches[i] from the (height - 1) * pitches[i] + min_pitch +
offsets[i] GEM size check, leaving fb->pitches[i] bounded only by
UINT_MAX - offsets[i] and widening the out-of-bounds read to an
arbitrary 32-bit offset.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than
2 * fb->format->vsub. Requiring at least two scanlines per plane keeps
both top- and bottom-field pointers within the validated GEM buffer
bounds.

This fix and commit message were drafted with an AI coding assistant
(Antigravity / Gemini 4 Neon) in response to the Sashiko AI review
report. Compile-tested for arm64 with LLVM=1 W=1; not runtime-tested on
Exynos hardware.

Fixes: d84083268bd7 ("drm/exynos: added hdmi display support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258431@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..c10463389d90 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,42 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+
+	if (!test_bit(MXR_BIT_VP_ENABLED, &ctx->flags))
+		return 0;
+
+	if (!(state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE))
+		return 0;
+
+	vp_plane = &ctx->planes[VP_DEFAULT_WIN].base;
+	plane_state = drm_atomic_get_new_plane_state(state->state, vp_plane);
+	if (!plane_state || !plane_state->fb)
+		return 0;
+
+	fb = plane_state->fb;
+
+	/*
+	 * Interlaced VP scanout programs VP_BOT_Y_PTR and VP_BOT_C_PTR one
+	 * pitch past the top field. Ensure both luma and chroma planes have
+	 * at least two scanlines so the bottom-field pointers stay in bounds.
+	 */
+	if (fb->height < 2 * fb->format->vsub) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u too small for interlaced VP\n",
+				  fb->height);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1165,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog


