Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406EB606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yhKhZsze;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P2qpsrLV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=; b=yhKhZszex/6k27wyZSHVBb1K6U
	a7z0AZC/ZYEfakpFcd3myG9jl6kAW68w/s8gxvsFkyiAGgs90ruv/+BRZP1DLtANKxi2GNQocSw8y
	IRxwyk5tEEiK5U6dA2CmrOKnD818Ny7Q0zhN55AO3R1Nyeuum38GkMyfeaBuxRe+eTxF3MPN4sfr6
	WdTB4F3YPDhEMqH2tBXLNfr3fk6RPTMF0VRRkJJtJHcN/Kh+71s3RL0IMbYt4yvFyI+VPgmkKFHUZ
	wOHQCQz6zrez5YQz2OCwaSPzhXP8N2JI7mOg5VVTm5K77Mw+LZT63WCO2urs4Cc6cUbHzTkgFSX74
	Z1rdcxRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZtx-00000004F2J-100c;
	Tue, 29 Dec 2026 16:18:17 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZtu-00000004F1n-3RPl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:18:16 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso56221245e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561093; x=1799165893; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
        b=P2qpsrLV9Sv4c1vNi4HPeh3BadqQYOyHRIX/tnEfuXNnvR7Kigv0n3JOM2QYOPUhPa
         lv4YmofsHQn6NZjtY3505pW39W55+LHyF79wIWCesnTLHm6+TvrhbfaLa8gw+iUF5NZj
         NNYb19fispZCJ2AYL7xk7Ym8GJK/iHoZLvXSo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561093; x=1799165893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
        b=Qh99w/vVrHfedw5Ei6Idh1A9XZSus19FlNzV6yX9RcwPBie3EGblSNbPS9cWKJvc4d
         y0hT+Mzatd0z0JG+YUrp4T0S6vXYlwHAXEcAZ7+IzQ33Wi/HAOgO1CVTz3dUYhYa96RH
         bjrWQpuRVK9fPp9YBafjfJjy8hIFdoEWMa16LrLpBL3H5yHyf+PkReNI/R0EYPpAcFOu
         hRKJku9RSIan+Ga2RnztDXxQhDefwLIrmaRF7F8BffY+6nvQYxjg1Nvb2D55PFD/z9Mt
         S7vikXLoZOR3axcjLow1WThLPKpYBb24YwLq3oB9kRzz9YxiIPPeh7ifpIH4F0baXaaU
         CnBA==
X-Forwarded-Encrypted: i=1; AL+hErGLV07Lhd0sLUCJjoLtxfJ8kKMGu1MBchEg5Y1TvAB3Udsed69DYEsp9SiUOmF6Zgf7aEJyNpmmIFhligfwoxdv@lists.infradead.org
X-Gm-Message-State: AB4q+uGNYeDIEVt12TME0WMP3jUlHYIyQ+HADwsrtVDbK0oEyWW7ocJu
	I1Nn5SzmXuXyUeGooSeNojUUOH+vHjyi9q788WdXxS1nf5DQkNwumIi9+BEf0RKalt4=
X-Gm-Gg: AZFdTZdALSyzSRUNR/p3ZaYUMIWPZpHzgc8N5/DvBgCeeAds6+gRflLovKYkHXLsqmF
	N9AQlmaKfu3ikz/LiRxOq0RyJqjLEZVkkPjZMytPU1s281WCoY+x7GMqz3NCl1bHHjMbr8MijTu
	oYFEdIOHW2fueVJnQVKfHGI6vlnJwamHJmbDw41Tt+yOnC/CCZFKYJAAqg48FpBnekD73bNNkUl
	FerJiAc/inRYkkBjnVXB4faI1NotxnOf1D5gvQdMsGu1TwfXCoPEgI1fa55ssBXKsA/bVzqF0Us
	O9lga/iiOjkuK4xyJg1GbDN2TVFGsqncMjKUtopYj9QwzzcXXOwF4fzBLzOeJOddIqWehUe1alr
	1mDnRJTcxFfmxshvu4FZi0WIIlerGWeGGzcenBZsGsjc3CbfWABSW+lkNnojrdI+CvlCCKkSMtE
	sJG9T8OIN6WS9ZMi3G8MJNyDCGL4rEciWROALUfOsNBoAlfkEprnMhWrL3w+ZVFe/WZlbM1VefY
	QIVffzlmp7pMVPRHwEAjzSkEvd3g0EdJU4pQMetANimkaK0Qnm2gkhB2QCa+2JEiDaSROvZ/04T
	rppJDMBsAJqvsIDFGcF8fARmVDzHkveSuRSnqKAOFh74l6JOUpOUm+TTgDlBkbScyU272pVHRke
	WUcMJOgdCmLEL8nqeqdYTk9kHs8n5qd6PMrkTibQUR2russ9dILq4+oz76hDEmW5eXLL1MwWpS1
	O2N7i2WIbk0Pyb1BNpECGEYY2DVQ1MWajwWKWDLdn86KL3pg==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr389606395e9.20.1798561092900;
        Tue, 29 Dec 2026 08:18:12 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:12 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Inki Dae <inki.dae@samsung.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Marek Vasut <marex@denx.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Robert Foss <rfoss@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Tue, 29 Dec 2026 17:17:56 +0100
Message-ID: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_081814_887903_EE72CF5F 
X-CRM114-Status: GOOD (  19.57  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements the hardware state readout [1] for the display
pipeline of the i.MX8MN (LCDIF, Samsung DSIM, Synaptics R63353 panel),
so that the splash screen shown by the bootloader stays on, without a
modeset, until a client draws.

The first patch adds the hook a panel needs to acquire its resources
when it is found enabled, without being reset and initialized again.

The series is based on drm-misc-next and on [1] without its last two
patches, which are not meant to be merged. It needs [2] to keep the
power domains of the display on, and a bootloader that sets up the
pipeline as Linux does [3].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

Changes in v4:
- Update the note on the bridges used with this driver
- Use drm_atomic_helper_sro_find_refresh_rate(), renamed in v11 of the
  state readout series
- Rebase on v12 of the state readout series
- Drop the dependency on the panel reset polarity fix, merged in
  drm-misc-next

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Make the patch standalone. It no longer depends on "drm/panel:
  Prepare and enable panels read out as active"
- Reword the comment on the rate of the clock
- Drop the rounding of the mode clock
- Rename the hook to atomic_sro_enable_resources
- Rebase on the fix of the reset GPIO polarity
- Request the reset GPIO deasserted at probe instead of as is
- Drop the check of the reset line from the hook
- Rebase on drm-misc-next and on the fix of the panel reset polarity
- Make the panel hook patch standalone

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series
- Set the atomic_sro_install_state hook of the mode config helpers
- Use drm_atomic_helper_sro_find_refresh_from_clk() for the mode
  clock
- Use drm_atomic_helper_sro_create_gem_dma_object() for the
  framebuffer read out
- Use drm_atomic_helper_plane_compare_state()
- Update the atomic_sro_install_state hook to its new prototype
- Save the mode read out from the hardware, as no mode_set is run and
  the PLL is configured from it when the bridge is enabled again
- Rename the hook to sro_enable_resources
- Rebase on v10 of the state readout series
- Drop "drm/bridge: Add atomic_sro_install_state hook", part of the
  state readout series
- Drop "drm/mxsfb: Switch to drm_mode_config_create_initial_state()",
  merged in drm-misc-next

Dario Binacchi (6):
  drm/panel: Add atomic_sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 ++++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 368 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 556 insertions(+), 29 deletions(-)

---
base-commit: 2f90014d388a396877f6292c70ddc7d7c3b1e4be
branch: bsh-sro-rfc

-- 
2.43.0


