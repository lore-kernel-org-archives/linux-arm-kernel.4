Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A671606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3WVdkAX9;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b+xnUbUX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=; b=3WVdkAX9AQ727I
	fN7OS7EX/oj2bU1xUj207mnFHgeB5nHxrzTzFn2GCES/h0RI5rNjasZfOfY4SXa/YZAcDDmHvs9ML
	fpCGhwNcJiLzJ71LVkNDwv9zj0egqk43owayPjKiiPatvLxp7+XEbw4IFfhZ+kFIDEGJxZDckT41M
	e10yWy92uAK8ppSX/lQx0t5kqp0RRVUhqPRNeVU3dro6wwSGww/9VE6r88QGCvKAtdRFuOf6FZAio
	f2IudRoqAPvdUiQ0wc3KG6O1eRHCTV/E92lfza1JJL/rSsAfvWbPlWwwaCDnAHO2iJImKNX/izDTE
	Pr+MMNWarXmON/ADhnTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkex-0000000CzxL-2Q8A;
	Wed, 16 Dec 2026 08:46:51 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkeo-0000000Czqd-22Ji
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:46:43 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce1c01e6581so1266394a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410801; x=1798015601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=b+xnUbUXEzBG7y15sGVLsVzcxiwlzQA1Z7Vc64PhydqtENCLVJesb63nOur1As/KOG
         hSmF9fHwyL96Cc/xM10zjjC4QvDFU6wBxaA7AaI/bXN/n4U1VuLmofFLKjqfH9Tr1HC1
         q2GNdp+zoXQOHbf3+t1wqLn0r4XhBTWB+GLH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410801; x=1798015601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=sbaekJT6muVoth7Jt191ff7ECObfGXqi/vXtJWlDyaIF0EGlD7bHtpnOw/gGE0Pj+5
         foK237nieh1MRb+v/ZytEDId0PGBUbs2Zic1vnpvSgZVdqzwfsMCu4lXE60LIEpOYJtY
         +y8R13PCz7VPvrMkjd0KVwd3eYfmLAFSAQlRWwk2P3W6WkeQurp/JL99cTQbBtKERH90
         BlrsdMb4sWj4HZc8vn74dGT8/supqCTEDzDN/jB7lOYnJTVhi5a4840v2Pp/tWrHzn6f
         OBZjARUi8r2PTWAz7rvMB+ksTi1YnsPSUrHVUCl3l8wzassdd7mNzUIXp2n/veTuzW2J
         Ru6A==
X-Forwarded-Encrypted: i=1; AL+hErHHnpyqv7tCeOlMJJBgwp6AWdoVP8Hm5R9OK3tkLf2jRFs0udm1a8zsSxivYOFzp9swBgE8//YQ4v02nYgKhXvt@lists.infradead.org
X-Gm-Message-State: AB4q+uHEbvgdJd8AmGtwEWbDfpx30oja0xZLhgBI/IUyNOAViwcdtp7C
	L4SCp3VPx+lmMzotpQ8ClKe4a4lWGamF+dFWDWSKgiRzbrFouNiqTiPhK+vZn/rtKA==
X-Gm-Gg: AZFdTZe+MWjo7M5h/OuVeNx7aUIRSNIYm89sCujvdZID250Deyk95BEuXYeuAaK+cgm
	0pYUsSTBh63OXkQCZ7rZ7vSRsFpO/569w98u1ud8G7vu3lXvNwdGfv5CQUmCXZPC4FHS0RLRw30
	RYpmqaiG6X+oFMGMIuDbsSN3W8OFFVcYBwaAbKgKe0UzTxQWkydVMD5hXEf5yxrLl5yy1qzMw3y
	3p9dwVROJA1MGrCX+U64oFvL7VVl1b6PI/jsFGqiAQHGeAYrew5iDpOqw56CqOat8UGq2nmcXpm
	sfjtwx0K7k5fpQ8Nsm9KclFMmllhFWBE506r22MUI4Gy8JF9rV8GmqDAU37BXeBtT2QvrIAOK8V
	i079ul3/JcwnAZ4Af+RNuQavYnDMMdDa4b8sA5WKYY3Vc8f2UDRX+1O5WCFwmKBvqQlApH87/CO
	Pi3yWM8ZlemEQ7vW4JaSFgw2nF+DE9jow2eUtDMj92k6egpPOsTdbkzc+w4UYt67gbOergELT+X
	yNFW6AaZq/orMU64Sk1Z0NfcjiiZ8AYRuctfPdr5e2p7z+bmxstgSwLo1iLaKs5mbT0AIIqEKDd
	4u+hXcbmbvqMOCIfame8WVr4VLSkCh3hR18jvVMGRXIkkZg/iPPT+ipkzr/jyCi7Ryfmwg8ZO6J
	+SpoNLg==
X-Received: by 2002:a17:90b:2704:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b945e67672mr1963705a91.3.1797410801335;
        Wed, 16 Dec 2026 00:46:41 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94580ca11sm2192807a91.0.2026.12.16.00.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:40 -0800 (PST)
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
Subject: [PATCH v2 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Wed, 16 Dec 2026 16:46:20 +0800
Message-ID: <20261216084621.861491-4-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004642_529983_DC591CD7 
X-CRM114-Status: GOOD (  19.25  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In interlaced mode, vp_video_buffer() enables VP_MODE_LINE_SKIP (a
stride of two scanlines per field row) and programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing validates that the framebuffer height is a non-zero
multiple of 2 * fb->format->vsub (4 lines for 4:2:0 formats NV12/NV21).
When fb->height <= 2, the chroma plane has only one scanline so
VP_BOT_C_PTR points past the chroma buffer (and fb->height < 4 leaves
VP_IMG_SIZE_C with fb->height / 2 < 2). Similarly, when fb->height is
4k + 2 (such as 6 or 10), the chroma plane has an odd number of lines
(2k + 1, rows 0..2k), and with VP_BOT_C_PTR at row 1 and line-skip
stride 2 the bottom field reads chroma row 2k + 1 past the end of the
chroma buffer, causing out-of-bounds DMA reads or SysMMU page faults.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than, or not a
multiple of, 2 * fb->format->vsub. Requiring an even number of scanlines
per plane ensures both fields read an equal number of lines and stay
within the validated GEM buffer bounds.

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
 drivers/gpu/drm/exynos/exynos_mixer.c | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..4086bf0bec0d 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,46 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+	unsigned int v_align;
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
+	v_align = 2 * fb->format->vsub;
+
+	/*
+	 * Interlaced VP scanout sets VP_MODE_LINE_SKIP and programs
+	 * VP_BOT_Y_PTR and VP_BOT_C_PTR one pitch past the top field.
+	 * Require the framebuffer height to be a non-zero multiple of
+	 * 2 * vsub so both fields read an equal number of scanlines and
+	 * never read past the luma or chroma buffers.
+	 */
+	if (fb->height < v_align || fb->height % v_align) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u not aligned to %u for interlaced VP\n",
+				  fb->height, v_align);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1169,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog


