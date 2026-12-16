Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC60606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uBIVP+HW;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XUem53ml
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=; b=uBIVP+HWGz1X/K
	wopykuhVPl2tgzDfQ5oPNkBTuKDTS963vrd9EzHc7Pg9/WKK9oav8ql0jKNKZ+rfNiAuoxNEmP+n4
	FGQMgigBa6TWgDyIm9Kb3icSTdCCaKwnTVK/Q3AS++sCnM3gM8LvvMgUpGCu5H1ZY2iDeEPbrXiPg
	gBbkzNdQhA7d55m/KWO2k1sA5HqRSFu0munQvQUovn93ka4Irqwz92S2DizqZECkDLgsjPwd917mK
	Ht1JV9Eci7ZnP4rBOpftPAdLnRcvGMTUPxABX4DJx4rMB8dxp0h79Y0wKjLFmT/7o+wF3X2J8WPNK
	W/IsG+EAAaRljQjYfANw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkeq-0000000CzsS-1rqS;
	Wed, 16 Dec 2026 08:46:44 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkej-0000000CznW-3UW4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:46:39 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8b2382bf051so923689b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410797; x=1798015597; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
        b=XUem53mlXNB1i5p4j8eBEjzpMsgXKAXGDsiA2ZKiEqDcIrgb3bGg9SaZWxBRD2Difz
         W7jzCiDHdBU0a3/vU1tmZqsfM145B9H+cqJmLT/JWbjPanlSSvGg7u//hH5uGEnprOdO
         Mz/tg8L11oZ4ivDFDC+fZszQHhht77XODhpJY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410797; x=1798015597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
        b=o4Z+D4u6Qeq+k92HuNRC9Cy4qQ1cn3AcCiRra3NKAddaYNhxZE6EAY1jhZH0gpKd4V
         msbgJUrmzdUHyB4EX8h2Vt2Zgx8sUQRGDj2rIwe3v8faOhXb1A75ktF9aq0Q9lslaehe
         EfIIa15px2q8UJ4Ep0d13aq5LzlVC6rpyFUICc97srCwEvGSj+/xxdXH7vP14GKeC/Z3
         QdDoNAab/Z3Ke7DSiKph6PWmlza6UUwKZBjUkWdjdxWwQRJJ5usQSmxEFPubMP8GNJYF
         pDGOmofo7V2vJ2tPUv+8DCW/A3X3VuYeRggLICWMWVCfXa1CHCFQ5UvI0tL3bjAS+J2X
         lwHw==
X-Forwarded-Encrypted: i=1; AL+hErH8sOl0P/9i0fKxN0XRqAWlnRBVPaJxU+m0Vj5CqT457RTnw153OMl7CTedwUYsO1/K3ldlCY8wdBPiJ+2U76+d@lists.infradead.org
X-Gm-Message-State: AB4q+uGq217APYbTPeesv0hxoHXRJ676SghEK1EQ7KSeDtdPlQB6nJOg
	XRlibQjPxh0FjjUabCpiCfWyph01v2rq3JqeZHnHKxS76Y3qZXLhP4aqsl/DhkIdLw==
X-Gm-Gg: AZFdTZdXWf7NxsuSa9hfYCW6I1u2ZKHesdVNSwfimEDCOeM4IGA9g3TvVob7QfMdjij
	ur/2MV9XHYGPJupPO7lYCcOUl8IzfW7maTdGGbBoujxu5M99NJT1fl4HIoR7aIu8dzi14z68dd4
	SpwRJqG7Yy/xx9U9uC7RFE49BTq4kt9eIcx1ROpe1F8UVqivA5QnTjNNQCLBmdwlkh8kxL/aFTO
	kJvSYqh3UEqWE9t3qGjJpy1FuHGMH8/l9TQfnFkSmWSLxmNxuL6jyvinUMXYXSYwPiOr6mj2M81
	kFqi4TH36tMYqa2IVgEDGyGPgnJcJEWorUT1xIJ7vrmdVkfYw4mgoEvL+Z8DXgMG4GF/yXfefEB
	WSY5Yhu9uLUeMmVdNMNHGuqa54L15Ap98EPR6AuhBuiCI5u1a1TPXgd2s9dsZkw7kmYeqxm2Hxf
	4Xzk6PPP0rvoXpDQ6NxOMFGymxHbzaiBU4JkooP6rhLxUUCQYA0Rol+IxPf788rwfqI16nLGrgk
	jvcLLGl/i3rD4CsvnRiHMsMt0u6/Q9YFkq0P/m9x+dO1zNhg4+TbdENkPpWxFF0Dq3nfgU3SL5e
	KuSForOvkvhe8a4AjUYnelcSL7wYpzPwEI9c0+wdqHSwkDNUP2d44fCVbW63uGmozjVDIMwKu7C
	x7m8JCJo=
X-Received: by 2002:a17:90b:1dcb:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b94c9896a4mr1157502a91.24.1797410796646;
        Wed, 16 Dec 2026 00:46:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94aefd74asm1710125a91.4.2026.12.16.00.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:36 -0800 (PST)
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
Subject: [PATCH v2 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
Date: Wed, 16 Dec 2026 16:46:19 +0800
Message-ID: <20261216084621.861491-3-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004638_128519_41B86EF4 
X-CRM114-Status: GOOD (  14.15  )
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

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- Inspecting the unadjusted mode->flags instead of adjusted_mode->flags
  leaves MXR_BIT_INTERLACE out of sync with adjusted_mode whenever an
  encoder or bridge modifies the mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with each other on an active CRTC, since atomic check and
  vblank enable/disable do not share a lock.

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


