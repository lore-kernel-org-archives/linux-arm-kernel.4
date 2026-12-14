Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AF9606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YmRj27Ji;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnIk5mpF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=; b=YmRj27JiWiaB6tI0NkYptz7LDg
	DdfJJHJjn2HZ7jYOZSt3AkW/NiaaBGAA+P2LXjnwjyXUQFb5V9yJEYnp2JvUFeBPN4pwXnhfInvE/
	wlgPDXzbU5EKIOvabDC5+fWAXs/OXo/AwsLovJxLpbbMicCPDaigRggCo9rExI+sTzJLimVSnH6tK
	3B2upl960R6lps1cvyPt+YXWq3luXao2MgrQ0Ut9ubsa656BnCLavEwsMxsUa+C5AMWMM4ewyx8oZ
	+5Tk1ZZMSf07lab95IZHCGUtx696NMDbjmW+Ziva7gCEIvImUF5agwDL540ip/CPfUw4ONKehGzoe
	8URT9ifw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdArs-00000008Zq4-3Jux;
	Mon, 14 Dec 2026 18:33:48 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdArn-00000008Zmn-1q6u
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:33:47 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so24226175e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273221; x=1797878021; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
        b=XnIk5mpFcrDuPFSqWRrkXamSrpYa213L4rBoQuc1IFWpA8kUP9XtVdjG2dwZIl8Evs
         suC9rozX+fc27wrIEXDllPBNH+27LqA+2twRLx9H9STq5olhdUZ4gRzhU22RmfOrthhJ
         mnx7JLxgI2i/BJTcjEQ3P378hU+6cDr4M67E/LyaNULbN7MapWMz8w6oex+9LzRip1eN
         D7ZqpgUR7eEixz3SazNrs9Bb0PxkEsmrW5xuMO2ntQmzOxuZy93gUUjwjBPYMLpvfA3B
         nePi0TYol54dmo6Q22pacFBvO4lFiBSBD1gPcfncz5YiGE2isfQJkhwqngDTOnrRlZVf
         EsmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273221; x=1797878021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
        b=UhQ711bOgcxD5Abwy9bOQGIRTjVaGacCnLJXXc6DeiD1J9IBd2kYkzJyIsHkNCeALu
         Q4lonpZrMuzlLgSTc/hTxs8+Ja5zSpwYDOCF3B/CTnUcRhSf38dF9YGvwSP/ZiqfvsIM
         GFpXPOp9T0GEXcHAoDJHAUZjrKFGOLfG1Y/BbiPpqRK3VfYUARIUJHvU44k1dgFvNxQ1
         l5OVLb8+XBnqoN7ph9znpmO+x/IkvkaRwuNZbgWhP3R9cQ6emMkDGPMgxXWzPoRONTKY
         gZslxbuIgAJa5/QwfzAKqbXZoezPfybmdoujPnS3VHSDOd6NfKu5bmNuB+Pe2SBj6gC2
         NAjQ==
X-Forwarded-Encrypted: i=1; AL+hErHPNzTvQNGJCgeguXChGKk2RbF4NXz/BPk097FkRVms+rjk3oY5XE73Tl6DzAlNVxLzBFDYugsxq/dsBBp/vFsn@lists.infradead.org
X-Gm-Message-State: APuU4Z+e1TUlHe1LX9ptRgTo/P0ViBHv5m2VfjyHQN8aAxFH3hY5wx+g
	2FyN7HsPBtHRoi2kwFjGQi2/dU7bEWohgqcHiOozWWpip223ZMsazpI=
X-Gm-Gg: AZFdTZfnW7BMdJPYI9Di7G63JEyPduGXV91HEqWKtfpS5KiJ3FPFlnpttEgI/yKCsxW
	7voEDLLZZJsW8EOP+bTkArFbpa2wHtmiQyWTR8XfrHn5JX4kQQjVfGO3nG+3bzesxqUry31HQlO
	0RY3POQjEAMb/ujZBInnPs6et4tnk7DRBmPkjox6pSOV029heu52SzN1k8Qo1l1TXUC8vfCCfhn
	P9PzQsVA1jD8wg84hSINrw7PQqRdPgoVZyHK1c9xxqwQ9/+wwXCkEQpc3tDL1/st2PNZWBmHrix
	vG51iDAWeJo/+q1j677SGZEzXXN3n23vY0ww/jNmcB4lmau9tUc454n3cJdv+ueVM1SZMBWyex0
	Q7W+UwOHCO+h3SMF2/lHUTDKS7Q6qAd1V+G+KCrB74w4xkGbUJWc4QkSm+f1J08BnAIpLDLDC6B
	SeLSWA9BKxA0HSzc84DIATLgw6OvjeNJFdxvi2cq/A3o5iPBn0rRN5QeZHZQyOKMc5wqMxgK3oV
	m3Ks1fKN327oiH0eLU/Xi8Id5nrVj4p3/UOHNVy0mOJqLIYvBQyEgAdX4Jxs+g+nn1SCkldnbh5
	N7eA7rw/GqIa6Lk01GW6GJRv8wE1tmSIKyuyJ3jRZlXjz0OZYNkArE57c6IJ6nzSvlVN0RO0Vh4
	I8tzY76oB4yM8g9pOYQ==
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr101171785e9.7.1797273220934;
        Mon, 14 Dec 2026 10:33:40 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm16172235e9.6.2026.12.14.10.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:33:40 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Mon, 14 Dec 2026 19:33:32 +0100
Message-ID: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_103343_506149_A9BD6859 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Changes in v2:
- Patch 2: Drop redundant <linux/mod_devicetable.h> include (Uwe
  Kleine-Koenig).
- Patch 2: Document the RK628D GPLL/CPLL/pclk_logic bring-up sequence in
  rk628_cru_init() (Chaoyi Chen).
- Patch 2: Check regmap_read_poll_timeout() return value and log an
  error if CPLL fails to lock in rk628_cru_set_cpll_rate() (Chaoyi
  Chen).
- Patch 2: Clarify RK628F 13-bit signed Q3.10 CSC coefficients comment
  in rk628_post_process_csc() (Chaoyi Chen).
- Patch 2: Switch rk628_parse_dt() to scoped __free(device_node) cleanup
  for OF endpoint and port nodes (Chaoyi Chen).
- Patch 2: Add missing 1 ms settle delay after switching CPLL to normal
  mode in rk628_cru_init() and align RK628F y2r_bt709_dc[] rounding with
  rockchip_calc_post_csc(), spotted while cross-checking Rockchip's
  reference driver.
- Patch 2: Add clarifying comments for RK628F CRU_MODE_CON00 reset
  defaults, COMBRXPHY channel alignment, Q2.14 bilinear downscale mode
  0, and unhalved sclk_vop COMBTXPHY PLL reference scaling in dual-link
  LVDS mode.
- Link to v1: https://lore.kernel.org/r/20261203013324.30650-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1938 +++++++++++++++++
 5 files changed, 2217 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1


