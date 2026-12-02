Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1841B606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2cHAjAaa;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UPVWgZ0R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=; b=2cHAjAaaefShfZpigtu3FCVU1q
	YseHGnEUgAjfdNo8VKfquTlByobsX9xx2/mc+OrCslD/qGPoBmUfWgFxtkTZjlS3Ko5XbNk6pfxs5
	O3Xw3LGYxt+oC6mffLSpakUSFSYCrKvezxQGyXMP6ZIyz+JAKsDnu5ua0J21O9JLMXaMylVVKLISv
	Ixl3vgG5ArKmNeF/V/zPQgJo06i4KKtq4jLQKNjA/pn0xyEv0tezLUcfAWkELGLmMcC+E7WY2cGxq
	T+aFe+Up23F9C0zktjhekWg+lN8JmM7/Vz87d26EiJuCIGh6YTWCX8VugU/cr9vg+KFq3VWERx8t+
	GsypmPKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhjy-0000000BBo4-2MM2;
	Wed, 02 Dec 2026 10:39:10 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhjw-0000000BBn5-07Lj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:39:09 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48dee593f18so12283298f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207946; x=1796812746; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
        b=UPVWgZ0RxB+0rIWaKn7M9689RpZo3GgNRtYlLWWWxylCs3tbv9ZWBtlKWLBkjtuZsU
         DUK0P80DQcPi4rnGUHa1tAvwLOLkSjOqrNeNryWHIffexDlR3NnkWfp2BHP4i+sjvmVd
         vvd6hgD40KbqLRvqZaU7zJRonzmciBbNO56d8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207946; x=1796812746;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
        b=nJ5pqOBYo7EBHghp171LJ60c2WWmo13a3sYztygHOCk8+eozugjCc1lDRExapa0VGB
         /th0B2eG1Yskvb6Se+P2Srgvfxjn+EHK8I4pqCMZnoM9ivnBgUjE/CtzlRtu9Zkgq3ld
         6yH4p2UaD8N/6McwqDSuCj41o0ojG3KbuadfD4XIiTiBAEyWxOWCyTdxJbSnQDs2lRzp
         DassYYqS0BSxhUObL3T+qekYcouQ5Zi/lXhDrvY80PLcTXOUliUHuwlGvKBo+YRac4df
         ZOz3ELK2W6HatOSeUocMh+Llaxz6qBqgKnG2F9H3Tu46kxPcIt9Mfy04JkTgTmqbhx9R
         xS1g==
X-Forwarded-Encrypted: i=1; AL+hErFHPA3bH+IJqRC1rfqbsaUl9dhq2aPnJUwELG8GwgiliCOLnVIFjSgXaGwQ85aVo113iBDK6EZgHVsTVzjPb5Xa@lists.infradead.org
X-Gm-Message-State: APuU4Z8fvX8wL4iteb+vz7qzHrr4IkrOne5D+hsQNlJL5daKnTVmkkci
	da4Gdqg/C+FWfVCOgcVxXe3fN+lPmmK6h/EsCIhH6TWoCA648auvQmzY4X0DOb7vwE0=
X-Gm-Gg: AZFdTZcu8UTCXhmeV0z+7YK/vB70+0HeraYjfonyJkokbIpj7SZvwMud3AkIauJUcgr
	rxD/5RTZCSE6b9mQGhfpFol9F33Su1vSU0aHhfunmNxI/hEuVV1Fmt5cf5/QBg531d6dOnb3io/
	clw036Ll7xurgqBfjDZMwYl0vDzfiDiTkvrryj/XqpuJQo4aTgDV3cN4fbxIPlDi447uEPsXnhv
	5ztVMXR3yJOFc8i3Iag2ON67uN4QAzWTfYk4MzZf9DlQ371ZBFMznp5Xa9ltbXfYoAN8fIXMKPA
	FBE0Y++QjG5zFhepocHqqrYkAK/18FO/u/EdFjzRxJRo6LYJEL2gynGSsZyEhQkyfx5i1qBz+7c
	qbMS7+QJKRrXNL+cacBEf41g/8wyqQMOOOaFFLSRbNnxAznJOy58GwlvsD5CHFM4/JHxRuNtofH
	16pa9VuKX6J0Z81b3COm1LBeCnh79FkzGcHNm6TZVadOMgZAp4KuNKwHrt+i/GZZvMkCVfE/b1T
	MF6N6oj+q/FC4fwzqrQegeBvTFoqu97eK0kK7GSxC6ThNeQ3NiSskI8S37tIPIPOf2LAjfYaT07
	lrijhtju9nQV9ndm6/nyaizV6FhiZk4RVf2Fl3QcJO/7aQv7msp3fhDNvv20Cq3hhyQnaLXIhTp
	BINWVQfvCI/xFA1K1IyjM
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4abb3678d71mr72459466f8f.33.1796207945973;
        Wed, 02 Dec 2026 02:39:05 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:05 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Wed,  2 Dec 2026 11:38:48 +0100
Message-ID: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023908_136648_E60E74C3 
X-CRM114-Status: GOOD (  16.13  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
It is a proposal for the panel takeover left open by the last patch
of [1].

The series is based on [1] and on the panel fixes [2]. It needs [3]
to keep the power domains of the display on, and a bootloader that
sets up the pipeline as Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com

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
  drm/panel: Add sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |   8 +
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  33 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 552 insertions(+), 29 deletions(-)

---
base-commit: d323a163981f3e3b1b8c40bd2aa0c416d0d9c7d8
branch: drm-sro-rfc-v2-send

-- 
2.43.0


