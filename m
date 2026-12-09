Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB36606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=su1uEDJm;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AI4WDMYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=; b=su1uEDJmm1Ii26FpV4rpMMwSr7
	UlEGXSCwJw0xdRh4rjLSFTTR0EB+1E5E7/BYF8tX9JSehZeKwmxGU1BmpZmBo80tbZrGYEsgEFnm7
	KIujCkC2qoP2+xxgwOptAuWv9o/2+DZf7hY9qYre7RinNT+v4pYK9BrjGij2IiEB6XXOmm8R3vjF7
	dp0rmCsX9ryjAcAYnyqtqs7rpLr0Hsp6GkJhprX8J8lSO1T6Cky8ZOI4UxK6J+M+v0+Z06GgRNcKF
	+5Kna2vgd0PZmisgfUOE8iHCeu2vg3vRUQ7DZDNAyztcmlfIw8ZJFJ1ulGPcwd9SFeT/sZMtOb9nh
	hVds+DvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKo0-0000000Ci78-0QJq;
	Wed, 09 Dec 2026 16:46:12 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKnw-0000000Ci55-2NpN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:46:11 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 43694202155;
	Wed, 09 Dec 2026 17:46:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=;
	b=AI4WDMYgEjyIlvH96T5PrMlPTrZpmKuapHzVvGZomw+NMHPcyZ9UNCvQuKwlynyX6/50zu
	iF0GR47DkDHCfextQWVQK/Fs0geBYNOceyUF+ZMWkFlN1i9M9CwM88+9G1wzgK2Ph+QIWJ
	3jYwghxOIcrWpe4RbzVl2CNYwTZTKQM8bzlZH9eotgrqioGpf/N0ExtlHfYBdinleYcTU/
	d86fnhvTriHl27PicgiirfmZyYrnmCiJa6eMPjNIoiKEZ9PyNZ0HykAGDdd85kw9BqTQlE
	bAOizzqrGmG8vqYkAwCeBVtnOKlpUub5z18kLdyYfeFyGcwrmElxHY8lmi1kPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=;
	b=EnFfHegMa8Rd2enQoYBNz0Ig4CKTJRVjymi0N5nLO050iDO1v0ilU4kBJgZn3Jhvsu66k7
	n4uOtnQO+ebLT7BCjFxPbZSnAebsTiop9/ilXrwdx5vBYZ4im/LM6HMQHroOXi4qXHdh+2
	8f3HQhUoe8U4Ul447lMR+LefEQnAi0xKSZ6Rsm/IGxJtvGSfAAzpL9xPDSPW5JqGRTeEYT
	Mx4DJcGBPab0Uena2AljfBCn1+0Tp1tntLllXbHCSTkSgTLW7mYSRKZRylUtrFiadHEwS9
	dwXaKWSTnT/SpC0LVodQgynAEEZMwqyysWq84Nm5pR1RYIkwSDt9OhKzuMiXPw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796834762; a=rsa-sha256;
	cv=none;
	b=QSA8JTjLVe4O6FWmh0KdlkREsMiIfUeTZbQzq2iGgymiaMHTYU+QSnMXRZ9npBJhB/vaa+
	oMSs3M3YZvICSFR1a6s4x4LAI+obERkm5riVgbkzshYlGv0OGf+H6BkPj26hVfyL/U/ZwD
	HeFaUQeUFucbFadtWfsSGZWO5did/pCMm5deK4OvKWsBQfDoM1Vd7jQHqX6mZ0cta+sQ7l
	L6yTzhdn0JzsJ6H/JiMw8Fxb2blB+uIyxup/QjvM1q7UAxNl6VVRuKTXmg6h1ee+Ja2twN
	JLh9x4+Dgns7xusl+fFi2sz0Z+plAwi3Sej9+tb0V9ToLKbkI5oUzb+OENW5hw==
Received: from dude05.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::54])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <p.zabel@pengutronix.de>)
	id 1xbKnq-0006PV-0c;
	Wed, 09 Dec 2026 17:46:02 +0100
From: Philipp Zabel <p.zabel@pengutronix.de>
To: soc@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [GIT PULL] Reset controller updates for v7.5
Date: Wed,  9 Dec 2026 17:45:51 +0100
Message-ID: <20261209164557.373207-1-p.zabel@pengutronix.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_084608_779625_18DF9C8B 
X-CRM114-Status: GOOD (  12.26  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear arm-soc maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/pza/linux.git tags/reset-for-v7.5

for you to fetch changes up to b2098946f4c319abf6ddbb5dea434f94cf040961:

  reset: imx8mp-audiomix: select REGMAP_MMIO (2026-12-09 17:08:42 +0100)

----------------------------------------------------------------
Reset controller updates for v7.5

* Serialize concurrent operations on shared GPIO resets to make sure API
  promises are upheld.
* Fix acquisition race for exclusive reset controls.
* Add RZ/G3L support to the rzg2l-usbphy-ctrl and
  renesas-usb-vbus-regulator drivers.
* Add Apple SoC CIO reset controller driver.
* Add suspend/resume support to the rzv2h-usb2phy driver.
* Add KUnit test cases for the reset controller framework.
* Add Realtek RTD1625 reset controller driver.
* Add ZTE zx297520v3 reset controller driver.
* Add POWER_SEQUENCING dependency to the rzg2l-usbphy-ctrl driver.
* Select REGMAP_MMIO for the reset-eic7700 and reset-imx8mp-audiomix
  drivers.

----------------------------------------------------------------
Alvin Šipraga (1):
      reset: fix racy acquisition of exclusive reset controls

Arnd Bergmann (1):
      reset: rzg2l-usbphy-ctrl: add power sequencing dependency

Biju Das (5):
      regulator: renesas-usb-vbus-regulator: Rename platform device to rzg2l-vbus-regulator
      dt-bindings: reset: renesas,rzg2l-usbphy-ctrl: Document RZ/G3L support
      reset: rzg2l-usbphy-ctrl: Introduce info struct for match data
      reset: rzg2l-usbphy-ctrl: Add RZ/G3L support
      regulator: renesas-usb-vbus-regulator: Add RZ/G3L VBUS regulator support

Cheng-Yu Lee (3):
      dt-bindings: reset: Add Realtek RTD1625 reset IDs
      reset: Add Realtek basic reset support
      reset: realtek: Add RTD1625 reset controller driver

Geert Uytterhoeven (1):
      reset: rzg2l-usbphy-ctrl: Permit disabling POWER_SEQUENCING again

Pengpeng Hou (2):
      reset: eswin: eic7700: select REGMAP_MMIO
      reset: imx8mp-audiomix: select REGMAP_MMIO

Rob Herring (Arm) (1):
      dt-bindings: reset: Remove orphan bt1-ccu.h

Shengjiu Wang (2):
      reset: core: Serialize concurrent deassert/reset of shared resets
      reset: gpio: Set can_sleep for the shared reset serialization

Stefan Dösinger (1):
      reset: zte: Add a zx297520v3 reset driver

Sven Peter (2):
      dt-bindings: reset: Add Apple SoC CIO reset
      reset: Add Apple SoC CIO reset driver

Tommaso Merciai (1):
      reset: rzv2h-usb2phy: Add suspend/resume support

Tzung-Bi Shih (1):
      reset: Add KUnit test cases

 .../devicetree/bindings/arm/apple/apple,pmgr.yaml  |  12 +
 .../bindings/reset/apple,t8103-cio-reset.yaml      |  61 ++++
 .../bindings/reset/renesas,rzg2l-usbphy-ctrl.yaml  |  41 ++-
 MAINTAINERS                                        |   9 +
 drivers/regulator/renesas-usb-vbus-regulator.c     |  75 ++++-
 drivers/reset/Kconfig                              |  32 ++
 drivers/reset/Makefile                             |   5 +
 drivers/reset/core-test.c                          | 365 +++++++++++++++++++++
 drivers/reset/core.c                               | 241 ++++++++------
 drivers/reset/realtek/Kconfig                      |  19 ++
 drivers/reset/realtek/Makefile                     |   3 +
 drivers/reset/realtek/reset-rtd1625.c              | 262 +++++++++++++++
 drivers/reset/realtek/reset-rtk-common.c           |  73 +++++
 drivers/reset/realtek/reset-rtk-common.h           |  29 ++
 drivers/reset/reset-apple-cio.c                    | 200 +++++++++++
 drivers/reset/reset-gpio.c                         |   1 +
 drivers/reset/reset-rzg2l-usbphy-ctrl.c            |  92 +++++-
 drivers/reset/reset-rzv2h-usb2phy.c                |  61 +++-
 drivers/reset/reset-zte-zx297520v3.c               | 237 +++++++++++++
 include/dt-bindings/reset/bt1-ccu.h                |  34 --
 include/dt-bindings/reset/realtek,rtd1625.h        | 171 ++++++++++
 include/linux/reset-controller.h                   |   4 +
 22 files changed, 1877 insertions(+), 150 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reset/apple,t8103-cio-reset.yaml
 create mode 100644 drivers/reset/core-test.c
 create mode 100644 drivers/reset/realtek/Kconfig
 create mode 100644 drivers/reset/realtek/Makefile
 create mode 100644 drivers/reset/realtek/reset-rtd1625.c
 create mode 100644 drivers/reset/realtek/reset-rtk-common.c
 create mode 100644 drivers/reset/realtek/reset-rtk-common.h
 create mode 100644 drivers/reset/reset-apple-cio.c
 create mode 100644 drivers/reset/reset-zte-zx297520v3.c
 delete mode 100644 include/dt-bindings/reset/bt1-ccu.h
 create mode 100644 include/dt-bindings/reset/realtek,rtd1625.h

