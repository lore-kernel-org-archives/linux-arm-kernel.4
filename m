Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF74606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a97SB0+L;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eIMiAFWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=; b=a97SB0+L0Pc1dpBOmpQoiDGq5/
	WyttB9dDDxyg702c0pvrIK0f8pG8rv6LOLvXOmRxagzxwJQT8lSw8Z3LdWvlkyrkIRpSld2MRBvwU
	RD7EYVr+ORSwVNfz07lr+RtFL2OtnadaBwmti6jUitd39m/e6sIR9YGbNEXbLwVlRurqBOktzRNxL
	AFhGWrIG6ttyypT4z3jWbuolQvUeVt/8LSyP6T3FehcFXnU02/UiGxHQa/k21PReM1XwQQ7IKl90n
	El/acfDg1n2/Ky0MewDiz4GSjszuXUoADLBPr2rTPIN/rbNGhUlbsSDWBVif0JKpHqPIQcqDuHVG0
	vG503H3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdked-0000000Czko-143P;
	Wed, 16 Dec 2026 08:46:31 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkea-0000000Czjo-25zl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:46:29 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso859774a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410787; x=1798015587; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
        b=eIMiAFWVgRJlRQxOFCPUxdgeOsNlCpIJ8Mihe24Ag0dwRs4/1ExstbStkAD0eckn0L
         eiScCnrLyAGfBuZzxEanI9kD9XR9QaoDsDI8zcS7jDR4qRLgUaS7H6CxBVYzLqM/HNiV
         6s9Hlbs5GhjsDM1YjBzDNAnvawPisatdfg+AM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410787; x=1798015587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
        b=Dx9QUKrj9Z59xXIC6XX3q2gX/LXkYoyfZO5s9UO/YP+Bn3ubvFCkBW6NALgmJ0FW4G
         kG7MsCJ+gsnKVFqXG4SzDwrLjZ4EMEttN6svi+AJwDcb5uEK0Rkqt1ur25GNrwLwBNvI
         xlN175SoDfWe6/Ut6gwNnoru4UGyLv5L+A+zdCQop9J6rI+hGy9nla3K5/4ftM7ODwh8
         j41mmufwD/86FyAMELPpKh3zLTdlx/Nlqd+Z4MBeuWD1kBoewGxBANEmDeoqSYBge5gF
         +d2g24B7J87bQLHb1wz1qzImoO6uhuixgNLNvYRw7+skJaXeIl08u0nAp+jrVex46dHJ
         N9jw==
X-Forwarded-Encrypted: i=1; AL+hErE7zJ3SZBKyHJb4R/XKL7T9cE3CiIkIsMeASpL8ssFpt5jhbKt8kjKCC3WnhtC9rrhLmNxLV1/aY7Cb4DUc9ACX@lists.infradead.org
X-Gm-Message-State: AB4q+uEm6QJ6COR1ZfcVYlqxf8oHWcJeGmVvlTPRip5L2MDUXMd+ka+s
	gbV20ScimqE/0pio7a2WX1iDcWI8qSsbBWJlOQwH+OpQfxS8r9jLi87C4iwQkfCfPg==
X-Gm-Gg: AZFdTZeieugZxgX6eJvGJj7mc0u68ls31+aCag2Yu8eEkURxvyYsFwI9QHaxAZcdFZX
	QqYAm9q+BcfwkBroR7OnEvKMhF3+BI+0dMLCiNosH1IOkiBBm1J/YyuEJ+BABBCxpWn0I1jKFXp
	5fF6ISlBhHZLvprQp5vTYEQIPQFxak5mu/wSg647BbFMrRRgHwlybRSonjGCNgL0dK23soRYeRP
	ysKlZwYPApVX7pqss8tYJ+fY/DVmeV7Ss7p8hZZ05FJKRM2WNcrv49p/O9NB9wO9vPDYIb8egbo
	np7RgLFI1r8X/Ezh52wZAnHpz8iAlAKLu+GUvdHfH6pDTUrnF9+JoIe0J7qjkzWiVlfcIxKHTuk
	kTEzltxRLz2yxAxbeyKsX/P3E+N3VNkYCuvSzz8mGY+oCqFCI26axbRu/oh+tmF9UpRF1Umf8hi
	Z7LkbxfCpOKFtC5lCw26FT4LxpDJjw7xBkHzlQCH3hjMmxRsQvF+lNDDYTKzI1/kSpneAep10lI
	0jIeHMYRhuDq5I5GEO+MlBKOe/SSsI4nuIK6tBxBXcM2YUIc+9XKYY4dfWpnty7WHkG+z9LGnuG
	/GRe8ftv5ymiLyIJAHYRAm9mFhXL6ogs9TG1n1o0KVE+/bJPAb6Xx3EAE1YgSpnth7jAW6a7+5Y
	SQvYXaA==
X-Received: by 2002:a17:90b:39c5:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b94c96d42bmr1145681a91.37.1797410787102;
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94aee8acdsm1589287a91.2.2026.12.16.00.46.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:26 -0800 (PST)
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
Subject: [PATCH v2 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Wed, 16 Dec 2026 16:46:17 +0800
Message-ID: <20261216084621.861491-1-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004628_571289_89BE40E6 
X-CRM114-Status: GOOD (  14.25  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v2 of the series fixing interlaced VP scanout validation in
Exynos DRM.

Changes since v1:
- Moved hdmi_mode_valid() to exynos_hdmi_encoder_helper_funcs and
  dropped the broken connector->modes fallback loop in Patch 1 to avoid
  desyncing the HDMI PHY from Mixer and to eliminate the unlocked
  connector->modes traversal (Sashiko AI review).
- Updated Patch 2's commit message to drop the reference to the removed
  hdmi_atomic_check() fallback and the inaccurate claim that exynos_drm
  does not call drm_crtc_vblank_reset().
- Tightened Patch 3's mixer_atomic_check() to require fb->height to be a
  non-zero multiple of 2 * fb->format->vsub (catching 4k + 2 heights
  with odd chroma scanline counts) and dropped the drm_gem_fb_create()
  description from Patch 3's commit body (Sashiko AI review).
- Link to v1:
  https://lore.kernel.org/all/20261215072415.2975393-1-wenst@chromium.org/

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 moves hdmi_mode_valid() to exynos_hdmi_encoder_helper_funcs so
  both mode probing and atomic modesets validate the HDMI PHY pixel
  clock and reject unsupported modes cleanly, and replaces
  hdmi_mode_fixup() (and its legacy connector->encoder scan and broken
  connector->modes fallback) with a minimal hdmi_atomic_check() that
  only updates crtcinfo on actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than, or not a multiple of,
  2 * fb->format->vsub, keeping both top- and bottom-field DMA accesses
  within validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Note: mixer_mode_fixup() also mutates ctx->scan_value during atomic
check; that pre-existing issue is orthogonal to interlaced VP scanout
and is left out of scope for this series.

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review reports on [1] and v1. All patches were compile-tested for arm64
with LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Move mode_valid to encoder and replace mode_fixup
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 65 +++++----------------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 56 ++++++++++++++++++++---
 2 files changed, 60 insertions(+), 61 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


