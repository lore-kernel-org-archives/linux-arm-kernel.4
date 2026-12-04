Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B50606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AhJtrhVc;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aaIW8ySp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=; b=AhJtrhVcD3VBg6VCgaJQDn6HVK
	JqpnejLT8vV+A+YMddmmbCxGGsnP3r3VkgToxj2d5TUiI32hvUILTcPQ2uxgKJRldeGdkzrexwCxe
	qXyLIkpKbnfD27FgR6FGv6oUnotrfGG2jOxNv85SvOlpDC6g6QWMqghKiIrKakG8WSQx8Yqyx4hXD
	q1CK0sW3ApSgKZ2VPCe9lAdkkvwc77P/WHoLbpR0uZ4rd0WU2D3m39zCRwESYJRjkbi+KyoMmoSch
	9b3lmk1J3c7BhbTL4LLIORcw6QsBVkQCCRqveDlVO726nDjtT8KKfHX0oDMn4EZWp2umzkCzjwSiE
	1W+/q8zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONp-0000000H3Bz-2cW5;
	Fri, 04 Dec 2026 08:11:11 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONi-0000000H37Y-36us
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:08 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4aa5833c263so487427f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371861; x=1796976661; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
        b=aaIW8ySpZR6AIYDK/JQyLsaH6jBfa1UcEW/DNSTokvf8f07KJR5o6zQJVJtQHo/nV0
         Cf1LoYVoQCWD1d7cx7NafdESEpP7K1RUkxAqQE5H4jikJY8kk/SirhqmYp2WrJ31onGt
         3jdWEAnqkZ2qFfgfuuiE4rVbFFNH7QOJ+iUuIAz0dcLm5UutJpMNLWF8QG5b0M3crL0o
         5dmV6xN3JKT2x2tQuteX8J5NXC/YfRkt/ZOzsW2yD+LLZ8/kFn/nfo7UDWV++oWl8Fqh
         zia+H1k/JMBT3ToN7aIr+GndZhj1zKc50L7mqmGvFXWmNTXylby0VS1odtetmC9BOeIB
         O12g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371861; x=1796976661;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
        b=Uze0R25G2QzVlGE3M8KMKvTXGL/bbLBR+BqPMfNUbYJHxK78v45qkxwLA2LGXP7oj8
         O3j2nm/XqU6cfuYNVLVbQr5SsfpU43aiaLhcVKrypjRM3KRpaALTd4CRG5it8C6bDz4+
         vb2iPHPkZLKxV+s9Z9TJtzVYV3gbHHyK1f9vfQXG60A+IkW0tD1FTlwGm2yb/3ktl3cR
         Xw1q/C7UYEdbtH4kKyoCc6PiSpyu9p+8R/CfvCcu5SxoMXDMA6hDpsX1gHKvn5OVa++/
         F9K/fvnYCWj0/t7nelUWoApu0UJd056DDcc5l/sjoUzQ5uwYzFMsCrRMnOJFRCkBYJSv
         Hl3Q==
X-Forwarded-Encrypted: i=1; AL+hErG/duZI01ODwnRT0nCtOHKVpueXY70Sq0jqzgG5yoJ48u8aj/NaMEK//tbvnq3jVDnSquZtOTEk7QvMVOWAJ2Hh@lists.infradead.org
X-Gm-Message-State: APuU4Z/MSmeegqmZGLIAMgXQc7AXibLQdrXKhDVgzA7qyz8LIwNmeMTa
	0U48IStqQjilAUK6GnB8YdcFEd6sGtQHKt8qQGbBASVG/e45sTD+m4yTFNdex8ONXYY=
X-Gm-Gg: AZFdTZeBcHEdybirPPfD2+MvrA1lDpIs7C9fxVnND8V7abeVrf9rswJY3ophuPkl+f0
	pcfV3Iqk7hlEaBOX83YUO4fY5F2RDNWCiSRIfEMgFMY/wWwfWIo0QzEUc1udd8u8/c5Pn/isFhV
	JlG++qXWyoXEMIspkkAZbdQM/0l8ebHoS1LexfmAUbrXQAhEcsf/EX6Edm98jbmBxXS8Uf9Tjpp
	S+lp5Ua+iqt6JwbpxsJkx1bp+62uDKJGUGdLzHoHMuYMKKnsaAjwegjVtxLXY5nHDGGNdVz/BvB
	Bbzr2FUUonxamL3A0ePHUyDZpM+CsesPJMuQlJmudvLfLD7CQCb6GVV/w6S4vjEeZIYIUHl6Q8A
	l0kxsZPfGJZnsqAx/K6gdf9n+SGM33S55XVoxJ3osC0fl+ZSvHBhoYR5GqaIs+heHeRw3EYoFjz
	x5DGNNv5NThpawwuVEqhcJW6QwUiz8OsSQVGcTPTkS33nKXC+1Vor2z8s2Jj+/YWYONQ47cHN68
	mAjHka8gcr8kU+aFWgfYOHvH2AClL6KS1eFDtxnWsEFPXtlVhQZbgFofXE7om/pN2d5Io18/B+R
	6vjzuyif0EvDbGK9d4N68our1UqBduDkHOUgnlesdiQu83/1Cvc=
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4d1e909a659mr1606345f8f.18.1796371860846;
        Fri, 04 Dec 2026 00:11:00 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v4 0/9] drm/meson: add a second RGB plane on G12A
Date: Fri, 04 Dec 2026 09:08:01 +0100
Message-Id: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOl0EmsC/4XOwW7CMAwG4FdBOc8scVpadtp7TDs4iaGZ1gQlX
 QVCffclsAkJJu3m37I//WeROXnO4mV1Folnn30MJTRPK2EHCnsG70oWKHGjFDYwco4B9goJYnY
 I2BjVk7ZK2l6Ur0PinT9exLf3a85f5oPtVJl6YSgzmETBDnXl0gijz/b5d4DAx6keDj5PMZ0u3
 WZVwZ8aWj7UmBVIINr2qKW0KPnV0OnTm8RrG0dRm8x4I1DqRwIL0VNDbec0Mso/CP0PoQuBdtd
 tOtya1rV3xLIs31GOK6ZyAQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3024;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=wM2TZD7Q5KNAVapJxSnTjKaTCi0r+askQaA3vrgnlyY=;
 b=qsZm0ipcHqqB1fRMhw4GWqvabEDz7Ynw4nQSrrObdKHAI2jne+x9vDREmdbmcjn30kJgesxhm
 e1ehfV3ivWcA/UOEJPIE6PO2lHdtl+zxEUEDPm1XPD7IlMLbh04TNb7
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001103_841883_4221A93D 
X-CRM114-Status: GOOD (  11.48  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
plane at (1000,600) was checked against a border drawn by the primary
plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on drm-misc-next at a5646fb87c1c.
Built for arm64 with Clang and W=1.

---
Changes in v4:
- Reject unaligned OSD1 framebuffer offsets.
- Publish page-flip events with the pending updates and clear pending
  OSD1 updates when the plane is disabled.
- Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com

Changes in v3:
- Rebase onto drm-misc-next.
- Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com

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
      drm/meson: publish pending OSD updates with the flip event
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 172 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 408 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 495 insertions(+), 252 deletions(-)
---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


