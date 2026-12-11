Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BC9606A6BA
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wXqKLV3H;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=H9/H+8xU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=; b=wXqKLV3HKgd8YS+/+A4uHXtBv6
	2ob/3hTztLvMr0ZOU9+ZWOXRC1kP7BZiFdvowARt8KweYU7vmiEmWcQzK7YGB3H6uV5PttLeav42m
	bqTOXS81A+800JUdFWPurhA+9c4kcoxEqd6uffP3gP1f6GbsTeKXZbkhwqv6++qnJnkJ64oTYHjSf
	OeMPMD5qWfXVywEb4VD/nn/nMNOGIGujspBct96VVpDGXqmrL+22fy63vz8kopxOfuIVlE+fEnmyy
	GviMQ7xuxgZqhwQmGWG+/6KEm3or3hZ6oV58BCAc0+kA9HuS1yv2gTpCcZIFScJ/rfk/DqMbzM2oH
	Iy1ckAJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1iu-00000000z7n-3F7l;
	Fri, 11 Dec 2026 14:35:48 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1il-00000000z2A-1j7b
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:35:42 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso735784f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999737; x=1797604537; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
        b=H9/H+8xUwJ5vumGobh0EDf8P/VrFy0UIfYOW9JmJrwNE7tNloGQvnB4dONsJKNuxko
         /+wQhCUTHt588I8WPKTy1tpwKcfKy7CSLhGNHW1eFRJj5UT4EZDXo0xKOqGY+LiOYgmW
         /lWE9ueJyBgL2jrop4tXnnkVAT3JKpMdifTZ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999737; x=1797604537;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
        b=VhfgRqnWH/kqn/hynjAtn89LrilKVyIUWfP7VrCA2B1j8zZRioYMpC42V0/RASxVbR
         kvjdRw0FENiG/rIHXsuSA3Gqau4EfVNznBuDMpWYcVVEZI5h7H4TiCe/53eX3bZB2SnJ
         G/xYkvsZNlEJ1BSHK3sLjaKAnh7jqHrKB1N9s7UHSk/byg4j3WUf8wGGEsLdcekbCgkv
         R9PrV2FfiLtCNflkTGCc8ztbMo1mV3sfAdQNA3/Q7YAOmV9Bq9jax5s+R0h/tHejwKk+
         4tHcHpeJSg8NOKh0N61Ou9HTLExNaFY3Bpypl/05IadCnel8nG4Z1g91k6/Hm9n+inox
         DeCQ==
X-Forwarded-Encrypted: i=1; AL+hErGOpDLBvwDCd8qDyn3u0pwbJDo47Npt3UuR7LXa1JA0nd42xNMiyEYkkZpSkzzR7xEx1kzjhaRGHkllVo3Xhhv0@lists.infradead.org
X-Gm-Message-State: AB4q+uEDwK9S8B2bApjxwt0+6ZqWaVVTpvHxmp2jsz9mAi9O89mzFNEm
	CPW8w3kVNr2wjuTeZdJoOD88s+RvIEeM84h5ZOHths5ic5bhD6/c9NcmKx4fxm0ok84=
X-Gm-Gg: AZFdTZdXru1i3YjP208F4T10aqdQ3r0qZfkLvfq/hoUL3hPX5COzHRPy6/as76cwh2l
	BAopbetz9q6+GIDCq2TpLqJJPnJ/i4dmkZjlan2z+5MtL2RA9uhasbNx7DWh9Pwy5N+kte/rj3n
	/ziC4DsE0vY6jaWZLa9RPX3lHTwAthX5p4x85uuupP+kNKjG7A5FYVz51EknuwDD9ThPgUO3khD
	PKhOUIfZ3O4sXFFaYH8EbjG9tAEX953OJcn/Eiys0ETabcHwwCGVWHDA2XeKnvrot35nGlCluKd
	9meD8V5SdPZSl0mHRk4xSi6zN/+ZkrDjwV78xYMSo+bW5yZZ3GvPWe+2+55En3FZy6C03rOPDY2
	oG8WEYpppi+BVkptSJ/GLZndX0sLaQKmcHycFf11pWvn14sZGFw/8Psqbwz54D+tNxeeR9lW5/S
	dt+z1T1rJYNN1jY6itV3spo9hyIPekQExoyeQ6nOYAPNSgNPBgXcxeMXF/V19dY+WaNmrS99NbM
	GdEnK+Z+wkRn/iElf1uwtBcXDfZgRKSk0cuBmNbTxlz8PpVe2O+mTMWs4ar2JUEFCa2tURIG8w7
	OLg/ZMROA2b7bRM74HIp0aGqEGuRmmMQml/USRmuy+G0/8euGFs03NMKdHA2jIOtQ7pJXDMmok8
	tM1Ycb5dH1EAAzZOSYsOvDFrXJcqGB/FB9CSRSXOnTvAJdCcM8izhsLrspLyN2Av6FT8StiM0tv
	fxqpDPYhWSbQ0cl9bSP1b1ddrTgkIBXw==
X-Received: by 2002:a5d:5958:0:b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4e33dee8194mr3649539f8f.25.1796999737274;
        Fri, 11 Dec 2026 06:35:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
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
Subject: [RFC PATCH v3 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Fri, 11 Dec 2026 15:35:05 +0100
Message-ID: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063540_671410_6AF989D8 
X-CRM114-Status: GOOD (  17.96  )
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

This series implements the hardware state readout [1] for the display
pipeline of the i.MX8MN (LCDIF, Samsung DSIM, Synaptics R63353 panel),
so that the splash screen shown by the bootloader stays on, without a
modeset, until a client draws.

The first patch adds the hook a panel needs to acquire its resources
when it is found enabled, without being reset and initialized again.
It is standalone and takes the place of the last patch of [1].

The series is based on [1] without its last patch, and on the fix of
the panel reset polarity [2]. It needs [3] to keep the power domains
of the display on, and a bootloader that sets up the pipeline as
Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261211135659.1610084-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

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

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 557 insertions(+), 29 deletions(-)

---
base-commit: 973326bb9e75dd0eabf6a860b3eb61c09d50f5e5
branch: bsh-sro-rfc

-- 
2.43.0


