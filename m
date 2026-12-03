Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837FD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pl7sb8Jo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QGowyHJc;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l4MDBptN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=; b=Pl7sb8JocRbDWxf+Ip1ggSvqhQ
	C3eQqwkpQtx8BNny8fBGPSRPHzOLFxpxAv3wABd/OtlDYNqGpyUE5hjRLRLZ9tS2xcMr9PBmVOUYX
	BcSrNf6QfrQjkbSgrjSTj7xlbcGtLuKAxswgU/Mmrm71cY9caaerQ5d9I4LfpyNN1VmiPKfsnMEuA
	OEnvXZ2a1I/08Ylqv1fbsZatlaJVvCQc7z7exywmiBmJuDa6tYxM8urd6UvnBe3g6kIyfuTPJE2K3
	Mjw2bsOtOZloNnPTUpx3TeKlm/rXwNBXBbaP8g+iTxPRUmcyKNJyFMagKoZbiljarxTGxgO5UEYp2
	LGQZiRhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNe-0000000FlWv-3DJz;
	Thu, 03 Dec 2026 19:22:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNa-0000000FlUi-3mZf
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:22:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=; b=QGowyHJcKcLIzxGgqgM/+iWpTj
	Ae2ZiGYsjd582uKQISRZpDxbvr1fOPyToOuklB5vwmAhCaGkTTZ6PiDiNt5hCONoKMMLFXYOqyhB0
	nmMRbSsb+V45dOiIv7JDvhQvRiBlBJkn4OmwNaSaZX99nQsuPDv5Ru1BLBPTWZQl3tLtb3Fg1oWUl
	lJwznxGb4X/z03bcsNlJrJMKbo6NesKOGv9xIFMQzNP0EfLhM1PO3hcdAU5rWm34UapwyQW8rctGO
	w4UUtcVkerM63YZ2ss03ZA2AmxD2PvmP5O3it5Y8Xs62/t4sJPMfhquxm8TzkV0jeOoJgkOwu1M/L
	+/ab9GGg==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNX-0000000DbfZ-3NLv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:05 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso810525e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325721; x=1796930521; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=;
        b=l4MDBptNyfwR6OjzYoxGeshgw2L7+BqBOf/naT8x4e/88YT/170XUWQwh2Pph3BDWs
         Hc8p9zJvQrwJot6h2nH9APV0yn9JTZM02ZCgG583KuHQ9c3q9/Yv+sOgCPcl7dNHzQdv
         sVnSulpUPfJ6eFcDE6E4Ucx32xNJsGVUw5jU1Y7Y5NTbLZAwHTwCT0NtVNhc18NSVYdB
         ERKLypoLFz3CicHa7uTy1JZPlKB5pzAY7+ehg5EZe++Fi3s72enet1HLeUJG7Qj4odSE
         89jny1158iAujJS+27phTlgWun6GN4p+NASVLaKK2eceDsEqRemev4rUaD0zW52gdHXM
         WWTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325721; x=1796930521;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=;
        b=gvTVGGlTRgaa0jKuOPJhL+VsaDgltZY7Yp0al6C6hIhwWKAF4KqhWx8KZGeJEH4wrF
         y2GQLfXfSM+zgRgbSpfsoRGAFjhFTOTXRu0gw1e5b83oDps+gUP8VxFBZzyIwsPl09rT
         WApibKUTdAv0KwymUFT3QiDqFZ5LygmkZGZST857ewMEiybHh6cBdnilQVdC3A/Zq6px
         pZEsQbytkyxbSCIc3OyUuBh5kduzehOExmoC/GMpkQ3tx5WHRHQ6bMjQwKQDcNFK9QVi
         qrML4gmM/pF4b8jb546nYVEvCGGZJG57MVvDKtwmj1PWb+RqX9M6JBJi2T07gP0o8PUo
         +lOA==
X-Forwarded-Encrypted: i=1; AL+hErGP6v8J/zZQ5AKXzDjrEVB2CqEO7+Nk9G5yWgeVbQc2N+oWysZpEd/tTghDxhb1qEmSLfSZRBtiB5MkcQcSKZkB@lists.infradead.org
X-Gm-Message-State: APuU4Z+j4AHwm5g67hylgvUC0wZ29ER22vB2/35C7SwFnG3kzwNOOmQI
	yuKZHKyIQ9hcItorG0BztTvyqr+7j0e/Xs9nyY7lLDpoVfpsm+OgofQVaAmc2R+rGkE=
X-Gm-Gg: AZFdTZez0wMdwWxftTawpjZPZsRrvQqJpuWtiydmUzbaCIuvERQudkn8d+Dr0kWu3vF
	F7giH5Kzl8eFboaehf5jAvvbnw/RQjYEDzi1oknPC/1O+BjyquQmChKaRQ98raB0V9/izLoJS65
	AXXzUnJ3v9MDCjJOt03l8hv+n4aBsdTBjA+0YM5opWGEBgN8dSZDUG22YQEGu2Y5VHJ4bJDeEFW
	XjgcMLycLRFxszwFapGbcY7Py9hcqvheAxZM3XBvhtLIOQ9Ld6BJiegyoN2+AKscgrtpsTSXaje
	mSpz/mozBgptYh3hKq7HgHSSe2jzemW59AnZj4lhw4EP7sLFvASzcfugPkso3A+bZAuuQlUtj04
	b377De9XBRU943gL3Y9HMVE7VS+GK+lQSyeLr1IvBaJ2egu2wlzkKX0ScWoGvVGPvktiSXC/ckR
	nZkBVhMvNbBPCX9LLR37a+SkrnqKSw3I42PZ4VJF3SkFzzvKX7czev1vMjkTlzr8g+K8UJTw6mD
	FhMf4+gyB0g4RIwvwXQtxNmhdCu8GNsNq1NwWNrLTQLXr07JRnr/tLFLF+zg5LPTtbeuaNGKuqX
	nbXc6ULFUtRunldVox9YnG0zxTR3KN7w+okx5+hKRU/WBIuOK4Q=
X-Received: by 2002:a05:600c:3493:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbe1f02166mr53100075e9.4.1796325721289;
        Thu, 03 Dec 2026 11:22:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
Date: Thu, 03 Dec 2026 20:21:46 +0100
Message-Id: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAErBEWsC/2WOwQ6CMAyGX8XsbM1WiEFPvofh0I0KM7KZFYmE8
 O4y9Obxa/9+f2clnDyLOu9mlXj04mNYAfc75ToKLYNvVlao8WgMltCzxACtQYIoDQKW1lRUOKN
 dpdarZ+Kbf2/Ga/1ledk7uyFrcsKSMNhEwXV51JMMnPKi8zLENG2/jCYLfrWF/qsdDWggOlVYa
 O1Q88XS9PA28cHFXtXLsnwAJ7RNotwAAAA=
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=2577;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=FHS1Oc8llEYWb3F2WRbQRiWbx30pamY4s/AfEwOD9y4=;
 b=dcK2M3GrFwnwzWbFpOaKBR6dlO5+E3Hl3fppMfrMiNokpdpwHUwwfQqN7TYLJVRN6RP1m0KrQ
 PoATBikbKOsCdMhqBHkFyhgiObTFTVYMAIEUtkLpbl9I7gKe9jcDVmG
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192203_801941_094B6524 
X-CRM114-Status: GOOD (  11.47  )
X-Spam-Score: -0.2 (/)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
(1000,600) was checked against a border drawn by the primary plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on v7.4-rc4. Built for arm64 with Clang and W=1.

---
Changes in v2:
- Address Neil's comments and add his Reviewed-by tags.
- Keep the AFBC preparation in the OSD2 patch.
- Lock the legacy CRTC disable path against the IRQ.
- Split out the OSD1 pending-update fix, which also applies to older SoCs.
- Bypass the OSD2 RGB-to-YUV matrix on DSI.
- Flush OSD2 only when its plane is part of the atomic commit.
- Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
- Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com

---
Guillaume La Roque (9):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: clear pending primary updates while disabled
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 409 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 481 insertions(+), 238 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


