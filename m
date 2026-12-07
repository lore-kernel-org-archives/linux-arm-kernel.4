Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DEE606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F8kdg+ky;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=irUbielX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=; b=F8kdg+kyQllSZKVIU1kE6bLq9j
	ggodqP1fy15OsyvC8Ach57YdDvskTWQCUDgqtpFflQi9tlE9dhdTRdVXhi+tsaUnxFRQ6NKnaqTxS
	kxlj6Lfyyh8/5GUEjZLVQTeQFyYtxYgavcjIqQQSFS4/8MgFnN/WmfXLfc2X6AV40w9PH98lrOn9j
	wlKAuTXdjMVcaCV3YnrEXV56wTe9tAbQL8Ew3vuq4jRYflanarDcwnx5cK6l+13TAFCG6SHHoa+oK
	o6H3l/j6sp2W7LTYpbEX6ocAT7S/T2xRt7xwl6YEHtEA+1fK1J+lFl2KhIozg5xu/T+cSmtNzbCO+
	pfqF8gwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJr-00000006Olo-36Yd;
	Mon, 07 Dec 2026 16:12:03 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJb-00000006OFv-13KZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:58 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso20415375e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659905; x=1797264705; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
        b=irUbielXhVQhHCPpe3AEDKRByKCD/IRB32HDbtnMNfrmzoDLGJt9YJ9XD+3VpfSi3U
         uf/sVxct2/W6lthtSKYd+/FL3nolHMaBNGPQdaQSznNxOqEKN27vsoidX1tfbUWCOpsM
         qLriUoDRnQjKT2i8C078tYJ/uwidQZomTTWZfzudelps/+m8A0C27+fXKYTc/OTXX1iG
         7N1pFoneBKQamNcH21nkAvG6+4+FE9x71EyDKpkvFEnl7GmzvPOQgc+kAehM6NuRO5d5
         s4o3bpZw5WmXnH9v7lO7+wr5ojk5b2iiYl/NjrxuxnRalo/jmUaWmmCqteOIyJ9qHcAx
         kLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659905; x=1797264705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
        b=T1+dxCHWlE//sQACk+a3CgAqWI/G3jMpLncdZm/NBzWWwa+TFcSnPWO6NUNsrDzyL4
         Kn9YsaYoMGAR20ImP7qZOqHyyX98Fee3qb4FiUUdwJHwclgaC+edDFEg/c6JafWlBrw2
         e3QSoDyX5Y4lVVx8irdBuaGcs0gZNLzzACpl2mMAw/CbpVjzrec4mDdbnQIrX81T2rvA
         pw6XulhGuL2OmgoqIS/mt5aX3vj3it/h5Yeqp63F2Sx03UHI0iztUrovEEbN5uSdjzIL
         6UJoBLtm4BR2VXliHSEOiBtbg08t3ju2FIa6/10aWyZxAEnREM6QSfkJj9zLzWvp+LjU
         3fIA==
X-Forwarded-Encrypted: i=1; AL+hErE0MY+ECJ7BFGTZqy7Doj/jGuT2SnuTTkO0vuoTDWVRhMH545+Zqz5nWLYpaqN5zZJ3B51M1DO1cm5GGExYDYEf@lists.infradead.org
X-Gm-Message-State: APuU4Z9xTcM5DjJ+CxoX27zjS8/3nOAbYNEMlzSdbmTGOHm6i84Vyt8e
	HxCU5BbzQqUJqs7ME4z66EWcmd8nDKtGTPoW0eN82D7NL6A3T2YgmHH1t1ZajZKrj7M=
X-Gm-Gg: AZFdTZe4bXfeUCgRGwAjpZKqgJ6puiHvzTfY0pQ3nX/gxZbFn5Xh0WgOoopcG3b09/d
	qBLlPQ/6xK1qReOUnp3/etr+9VboEiWl6ZZdNQpa5Y3cTz+TvSRwwws8LHbPLwrczO2u9ENgFiG
	b1YgH8qxFgih2NHZ0S1RGSLbfjx4oMLRIfl/9XoNwEWyWL3TI3Xn05VkTk+BrTORlna1TqV/asU
	p1/3d68C9jXLnzkdkuRogcOChjg5r9SOKFjHdOhHyzM5beBZhRAolKJPp15ITPRs6b7pt+thEqq
	BnO8mLE7WlaWc0ItyO9zkIl0HfT4F1GS7aArXh1HF6maQ+pylQjpTsjz4D6bvTu4U4OF10HACL2
	tzRl8xq1oCjtZJ33vAIfTOpUMPzmeB43bd5UIJZfMq5x9CpnJmT0GNvBe2pRiKtqrKW81NsVvwF
	t+EzXnqtGNhHymyf5KqrXe9u9STa5/k576AQ5+RFt404mi4TTPI6h+p81JUlDkCAEsu7rkLeRyj
	ItSQslQCLhK+6XMyV1SK9V0+RorXKpF4+5zqUsoBPDmHl1Pu+FoKY23+1n/L3DO91jJz8G2ZLcA
	uk7Ncop16tqkb1jE+zXHCxyCZ7I1ZoWz+g+0kyrpJWWjH2G2Jow=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr214696205e9.26.1796659904733;
        Mon, 07 Dec 2026 08:11:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Date: Mon, 07 Dec 2026 17:10:44 +0100
Message-Id: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIzaFmsC/4XQ3U4DIRAF4FdpuBaFAXa3XvkejRf8TLsYFxrYk
 jbNvrtQNRq3iXccMnw5w5VkTB4zed5cScLis4+hBvWwIXbU4YDUu5oJMOg4B0knzDHQAwdNY3Z
 AQRo+aGE5swOpr44J9/58E3evnzmfzBvauTFtwuiM1CQd7NiuXJro5LN9+j7QgOe5DY4+zzFdb
 t0Kb+BXDcFWNQqnjGq9HUAwZoHhi9GXd28SPto4kdakwA8BTKwJqMSgpVa9E4DA7hDiH0JUAuy
 +73rYGuXUHUL+Jtb/WWRbxAnVCcmccd0fYlmWD45c7aS1AQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4204;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=7/jd2EXE2ZhmYjhtNYxlWoZaXGCzRkgZ2zjJY6ybf/Y=;
 b=4+EqG/kqsPUakWO03/3+8QrcnKT6QcUTOUfLxAtJYdOSf81Ljtjnd1O4mO5yCDYQS2vuAOU/Y
 4kt5EB1rrfUC+ESYufvEXwUzIW8yCLzJwT4Ix2J/VQFeL6dIi+iLOo1
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081147_357484_15830735 
X-CRM114-Status: GOOD (  12.67  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Based on drm-misc-next at b5a1ab58fb65.
Built for arm64 with Clang and W=1.

---
Changes in v5:
- Sashiko found an early canvas release on unbind (patch 9) and a clipping
  overflow at INT_MIN (patch 10) during local runs.
- Check OSD1 address alignment even when the plane is fully clipped.
- Check the AFBC offset and size at framebuffer creation. Use the
  superblock-aligned height for the G12A decoder.
- Send the flip event after the OSD and VD1 updates. Keep the old
  framebuffer until that flip completes.
- Stop ENCI on CVBS disable.
- Set up the OSD2 canvas before enabling the plane.
- Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com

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
Guillaume La Roque (11):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending plane updates with the flip event
      drm/meson: release canvas slots after stopping scanout
      drm/rect: avoid overflow when clipping distant rectangles
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
 drivers/gpu/drm/drm_rect.c                   |  19 +-
 drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
 drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
 drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
 drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
 drivers/gpu/drm/meson/meson_plane.h          |   2 +-
 drivers/gpu/drm/meson/meson_registers.h      |   5 +
 drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
 drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
 drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
 include/drm/drm_gem_framebuffer_helper.h     |   3 +
 16 files changed, 743 insertions(+), 335 deletions(-)
---
base-commit: 215a33db83473a5e9826301b7648084d1568092d
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


