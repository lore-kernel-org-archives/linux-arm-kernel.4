Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19693606A695
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LTEBlIUe;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=l3hxKwn/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=; b=LTEBlIUeooss6otmm1dAbNUKBm
	weq0TKKH+mpOkFQR2DhctNHGTm/uKwvIIFxuDjfztg2wRDtS91Bbjed9wPR8Ahq9coC5a/68Uf2+b
	Rc9FIrK78k1CnobaNtXuhPs0GGm0KjHjuqi9I22f086qLcA9Y3YrjE2pAZkN3YpmLArwPviJdvAit
	U+5kpxG1GntTOKedvEAS6dq5lp/zXNg1VvkLNbIcEm6AsUtML4n8dlYeaaI3dfHfZkGAlbHqtKarN
	vN2p/FSWBDdFRzY/xmNk6ZGMMe5crN54zS1as9lj48t0I9zhb1HOXYtfBKX2OtNcl8n4KgRhuqfBM
	GZVO6paQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9m-00000004Gpe-2wFn;
	Tue, 29 Dec 2026 16:34:38 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9k-00000004GpB-2K6j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:34:38 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso56318085e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562075; x=1799166875; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
        b=l3hxKwn/7l/+74zI2rTjPJKIQBSly9lnZMKN5Ikc1IuCd1F9dl39iOofTK875hLZaQ
         y8bXemUM1HmLBVk50MpLDhepLs1IDEZfDTmSzVx1nVo6JJLw3m/v+hB1oQEuvBRLDabj
         WxMSCLeteGhk9z6KNkGu/km9CgaqbhDBf9laU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562075; x=1799166875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
        b=gMTYToKBzIoUbcE+m0oEnJV7ZE5pmbrhDRqgtze1uRF/Znzyim5ihLz9b93vJVgkbA
         Ll4FcLud3FhP9VgLepTR+p0Uq6E+nijaRJtkyqUvwOE0p/FBILbiCSEuISkRbvvumj1l
         O45qbJkG5zjidKCNbpebhwEUqbL6sLa/cT9x2/fcYH0SbHHKHlu9SnLRMQf9OY3P9Q65
         rl4iksD/3YuhcVDVuUL9Yic000msZSl5ikTsev8+adk29I8thj77E0PMINPG/tpbKwHd
         1XfNO4H7Il8/wRPPxQLwPXMyBaZLvUdMAeE+qo9UeRW/wciVe69QUoja+hcJ6IbYQ4v9
         AxmQ==
X-Forwarded-Encrypted: i=1; AL+hErFAHd4PYRyef8xc0Wzhepwi/77ZWCTYfsQuM9JDdyHm0bYTF0OmJzGhrM3pA6K9vh1pkBTqZqb0EnE1NYYc4ZZc@lists.infradead.org
X-Gm-Message-State: AB4q+uFAhZVbhLb7QVpr+yshIQcIiU9J1Vr40uSdDZh7lrZIIaF/4cgJ
	fE0lmSLOEAU8jhnt7hFl7zw+jNxweOqTISvpx/yQnqrWD7yLRfLoa+G79mpmrIp5qO0=
X-Gm-Gg: AZFdTZeXQgtx8ZjuAXckNpxlN3/z6cVTWr+y34Ak3j0AY9mHw4PRuR2btfXi2LBtHsz
	bf/gLwtzjh1kWpOtV96/yTMncQitxF7g1CUcF+SHn3SZaGPlJ5WhsgWEXQ8hjQzzTgTAqRfYTdI
	tnTc6o1zWHg6kZxz/iqYHCjxFMh6Sw3HQXRPdpkswZQldNnLyPsxXvn41LHSf9EszOxMu0NYlRa
	FrHthFvWA5V7LpcJjAheIng1vdgIFMBzrIDj8L0FIAwTbYLHObqASGQjNQHgq5ib+3LKjChWNi7
	xSKX6aYJeKk661S4jFYfsq4QtJrtLMVtcg727g7NV51iTLbJ3F4WTBeWCn2ONWH7U8AVqc1OT1l
	sNky0cOSp4M8e3/+MXmhEr6a6P7ssDJJs0NJxSDoy7K91OfHNnE7vhlAZ0lhPojm2UKpWy5+8il
	LppasbB1YmZuQtR1jM5y/chHhGv4vf7nd+EH74xUa2vs2WQOxbhNEQOECK9Y/3m/1ca9PzHf2qe
	ou0MfYNNHKr7cT64jmw/zdkImGjH8qUvM719g8jUIe6jw2CcN9EQ+Euz4vS0+9ArrUCA9wAZJIn
	umJK5R7kf1AQ/K+kBNPcMVZig51fMPe9KlpP09VChpEZ6kU5KhnOGu0Tl54XRB62Vs4c2b2Ihnv
	z+eLO6mpW9tvDtpernu2hvcfJtv5ScVydEagYxbZr/4e/NkrRcXfOW+0M7ha/uUOnUs2CfWb8TT
	ajBPyAaHDMiiAdrru3OpldLuHg+eCQz8kMBLddpx09UYuWj2y3BJQWcrqy8m3j+XZzOw==
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr414984835e9.17.1798562074706;
        Tue, 29 Dec 2026 08:34:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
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
Subject: [RFC PATCH 0/6] drm: State readout for the i.MX8MP LVDS display pipeline
Date: Tue, 29 Dec 2026 17:34:07 +0100
Message-ID: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083436_631045_F9A5C46E 
X-CRM114-Status: GOOD (  10.73  )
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

This series implements the hardware state readout [1] for the LVDS
display pipeline of the i.MX8MP (LCDIF, LDB, simple panel), so that
the splash screen shown by the bootloader stays on, without a modeset,
until a client draws.

It does for the i.MX8MP what [2] does for the i.MX8MN, and is based on
it. The panel patch uses the atomic_sro_enable_resources hook added
there.

The last patch is the open point. The clock of the mode read out is
the one of the exact 60 Hz refresh rate (72403 kHz), the mode of the
panel says 72400 kHz, and the video PLL cannot generate the exact
LVDS clock, 7 times the pixel clock, for the former. Without the
patch the first commit of a client is a full modeset.

The series needs [3] to keep the power domains of the display on.

Tested on i.MX8MP (Engicam i.Core MX8M Plus FE C.TOUCH 2.0).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261229161806.384921-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261229161234.381463-1-dario.binacchi@amarulasolutions.com


Dario Binacchi (6):
  drm/lcdif: Enable runtime PM before creating the initial state
  drm/lcdif: Stop the controller in hw_reset
  drm/lcdif: Implement hw state readout
  drm/bridge: fsl-ldb: Implement hw state readout
  drm/panel: simple: Support hw state readout
  drm/lcdif: Skip the modeset for an equivalent mode

 drivers/gpu/drm/bridge/fsl-ldb.c     |  69 ++++++
 drivers/gpu/drm/mxsfb/lcdif_drv.c    |  36 ++-
 drivers/gpu/drm/mxsfb/lcdif_kms.c    | 347 +++++++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-simple.c |   6 +
 4 files changed, 452 insertions(+), 6 deletions(-)

---
base-commit: 77169582385d98c10c4504f725f3761242dbd202
branch: ctouch2-sro-rfc

-- 
2.43.0


