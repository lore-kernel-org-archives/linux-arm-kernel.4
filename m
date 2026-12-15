Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACC8606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09TwzQrR;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IZ8cUMT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=; b=09TwzQrR+DpipZ
	fIK1TBJPnlnQbhsqCEvEoirBTXCCZPaWQuXOyr1YpmdtnfCzlCRhBVJNtPhUzSwFvzJMlfHpTSA63
	qiOQ38JdUYInliQgPyz5bnoEO439TQJjAs+NT970cx8KZ8S/f5KmCvGYM+9loXvJQJNuZJZDdKqij
	qJKnXmRO6Urpu3RMvid7v3Adizld9WFU3hEcys9d8ZVaqnayjcXu4lZMc34jiM16r/TMJKrUYqAWY
	T5nyOMu5rNAj0Qr3Na8MYshNvwiZsueJs2iJOKd5j+WYI64ztESIeNQXenKXFm9ujnIaeOnTffUfC
	6OoO7cBwoKYH/OI1zurw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtp-00000009n0O-2wJZ;
	Tue, 15 Dec 2026 07:24:37 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtk-00000009mxX-34cv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:24:35 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so170963a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319472; x=1797924272; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
        b=IZ8cUMT41yOMMttqH/LXkxzYl/YJNTMidlJ9aJBALyb6IQlr5yFkvU2GpJO+yDqUuV
         PKZKONfjv97rWgRlBAtA2b33wYBp4quMx2KD4NsXyyZAw+7T9hBPVHFQA/UetrUEl/Am
         d9iDugxOHe6xgEfd+sef4XLDPFw1bquhmvaOA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319472; x=1797924272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
        b=T10/Wk+sDoBcueNI3mhk+uVrlXRgL50SX4D8WiRgMmT/1PGfPAsWwB/pXx48saln8C
         KhYntqrBq95kZ7DAyyLuu6d/mJ/b+Fxymi2HoRMokB+kQiI3CP+gPAH7C6JGZOmTUWBn
         IJYRRd4o4Ccu99fgZE+m8m8vq+73EG05fU3eicE1UELLSrq+Mm8s2IoAZL+b4lGwHrD9
         yBu7nej1g+lS6isD3p3UTDjcdIn5/KzUdDWV0FJkpT1m+j57jHFgZShxOvFaBxAL+dzP
         fcMiwCF5JOPKFi0kzN4K5ssTYqDykk9NQC/qiaZOuX99vEpBWbBwY05uW2E6fKHhGbxW
         ZXXg==
X-Forwarded-Encrypted: i=1; AL+hErEssFkuMIC9jNPs47DvcneyUAaAY/7lymN6ppZvcVVPmBAE2x5dVsOBMMgut/NzU1cZhdLP1xykmhHk0OGgpkLt@lists.infradead.org
X-Gm-Message-State: AB4q+uGNc5B3W30OD1OA0WSqpQ6E51Mfj76dxMhv0qN/VfOwpejDno7q
	yurifJUGZpwCq4glK3gy22cvxQNKwpOn57/kqYTdGQJR2YKcvUFOYzimo/2Lq6LYTQ==
X-Gm-Gg: AZFdTZdlLXJ/TSn4JKgzQtccs0mAoqZso4ycFbixjWv8THE5tvlURm5JRvL0LfZlyPw
	W+z3Smoum9F+lAg31HsABHdx8W2a1/n7bYgVA189AAE/yr0XaL2t21b+/ZJqz0tOkAC/mnw1hz7
	oo/eb1YM+ToqXgrqxKgkp/w60PEbcaqxEB5Kahd0tWVCgCR2fMdL+H3OhX+sNd+TTeDH71pV2SA
	Ify0xxORQmsHIuGVSAUnp88ldD9/8/bhKbhQGt9TFU39OaHUniiqtjXfM7Xmd0AHyT+h4Kn4pGX
	FliSZszrnqXSOcUagY00jWiJNhFxWZF0qrpM3vkKbjHdieCeLcTLQxuUsMVkkL+zVk0l5T72wx1
	QEVgdNU2PFez7giKliQ+cDikjh38PSMe5gANX4QPqNo/bD+PT3XCUkMXnx2aQr+j53cET5L9BDr
	EA1uXphPuxtwgmb67890/bG4gGzTnZh+97uat4UdEGnfP48CTStmv1ZXf2WPqM06gSTI7UnkLQY
	uBeo5kDtwQTcblNGOWMkw8sR3+5kLlzHXrw2f4D2jS1Yjs44yy/LaTFbrzH4pQ03B0ekIZ6rWqv
	gDXjoVMyAOr/2CyGBYZf/gdckCok2CqQ45+brudLWaLHOqAtuCQ1hzCUcT+te89HHWLIUy9gIqN
	8kFEQRA==
X-Received: by 2002:a17:90b:1dc7:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b9314ac83fmr1118012a91.35.1797319471751;
        Mon, 14 Dec 2026 23:24:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934bbbedfsm2355789a91.12.2026.12.14.23.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:31 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
Date: Tue, 15 Dec 2026 15:24:13 +0800
Message-ID: <20261215072415.2975393-3-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_232432_784495_A7701D01 
X-CRM114-Status: GOOD (  14.24  )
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

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- hdmi_atomic_check() can replace adjusted_mode with a fallback mode
  from connector->modes whose interlace flag differs from mode->flags,
  leaving MXR_BIT_INTERLACE out of sync with adjusted_mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with concurrent updates to other bits on ctx->flags
  (including during the initial enable after boot, since exynos_drm
  does not call drm_crtc_vblank_reset()).

Move the MXR_BIT_INTERLACE update back to mixer_commit(), deriving it
from adjusted_mode->flags with atomic set_bit()/clear_bit(), and switch
mixer_enable_vblank()/mixer_disable_vblank() to atomic
set_bit()/clear_bit() as well so all runtime updates to ctx->flags are
atomic.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 0df5e4acf584 ("drm/exynos/mixer: replace MXR_INT_EN register cache with flag")
Fixes: acc8bf040c39 ("drm/exynos/mixer: pass actual mode on MIXER to encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 5da871e5ac9c..840d6911043c 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -512,6 +512,11 @@ static void mixer_commit(struct mixer_context *ctx)
 {
 	struct drm_display_mode *mode = &ctx->crtc->base.state->adjusted_mode;
 
+	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
+		set_bit(MXR_BIT_INTERLACE, &ctx->flags);
+	else
+		clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
+
 	mixer_cfg_scan(ctx, mode->hdisplay, mode->vdisplay);
 	mixer_cfg_rgb_fmt(ctx, mode);
 	mixer_run(ctx);
@@ -916,7 +921,7 @@ static int mixer_enable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return 0;
 
@@ -931,7 +936,7 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return;
@@ -1094,11 +1099,6 @@ static bool mixer_mode_fixup(struct exynos_drm_crtc *crtc,
 						MXR_CFG_SCAN_HD }
 	};
 
-	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
-		__set_bit(MXR_BIT_INTERLACE, &ctx->flags);
-	else
-		__clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
-
 	if (ctx->mxr_ver == MXR_VER_128_0_0_184)
 		return true;
 
-- 
2.56.1.987.g2ec0ab4260-goog


