Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAC6606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vV3KH/x1;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=g3uDmznR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=; b=vV3KH/x1oMYsUD4eTBpfZv7BC8
	4VDU6EojefFaz8dOhmjDAyY4HW1twZCkzda/MSAFtEGUXM/HlZe2XTVJyACLYEKaQXHoN8jxtSaDY
	gXs4vVdOQcd2ro+m3+ccKNXgN/ub6E/Tf0HS6/jjJ3wRLrxIMqVQA9qmxRiMzWITxzhaICP7WkBL5
	AicntUbYQzDB3Yl6Naem+teygIRT0kINDDEdR8HAs+bmPpUYqXtQk43XVsQm8s2RLKWdNzRvdaKmo
	7Au604J10FzgwnHaugmtMZGZrL+8jtJKiTipNUtxVZm/sRlHaBVzLAlFQbzhh+Cg3OWWCBCkEf3bc
	eY3BM2zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtf-00000009mwG-240l;
	Tue, 15 Dec 2026 07:24:27 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtb-00000009mvW-3qui
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:24:25 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so200813a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319463; x=1797924263; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
        b=g3uDmznR3xIGoAjC/Ees/zzJIn8agWF5IrnIypYH0kFSc7CAipxBFa61jChKiZ5oJs
         DO9u3RwL7miCoZI4wb5EEMNSjY23c8Nl6oAEXNMzCd0rpHPolGBmX2GoFlG8KlZrUjAr
         xzIXUulUROPjmvkJizCq/8vubD6kjMvnjefC0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319463; x=1797924263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
        b=CM0cm+27gY7glqmYFSQVfeJh9z9zuDOXArTdP2ax64hQo1LgVpP/FHelU1rhgfTTdx
         PLwqEdoIDU6vGtfQLblOvIj83gIibQ1HFb5kXwrhWmo/xi0Y1DL81tVRL8tD4U5QaYBY
         FZlEnuATeZXk1cIhH7MetXMSy96Qe5B+jeB21zYUg+EzW8acj+CXVjADkKVNXNMMQyGP
         9MJci9/CG1p2sxsEvx3aFyGYRKSUZkQWWwEskeZ8k5pUFj+EI9ggLfjmOQ9+kWTHZz/3
         AFQ629G9NV2qpVltzhTvc4sCXsVUz3zjO9eWT9yT9ITiPSpYRluCoCyQP3P9NYN2cOyH
         wJbw==
X-Forwarded-Encrypted: i=1; AL+hErGRLSRiCE+rVKjFUrpU4TXO9J8m4R3X17JVd1Hl3732xtXlKKsipFWo2m5deNvggXV/AH7UqlkBQ8+8fN65XotK@lists.infradead.org
X-Gm-Message-State: AB4q+uHtvHCzUi32aqV06CUYJjlUPMTbSnuRu6fU5YhrGYqc6QCo/vUa
	TSPMxFWFc8e1aeygTCKSp3HM++Uub4wPrKjXQ20HvvrB1sGsyMoftt549XXoebtQPA==
X-Gm-Gg: AZFdTZc4+8h442gIU3nKkOVXHkF4k5+8NZXg9T7c3Y+EusSg8NiYGegnXpBw2StE3S1
	87qTA+EgOyHEWRI4Z0wNI1iZFXdlAcR304Inz667KDYewPGogOIMUhah7yCmGWnmuJHcDbEbgPi
	rGllLmjCQKimP3v/sQAUKU/g0qr/ZWwCr7n4Vcvk/mVv+ng1tQmBxMqN+1gQUt7VCREV09/QO6R
	Bic50IGI+XThxz9+H5P8NwmIzr+JqV07hZsD8QSdra3qLMIfA1wzUd2Yt3RytU/xx+Ku1ipndoQ
	TX+pah9ACBcqb4OI5Jg2Mdl+ky8Z/1xaPJxRh80lFcGPd/uIUaDu5w3G1aaAySdBX/iHc/cYzch
	qkxmVJYrQ4YVaIZvRSKTlaloCdauR9FrypKi0b5zAUz9/mKKGvHyc7Pn0/hRoQ1qMFsuFOVZry7
	LNij41WvZq9/Tht/EXqWXM8y902lcNqi7NeXRrLppRbsVvLyNEyC9Vp2w4RrCyUu6xr2m0liwLa
	ymjpz+spLazOxpL5aKDLQXuaeMi4WF/KO6v4vX4I99g9h5TqyF3uqv+cutO2ubpNA8WEuiAHEAk
	ZEB1oYIDAVjIHk36jA2BtxkqiQDZzAh/azRV006EsUIYE3WyABE7O2+IjI8hBF4Q5LsqZ/xe3g7
	2t4AjTnM=
X-Received: by 2002:a17:90b:1643:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b9314e8893mr1273023a91.58.1797319462534;
        Mon, 14 Dec 2026 23:24:22 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509cfbd50sm9803115ad.73.2026.12.14.23.24.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:22 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Tue, 15 Dec 2026 15:24:11 +0800
Message-ID: <20261215072415.2975393-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_232423_988896_C2C29B54 
X-CRM114-Status: GOOD (  14.26  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 converts hdmi_mode_fixup() to .atomic_check(), using
  &hdata->connector directly instead of scanning legacy
  connector->encoder pointers and returning early when neither
  mode_changed nor connectors_changed is set so adjusted_mode is only
  modified during actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than 2 * fb->format->vsub,
  keeping the bottom-field pointers (VP_BOT_Y_PTR / VP_BOT_C_PTR) within
  validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Other pre-existing issues noticed during review, left out of scope for
this series:
- hdmi_atomic_check() still traverses connector->modes without
  mode_config.mutex (which cannot be taken inside atomic_check due to
  lock ordering with drm_helper_probe_single_connector_modes(), where
  drm_mode_sort() mutates the list after dropping modeset locks);
  exynos_hdmi and mixer_mode_fixup() also still read crtc->state->mode
  rather than adjusted_mode in several paths when a fallback mode is
  picked.
- mixer_mode_fixup() still mutates ctx->scan_value during atomic check
  (orthogonal to interlaced VP scanout).
- exynos_drm does not call drm_crtc_vblank_reset() at init, allowing
  vblank enable/disable before the first CRTC disable (mitigated for
  ctx->flags by Patch 2's atomic bitops).

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review report on [1]. All patches were compile-tested for arm64 with
LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 40 ++++++++-------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 52 +++++++++++++++++++++++----
 2 files changed, 59 insertions(+), 33 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


