Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D99606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YpmnwXLk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FI3+7v3z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=; b=YpmnwXLkZgYaTNDxrX7lMfpsIZ
	aSiM/mHT0RYJ3CJOTOLXwC7LXn3XoEHdd8XnSYmAXudCk2sJFyIF23fP/U4e3WWcvdTXXs7k6htL1
	2hgvKSIsaiKKmHV1zeD/iZOWgAf/k49ixj+lkB6Eq3ly75sJ5LTFZdaMPfEekdvXQz6s3EZFvl0CW
	vnRmDndTCW1aFl+A5agGrmTTgLp8zsi8XiB2E38Fcd/QLnkCopuuda3COQwMjrFnpmi/SUy7qo/jZ
	JY9F1d7N4TojN0YvwH2RjtVccwxLNMz7zCwIFT6TMcbDIFmoKXt7Bmyoowm1ovaaydCJDUE67BWpK
	wdP/ZG3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cD-0000000FGg7-1nLT;
	Thu, 03 Dec 2026 16:25:01 +0000
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9c9-0000000FGfP-2L23
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:24:59 +0000
Received: by mail-vk1-xa32.google.com with SMTP id 71dfb90a1353d-5edf97136aaso8528894e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315094; x=1796919894; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=FI3+7v3zW9sO9I1ECwoDRHKHHVp18tlISLV/dPilhEjB2HKJ6RAdypYsqNatWQ0tWV
         dQxCZAgcxdHMNDGd+DcceCPsXQmG5eG8+oiW5BAqqIevmVpphWMqPdBSZEcpHqXS8swp
         yC0PxO4+JivuUR2b+KqlNRLVNQ+AqAYJyqki6Eo0N7u3TyvQGrEcHLeqafpizD0nt7p3
         Rml0lfaJCO032NZKTdzeN2OAo3Hgf6drBolmUkU1th55Tc/xSThnuaVG3g77LU4gifNk
         d7N4POAYVhuA0study+7pwOXGX4fyVvTIU5PVTncCVZjjWwi2yD5LWq4Ye1I7plIUMJ9
         1N+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315094; x=1796919894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=JDEOfzGD+rImiBnzAAOTmE2ISELajSz/sHd3o3LekVAMMwOsCixAl7EX9YCTJVV444
         c2+uK5HkhBcYDGtzs8vYnAyD7ZjgMQxXW2GJMHx/319Z/DXqGThkIryb3lNGIraAfYHF
         1xpQ4UYa0MC1y2DKfA8Pxjx6RPFwZlCsGkUcrEYFYFom5GtfOtA5d0TlVqfo2y6kXLq2
         8rw097ov2XDWmpY0Bjvt99RLKWcbaj48b27pDYehT5NHz8ApVbMmy47a5So8kE0o1j0m
         rKV7HgDTv3OpWwBYmambMZurCNmEes0LExQ0vKO7EbgcF3TJ31JYXrvvHTsv5WeLvV/F
         +cKw==
X-Forwarded-Encrypted: i=1; AL+hErF9HTmNEkFw4xJ2rR/pPpLfBCYW52SJLfaAPi59dYfgwhLTAujJjxyDJqwdpMkh5ZobK7Hg/a8VQfRBHZQ5XEPM@lists.infradead.org
X-Gm-Message-State: APuU4Z+X2vBu8yzPpTvMhFqjZ9wltIpRvaoR0CQZBKFwMnXKGvLAGUhP
	ZToSe2/qmZmXY6sZ2YdtHvdFc85Rehm+8FMNjAra/GgR/pbigni74/H1wn/iaQ==
X-Gm-Gg: AZFdTZc91k037vml7RMaY92sTHxihTQMwlUo3hZZvWNUVAIyvkL8o/QME0fgamwFvGp
	HO5m2onqlL0tf/Ive7FMFpbaeShlMW2lG6G1K01c5/R4VTrlYpXpuN71GQ6WD7Iscir+1rkQj9d
	uVSzYGrzwUfHw5mYWFaLSFwHLe5owT4ZhFRRY64rQEd3BJ77LGyrMzdSmbsLvp+rZPimG7vZxb5
	+xAyb05o8TUk+sUOrmbUVgu69u09b5fP5D9Uypb7jsUCb5WMFioYlL+cMBTn2x6SmhDJ1yI8sPb
	iYCz1PCCwXZxr0UqNUeCcfCcC29K03Wv8F6Q9dmACqv+26g4Grb0SfSAWmTFw+dlSw47pRlepLO
	7UwN5uBH+7jp1BMlLKHTthvbaS/3sIs8RQwVxXG3xcHhyswqEnA0RUyblDbIsIPLtPRgGb17OLv
	Ajmgd64ZQ/h2DdulU4hqcmupHq2Zywo0CNAx/xbjprKHHOlw0XR/KKeFNRybxTT/qyFg6wrTpBu
	O2Ekh/wHENNcTQ6Hg1CsSuNC/BukvhBSgrrhIn12St6ZO6SSo78iDG2dew7mvLEsAfHRpCj/25f
	x/LV9fCOg2BmiV6Eo8v88nVN6KjrJ3zIzN5GlpHDkHov5Ml8pBKCFbfxzbKMyG5wLZepC6I6Bz4
	cJU3/
X-Received: by 2002:a05:6122:3b84:b0:5c9:a60b:e5a6 with SMTP id 71dfb90a1353d-5ee8af7690fmr31390313e0c.17.1796315094269;
        Thu, 03 Dec 2026 08:24:54 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10286939e0c.10.2026.12.03.08.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:24:53 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Thu,  3 Dec 2026 11:24:50 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_082457_708960_2CBF33CF 
X-CRM114-Status: GOOD (  11.20  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.

Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com

Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
and W=2 CHECK_DTBS=y. The three schema prerequisites, in apply order:

  AXP318W PMIC v9, 3/5
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-3-986b68f3c4a0@baylibre.com
  Pinctrl IRQ-bank v4, 2/3
  https://lore.kernel.org/r/20261203024338.13729-3-pmazzini@gmail.com
  A733 UART binding v3
  https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

The A733 CCU support is in the base. The remaining runtime dependencies
are the full PMIC and IRQ-bank series, the UART driver patches, firmware
clocks for warm reboot with vendor firmware, and automatic pinctrl
voltage detection:

  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
  https://lore.kernel.org/r/20261203024338.13729-1-pmazzini@gmail.com
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com

Card-detect interrupts on the A7S also need Vinicius' "pinctrl: sunxi:
a733: do not switch the mux to read IRQ lines", in pinctrl fixes as
a256b8c8083e, outside the stated sunxi base.
https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedrosa@gmail.com

Boot: the v7 DTBs have yet to run on hardware. The DTB changes from v6
are listed in each patch.

- Norman tested v6 1-3 on A7S with his own firmware. The PMIC rails
  read back inside the v7 bounds. PMU counting and overflow on all
  CPUs, MMC reads and write/readback, EEPROM reads, warm reboot and
  power-off worked. Card hotplug worked with the EINT-mux fix.
  https://lore.kernel.org/r/z51JFKDjnRGxR5v8f-2sigY7Ih39S9_hQJF-C7-0jwRzGvAZcyniqmAsBFOyj_Vci0JDoXGMbuWcop6uSGRMUon5bqjJFMIjMk9jN8TbaLU=@proton.me
- Alastair booted the v6 DTSI on an Orange Pi 4 Pro.
  https://lore.kernel.org/r/20261127112608.2586434-1-alastair@d-silva.org
- Vinicius tested the v5 DTSI on A7Z v1.11, and Andre tested A7A with
  the board file in 5/5, as described in the v6 cover.

Still untested: physical rail voltages, EL2 interrupts, ITS/MSI,
stimulated PMIC/NMI interrupts, suspend, 1.8 V SD signalling, EEPROM
writes and write protection, the MMC2 eMMC pins, A7Z v1.10 pull-up
behaviour and A7Z v2.00.

Jernej asked for the board MMC0 supply to come from a Port F regulator
provided by the pin controller. That needs a pinctrl binding and driver
first, so v7 still uses SWOUT2.
https://lore.kernel.org/r/Z0TCXVcTQNqeYPeVJpqj-w@gmail.com

Andre Przywara (1):
  arm64: dts: allwinner: add Radxa Cubie A7A board

Enzo Adriano (3):
  dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
  arm64: dts: allwinner: add A733 SoC description
  arm64: dts: allwinner: add Radxa Cubie A7S board

Vinicius Pedrosa (1):
  arm64: dts: allwinner: add Radxa Cubie A7Z board

 .../devicetree/bindings/arm/sunxi.yaml        |   8 +
 arch/arm64/boot/dts/allwinner/Makefile        |   3 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 378 ++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 328 +++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 340 +++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 ++++++++++++++++++
 6 files changed, 1728 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi


base-commit: e100b2aed274024be7608900fafdc59a386edb3e
-- 
2.53.0


