Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D12606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K9n8dgow;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMR6UvSQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FYRceoEj0V62i5YzHGt4+VrxTcQmCyLWU7ntVRxVdhA=; b=K9n8dgowrDeYcJn+5TCSXDWxJ3
	jaddrPVOpfhywFvOiBDs1ClRuap1dj/AEgO6kfUsi44dKz33NsFM9IJko5AITjv992H6bXbwAfkHV
	mgduw0RIAgbZsxsiMxwuOYUXxC50StTTcVkugq1KrYEhF7mlDE45QBen87//GH7VSCIezjK92fBLn
	3+sfzvYhBwNdjL598hOJsZ+ifisCzFbQFSx4NLNKZkpIZ2xlX8TPX+XodyLUaQklkB7NJMT766bk5
	4eO/SQLk5GlQRSQk6RTqpz9UoLg5f/4Jbvujrvox6nuIkteNVHaz8MGMO84GDIZPPtL0svO898sVs
	xAddz/mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY56t-00000005R3I-3wrF;
	Mon, 30 Nov 2026 17:24:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY56s-00000005R2p-40RS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:24:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3109D4178A;
	Mon, 30 Nov 2026 17:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833E01F00898;
	Mon, 30 Nov 2026 17:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059453;
	bh=FYRceoEj0V62i5YzHGt4+VrxTcQmCyLWU7ntVRxVdhA=;
	h=From:To:Cc:Subject:Date;
	b=JMR6UvSQulDeK94NI86vvh3T5CK+QNjsMn6OMDrkXLkuE0Mb8F2DQf6ieO3c2JLc1
	 j7MJWmvWXbMThrIpntOF078hUuaEGY9LWl2VnoKl8LjUI8UDVPhCOaRAHoDh2ybXBa
	 FnSxdFWEnQv/RBoz5INWKY3BH8+ph5JP65O5L1KQQreiQ5eRJFQ8qMa896yFXgsfgK
	 /vH+OUqCIG/SLX0bd8nyJ4IvQmSA10qIX8vqwZ5qREGyXYguDiTdfveoQALFaGQZj0
	 m+F6Vr4BdUNphPNNEhDqdc7OETb8Zie+LCgYr5ihCBPqx0IXZ7VIK2lpK1ZEf1f9+n
	 CvNnJ5lfpoP4A==
From: Jisheng Zhang <jszhang@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v3 00/13] arm64: add Synaptics SL2610 SoCs and RDK boards
Date: Tue,  1 Dec 2026 01:03:33 +0800
Message-ID: <20261130170352.12853-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Add initial support for the Synaptics SL261X SoCs and corresponding
RDK boards.

The SL261X SoCs include five pin-to-pin compatible SoCs: SL2611, SL2613,
SL2615, SL2617, and SL2619.

Only reset, pinctrl, clk/pll, uart, gpio, i2c, spi, i3c are included in
this series. The support for Ethernet, USB, SDHCI, CAN, DMAC, XSPI will
be submitted after this series is merged.

Since this series may be split once got acks from maintainers. So a
consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.

Hi Linus Walleij, Conor,

I didn't split the series in this version, because the same syscon node
exports reset, pinctl and clk, so I want to collect some acks before
split.

And query one question: the reset IDs, clk IDs header files are
needed by both pinctrl/reset drivers and soc dtsi/dts, so I'm not sure
how to split the series, any suggestion is appreciated.

Thanks

since v2:
 - fix a typo in "GPIO54" offset, 0x887c instead of 0x87c
 - adopt Philipp suggestions into reset-sl2610.c
 - put sl2610-syscon.c into mfd/ instead of soc/synapitcs/
 - dt coding style fixes
 - Drop bootargs
 - Split the binding file
 - move i2c timing properties to board dts

since v1:
 - rebase on latest rcN
 - drop some patches which have been merged
 - let the "gbl" node export pinctrl/reset/clk devices with
   MFD_CELL_NAME()
 - use <linux/platform_device.h> instead of <linux/mod_devicetable.h>
 - adopt some coding suggestions from Uwe
 - Use 0 and 1 to select normal and strong pull-up on 10-bit pads 
 - collect Acked-by tag


Jisheng Zhang (13):
  arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
  pinctrl: berlin: use u16 instead of u8 for the offset
  pinctrl: berlin: enable module build support
  pinctrl: berlin: add optional pinconf support
  dt-bindings: soc: synaptics: add SL2610 system controllers
  soc: synaptics: add SL2610 system controller support
  reset: add Synaptics SL2610 reset controller support
  pinctrl: berlin: add Synaptics SL2610 pin controller support
  clk: berlin: add Synaptics clock controller helpers
  clk: berlin: add Synaptics SL2610 clocks and PLLs
  dt-bindings: arm: berlin: add Synaptics SL2610 SoCs and RDK boards
  arm64: dts: synaptics: add SL2610 family SoCs
  arm64: dts: synaptics: add SL2610 family RDK boards

 .../bindings/arm/marvell,berlin.yaml          |  20 +
 .../synaptics/syna,sl2610-avio-syscon.yaml    |  44 +
 .../soc/synaptics/syna,sl2610-cpu-syscon.yaml |  58 ++
 .../soc/synaptics/syna,sl2610-mcu-syscon.yaml |  97 +++
 .../soc/synaptics/syna,sl2610-soc-syscon.yaml | 104 +++
 arch/arm64/Kconfig.platforms                  |   4 +-
 arch/arm64/boot/dts/synaptics/Makefile        |   5 +
 arch/arm64/boot/dts/synaptics/sl2611-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2611.dtsi     | 476 +++++++++++
 arch/arm64/boot/dts/synaptics/sl2613-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2613.dtsi     |  12 +
 arch/arm64/boot/dts/synaptics/sl2615-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2615.dtsi     |  46 ++
 arch/arm64/boot/dts/synaptics/sl2617-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2617.dtsi     |  46 ++
 arch/arm64/boot/dts/synaptics/sl2619-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2619.dtsi     |  44 +
 .../boot/dts/synaptics/sl261x-rdk-common.dtsi | 137 ++++
 drivers/clk/Kconfig                           |   1 +
 drivers/clk/berlin/Kconfig                    |  34 +
 drivers/clk/berlin/Makefile                   |   4 +
 drivers/clk/berlin/clk-sl2610.c               | 360 +++++++++
 drivers/clk/berlin/sl-clk.c                   | 279 +++++++
 drivers/clk/berlin/sl-clk.h                   |  31 +
 drivers/clk/berlin/sl-sysmgr-clk.c            | 241 ++++++
 drivers/clk/berlin/sl-sysmgr-clk.h            |  44 +
 drivers/clk/berlin/sl2610-pll.c               | 145 ++++
 drivers/clk/berlin/sl2610-pll.h               |  14 +
 drivers/mfd/Kconfig                           |  16 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/sl2610-syscon.c                   |  84 ++
 drivers/pinctrl/berlin/Kconfig                |  16 +
 drivers/pinctrl/berlin/Makefile               |   1 +
 drivers/pinctrl/berlin/berlin.c               | 255 +++++-
 drivers/pinctrl/berlin/berlin.h               |  17 +-
 drivers/pinctrl/berlin/pinctrl-sl2610.c       | 759 ++++++++++++++++++
 drivers/reset/Kconfig                         |  13 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-sl2610.c                  | 224 ++++++
 include/dt-bindings/clock/syna,sl2610.h       | 131 +++
 include/dt-bindings/reset/syna,sl2610-reset.h |  80 ++
 41 files changed, 3904 insertions(+), 20 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-avio-syscon.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-cpu-syscon.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-mcu-syscon.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-soc-syscon.yaml
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2611-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2611.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2613-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2613.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2615-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2615.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2617-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2617.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2619-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2619.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi
 create mode 100644 drivers/clk/berlin/Kconfig
 create mode 100644 drivers/clk/berlin/clk-sl2610.c
 create mode 100644 drivers/clk/berlin/sl-clk.c
 create mode 100644 drivers/clk/berlin/sl-clk.h
 create mode 100644 drivers/clk/berlin/sl-sysmgr-clk.c
 create mode 100644 drivers/clk/berlin/sl-sysmgr-clk.h
 create mode 100644 drivers/clk/berlin/sl2610-pll.c
 create mode 100644 drivers/clk/berlin/sl2610-pll.h
 create mode 100644 drivers/mfd/sl2610-syscon.c
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c
 create mode 100644 drivers/reset/reset-sl2610.c
 create mode 100644 include/dt-bindings/clock/syna,sl2610.h
 create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h

-- 
2.55.0


