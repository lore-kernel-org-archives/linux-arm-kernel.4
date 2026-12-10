Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162F3606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KQiHDl7b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/OxbrRC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=; b=KQiHDl7bVAYS1V4xCSoeJzX1zp
	S4VQ+/MHfRc1g5CRKFVBDgqTDBPPdlA2EkF+DKLQ7pn7CHfuHsQNfK0yYJaHy34jxeQBFTXpl/kj9
	LML5KoIHCbuxunf81mFpn6t3WXmrncEbTldIagBNob38Hb/EwfpO8jyWJL+MlUVSml5LaNTTmuoWx
	KL21WVDrfvHi9dX2vm68qWS9f3tzrefbH/3444cYV/8PHyJqGr1hapSd9Dw6S6KzEBZuiSYL5IGum
	dmR4zSJlEbaxyrR016CoeOXdnlRwg3oeEIe3a63tFvd5uic+e01EJP61yk/zxeV5odKzkEQPqJX2c
	h0QeDYbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgZB-0000000Fryr-32vn;
	Thu, 10 Dec 2026 16:00:21 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgZ3-0000000Frhv-04tP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:00:14 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10133215e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918411; x=1797523211; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=k/OxbrRCFLFThaQR1ter1uKDiZDz26RDyj9lerardgJBuAGkT+tKTFG1dLtcT24xlD
         HMk5IIwtTEbYO1KPQPA25OefcowfBE7bL/DjSD8Tq2fSfM2d8XMOV7Un4leS7JTEm9ke
         VR/YxjBIFxIXyMyHo4RPNSizjfOT177OGHLliEdgU3/etLJ0svRT1ndXiESnvrQIZ/Un
         EB+JkMZGQhNMUKsYpvmg5BDzZ9ZIbd/uLaJdA1ZAaLQKAmA1uS3UVED1tyc3YJBeGikY
         tS2P1p50tq+3Tqiix6mkviJewCcv0eTXL5m1Nqw4jXOA754ir6dL4jYKzNme474qHXBB
         dFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918411; x=1797523211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=B9D/THm3StpifF2pAk/JpHxtWTO+IVsN1DllTwS/guA6v49/Rc8lVhyDH7deuHJaCI
         5+hdZ3UWdTVqqD77cgGob6gHPEIkL14fODosAJpQ+TjtblX1W/trDBoEFHULSaKu5db9
         5vg66jyFg29Uc6DmHie3UlfEBA8S1NdUjRzEzhvrmXjJhgJh35JYO8pScYax5aRMUkLd
         aiCxysG0yH4l1RmO1Jzn1PXaSw8kIhC0MRRceiR6mP8WGybvNACiPDVBNCBItHx/A82w
         Gh5jinTgBCpeccTNEDQH/vSMfl0YhJNUcdVgdyuOTDv0z8fM0yr4bhWJRVM2e/VWLYDg
         UOoQ==
X-Forwarded-Encrypted: i=1; AL+hErGQJs8LToeCGJR76WQ9G5rNgeMuYDO4i7Ny+p7ofy2CYJm8KALfZm/coo379aENNc+wPsgBFfmTWDA/OOv/TXA3@lists.infradead.org
X-Gm-Message-State: APuU4Z9oXnwN4Piwth+Pd+cc0Ljgjo49ETxyGLv0vo98pjKw3C8TNjQX
	JZ183CsT6Meg99zA8ngZ6ZjcPI17BI42N/NsB3ks/EzIYY4wutzuP3CD
X-Gm-Gg: AZFdTZdGMzkeWY6bu3NyB7DHM0VzBQZ0wRnqW++fxuc1AETMPxhGllg1O6ZjkKUoRdn
	k4qzJzrzXgjhTAitjvxNuqhDuGELI0zjHBF6IZV37SuWeXlQZczixvFu7WN/1Ljsf90agEk3r1Z
	zdDODeaEvXGpcw1bGOjqiA87Cna72XrjdskVAGyVIZMoybeeV4OakIlK34sZysUci55ZkzmU/NT
	KoFF6G6X6wz6zWGs9RioUPARGB7HcUNsLiF2fxmvME7MHK6jnn7ziDkZpE6g5wcLMokoJme1zJD
	aB1Qu7+sK663tkVw/OBRimL/XCCbb2PhKLEvbFg3qWWxtrX709sE0GL3F42xMYPWd6bDD7+SsEn
	2mnc7k7P6pPZ5/3IrXwhvX1nUJLNe0vPrk1oG1p/qjVtaiCTS7jh3V5GpTVnRDWDotjsP6Nodfk
	nIGdOhodyXBcyNJhCyWrn9lwaHRJY9gV/lXaP/45a4k0d0Dh3b3+AfwbhUQbsLQIH4cNfmE+uPK
	V7MWMER/h77BVtSNM1vk5l5wR/d9pQCOZ3cN0gpns8Ag9bGpfidMw8k0Ipwkad7Wu27I3M1l8zx
	dK/cEC2p9AXSMMWnc3PT9pUiAuGxcWh7S3JGlfjWtkVgcDvHy6BdHHT23I6eTD+IKWUURD0Ba/B
	I6cetS8w9w4iuKTBzjjxZ/UdTcFRJ
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr38457825e9.15.1796918410452;
        Thu, 10 Dec 2026 08:00:10 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:09 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v4 0/4] arm64: dts: Add Verdin iMX8M OV5640 camera overlays
Date: Thu, 10 Dec 2026 16:59:59 +0100
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH/MGmsC/4XNTQrCMBAF4KtI1kYmk7Y2rryHuIjJ1GbRHxIJF
 endHYuI4qIMb/Fm8b2HSBQDJXHYPESkHFIYei7FdiNca/sryeC5CwSswEAtM0Ufehm6qe5G2XK
 c7ShaGcn6u6zAV7XFBrBAwcgYqQnTMnA6c29Dug3xvuxl9fq+aQVrdFYSpHZGF4acv5jmyJL1N
 O3c0IkXnvEDKgC1CiKDe690oRnk/IP6C0RcBTWDBqyGC58vy19wnucnIj3L6nABAAA=
X-Change-ID: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_080013_152760_E2292033 
X-CRM114-Status: GOOD (  15.24  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add shared OV5640 camera overlays for Verdin iMX8M Mini and Verdin
iMX8M Plus, and overlays for a second camera on the Verdin iMX8M Plus
Mezzanine. This is the follow-up announced in v2 of the Verdin iMX8M
Mini overlay series [1].

The Verdin Development Board, Dahlia, Mallow and Yavia have the same
24-pin Toradex camera connector [2]. Verdin iMX8M Mini and Verdin iMX8M
Plus route its sideband GPIOs to different GPIO controllers and use
different capture pipelines. A binding for the connector's GPIO nexus,
connector nodes in the carrier device trees and stable labels for the
CSI_1 media nodes let one pair of overlays serve both modules on all four
carriers. MIPI CSI-2, I2C, clocks and supplies keep their existing
bindings.

The unsuffixed overlay is for the current camera with a 27 MHz
oscillator, and the -24mhz overlay is for the legacy camera.

The Mezzanine brings the second MIPI CSI-2 receiver to its own camera
connector. Its overlays use the same nexus for both GPIO jumper
configurations. The default positions share the native CSI_1 GPIOs, so
only one camera can be used. The alternate positions allow both cameras
but conflict with the touch reset and backlight enable GPIOs of the
Mezzanine LVDS display.

The 27 MHz overlay was run-tested on Verdin iMX8M Mini and Verdin iMX8M
Plus, and all Mezzanine overlays standalone and with two cameras on
Verdin iMX8M Plus. The shared overlays were built, applied and
schema-checked on the WiFi and non-WiFi variants of all four carriers
with both modules.

At runtime, the camera needs the fw_devlink GPIO nexus support from
[3], which Rob has applied to the devicetree tree. Without it,
fw_devlink waits for the connector node instead of the GPIO controller
behind it:

  i2c 2-003c: deferred probe pending: i2c: supplier regulator-camera not ready

[1] https://lore.kernel.org/r/20260724-v1-verdin-imx8mm-dtbos-v2-0-9d7988bd76f6@toradex.com
[2] https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
[3] https://lore.kernel.org/r/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com/

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v4:
- Label the CSI_1 receiver input port in the SoM dtsi and attach the
  camera endpoint to it (Frank)
- Name the SoM and carrier labels after the Verdin interfaces
- Overlays only include .dtsi files (Frank)
- Mezzanine: name the overlays imx8mp-verdin-dev-mezzanine-*, like the
  applied Mezzanine LVDS overlays, drop the root compatible and keep the
  SoC labels, see https://lore.kernel.org/r/ww6nhvo5agqub65eunynauzwkpi7lr2ntbnqhn7xm4nq4hirtf@yceeas6ulqy3
- dt-bindings: Link the camera connector documentation (Francesco)
- Add the connector to Yavia, which has the same wiring
- Mezzanine: map pin 23 and mention the backlight GPIO conflict
- Collect Conor's Acked-by on the binding
- Note that the fw_devlink nexus series [3] is now applied
- Rebase onto imx/dt64
- Link to v3: https://lore.kernel.org/r/20261022-verdin-imx8mp-hmp-camera-ready-v3-0-90a30b0b0d55@toradex.com

Changes in v3:
- Drop the Cortex-M7 remoteproc and UART_4 overlay patches, which are
  now sent separately (Frank)
- Collect Frank's R-b on the dt-bindings patch
- dt-bindings: Keep the all-ones gpio-map-mask and gpio-map-pass-thru,
  as discussed on v2:
  https://lore.kernel.org/r/20261021-huddling-fabulous-75f0298c2fad@spud
- Point to v3 of the fw_devlink nexus series
- Rebase onto imx/dt64; drop the dependency on the Verdin iMX8M Plus
  display overlay series, which is deferred
- Link to v2: https://lore.kernel.org/r/20261001-verdin-imx8mp-hmp-camera-ready-v2-0-7d1343ecd3ec@toradex.com

Changes in v2:
- dt-bindings: Drop the unrelated GPIO controller node from the example
- dt-bindings: Describe the physical connector (24-pin, 0.5 mm pitch
  FFC/FPC) shared by Toradex carrier boards, following the discussion
  on the compatible name
- Keep the toradex,camera-connector compatible, the all-ones
  gpio-map-mask and the absence of gpio-controller
- Rebase
- Link to v1: https://lore.kernel.org/r/20260910-verdin-imx8mp-hmp-camera-ready-v1-0-3c9349ecdb9f@toradex.com

---
Ernest Van Hoecke (4):
      dt-bindings: connector: Add Toradex camera connector
      arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
      arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
      arm64: dts: imx8mp-verdin: Add Mezzanine OV5640 overlays

 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 arch/arm64/boot/dts/freescale/Makefile             | 29 ++++++++
 .../dts/freescale/imx8m-verdin-ov5640-24mhz.dtso   | 17 +++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtsi    | 71 +++++++++++++++++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtso    | 18 +++++
 .../boot/dts/freescale/imx8mm-verdin-dahlia.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi   | 12 +++-
 .../boot/dts/freescale/imx8mp-verdin-dahlia.dtsi   | 17 +++++
 ...din-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso | 21 ++++++
 ...dev-mezzanine-ov5640-24mhz-default-jumpers.dtso | 19 +++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi | 28 ++++++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso | 21 ++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtsi | 33 +++++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtso | 20 ++++++
 .../imx8mp-verdin-dev-mezzanine-ov5640.dtsi        | 77 ++++++++++++++++++++
 .../boot/dts/freescale/imx8mp-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi   | 11 ++-
 22 files changed, 592 insertions(+), 2 deletions(-)
---
base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
change-id: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>


