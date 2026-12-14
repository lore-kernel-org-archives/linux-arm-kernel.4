Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D6D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UwUmB1/J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmsISSTT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W+YGK2xfLv9KUY22VCbCDb8xzGfUjMECkg399Nz7Jcw=; b=UwUmB1/J6BSnjFkLx/vkqiv6FN
	NqfNQSGRhEBm+YIAFVHJqo3JvaQG+OQx3AREKkveNOhUTpUDBYbUfDYHfoPWpqfEKUazGOql+2cXl
	ia18WMbSjqaCGtJbd2I/ZGYvrmT/PKuaXkiufOx/pI3JYiJIL3HJ99PeqiAKb5i6b6ZSjehqU0uL7
	KmJVI0IkOki1ycG6O16c676qKo/b3vAHleUDwIdygRNpKUVjmrZRYJRPXFe+8dbmu/mfjMaaIKm3N
	coh7EuKOmXVtO8xABwGMVL1m3aJ8vzT61D2X7HeLzsVpxJO60yCTVAZICJW3JjjLTUoyPwRr/9D6f
	fENz+zdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdESZ-000000092Ij-02NF;
	Mon, 14 Dec 2026 22:23:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdESW-000000092IS-3Kj3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:23:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 411F541237;
	Mon, 14 Dec 2026 22:23:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8551F01564;
	Mon, 14 Dec 2026 22:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287032;
	bh=W+YGK2xfLv9KUY22VCbCDb8xzGfUjMECkg399Nz7Jcw=;
	h=From:To:Cc:Subject:Date;
	b=jmsISSTTbzbyocTYelzdEdaj2ULXPfhk1M+wQZwQzcLI3310PLolc1mulglmV2xaF
	 pOOdgzu73UVoMYdYiXKQ2a2Zob8P6gkqD4lCGaYep0hY0Fv4cRr3ZXGIEXD452gUEn
	 eMma/wspfJREtTm0PQKEUyX3WBmAbW7AC3TrI8gpqMePKloEnp5NFix34uI0nvO2OM
	 YAQ/6ZlIVx+zHPFjlYTAVKIRNYDCRaVWMCMzEiRCS+Jqq/jqPmgiajM7jRoj6OW2L2
	 yT6ZzWqcBiSSB3tlV1nnSm2NsMBX87QHaz7fA0fYF5boeMxHU7bjbj3WrcQpX0IZ3E
	 PppH3sX+QY2YA==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Nizat Mikayilli <nacht@dxdmail.cc>,
	Xilin Wu <sophon@radxa.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	David Heidelberg <david@ixit.cz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephen Chen <stephen@radxa.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Aaron Kling <webgeek1234@gmail.com>,
	Ayushi Makhija <ayushi.makhija@oss.qualcomm.com>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	=?UTF-8?q?Dawid=20Wr=C3=B3bel?= <me@dawidwrobel.com>,
	Demeter Barna <me@fromdisposition.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Marco Mattiolo <marco.mattiolo@hotmail.it>,
	Marko Zidaric <darkobas@gmail.com>,
	Oleg Keri <okerixx@gmail.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Yong Zhang <zy349931@163.com>,
	Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm64 DeviceTree updates for v7.5
Date: Mon, 14 Dec 2026 16:23:45 -0600
Message-ID: <20261214222347.1457734-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I know we're getting close to v7.5 merge window, hoping you can consider taking
this (and the following two PRs) for v7.5 as well. If not, I'll rebase them on
the upcoming -rc1.

Happy holidays,
Bjorn

The following changes since commit 3992fe79694c1f69e85c1e23d2669824d0b2a9c5:

  arm64: dts: qcom: sc8180x: add ADSP APR audio services (2026-12-09 12:57:45 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-for-7.5-3

for you to fetch changes up to 457855803966543b2fa0d6407e87df50820ec572:

  arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin (2026-12-13 21:21:48 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 DeviceTree updates for v7.5

Enable UFS, USB 3.0 and HDMI on the Radxa Dragon Q6A. Match the current
boot firmware's reserved-memory layout, use board-specific compute DSP
firmware, and keep Linux from accessing firmware-protected QSPI resources.
On Kodiak, enable wakeup from the secondary USB controller, give the
camera I2C buses stable numbering, and prefix the DisplayPort audio
controls to avoid mixer name collisions.

Enable audio on the Nord RRD and the Adreno GPU on the Fairphone 6. Add
USB-C data and power role switching on Valve Deckard, describe the
PM8550B Type-C and VBUS resources it uses, and keep its USB supply on.
Enable the compute DSP and fourth PM8550VS on the Samsung Galaxy Tab S9
Wi-Fi, and describe its fuel gauge, thermistors, flash LED and vibrator.

Describe the Lenovo Yoga Slim 7x embedded controller for thermal and fan
monitoring and keyboard backlight control, and enable the supply needed
by its third USB-C port's USB 2.0 repeater. Add the touchscreen on the
Mahua ThinkPad T14s Gen 7. Describe Wi-Fi and Bluetooth through the M.2
Key E slot on the Glymur CRD and the soldered-down M.2 modules on the
Mahua ThinkPad T14s Gen 7 and Dell XPS 13 9345.

Add SM8750 CPU operating points and interconnect paths to scale DDR and
last-level cache bandwidth with CPU frequency. Add the camera clock
controller interconnect votes on SM8750 and Eliza, and correct the
SM8750 MTP panel supply voltage. Describe the SM8350 UFS inline crypto
engine and add operating points for the Shikra SD inline crypto engine.
Fix the SM8550 transmit SoundWire port configuration so it matches the
hardware.

Describe the Pixel 3 and 3 XL fuel gauge and touchscreen bus-switch pin,
and link the OnePlus 6 and 6T fuel gauge to the charger for power-change
notifications. Describe the Bluetooth control GPIO on the Xiaomi Mi
Pad 5 Pro variants. Fix SD card detect, touchscreen interrupt flags and
volume-down pin configuration on Sony Xperia Nile devices.

Complete the SDM845 DisplayPort audio description. Revert the LG G7
ThinQ display description to remove validation warnings: neither the
panel binding nor the driver was merged.

----------------------------------------------------------------
Aaron Kling (1):
      arm64: dts: qcom: sm8750: add cpu OPP table with DDR and LLCC bandwidths

Abel Vesa (3):
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add touchscreen support
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe WiFi/BT M.2 connector
      arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe WiFi/BT M.2 connector

Alexey Minnekhanov (3):
      arm64: dts: qcom: sdm630-sony-nile: Set pin properties for volume down
      arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen interrupt flags
      arm64: dts: qcom: sdm630-sony-nile: Add missing SD card detect GPIO

Ayushi Makhija (1):
      arm64: dts: qcom: sm8750-mtp: Set sufficient voltage for panel nt37801

Bjorn Andersson (1):
      Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display panel"

David Heidelberg (3):
      arm64: dts: qcom: sdm845-google: Add MAX17201 fuel gauge
      arm64: dts: qcom: sdm845: DP output must have sound-dai-cells property
      arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to charger

Dawid Wróbel (1):
      arm64: dts: qcom: sm8250-xiaomi-elish: add BT swctrl-gpios to qca6390 PMU

Demeter Barna (1):
      arm64: dts: qcom: sm8350: Add the inline crypto engine

Kuldeep Singh (1):
      arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node

Luca Weiss (1):
      arm64: dts: qcom: milos-fairphone-fp6: Enable GPU

Marco Mattiolo (1):
      arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin

Marko Zidaric (1):
      arm64: dts: qcom: glymur-lenovo-yoga-slim7x: Enable SMB2370_2

Neil Armstrong (3):
      arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
      arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as always-on
      arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector

Nizat Mikayilli (6):
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable CDSP
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add GPIO vibrator
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add rear flash LED
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add board thermistors
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable PM8550VS-C
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge

Oleg Keri (1):
      arm64: dts: qcom: glymur-lenovo-yoga-slim7x: add the embedded controller

Shawn Guo (1):
      arm64: dts: qcom: nord-rrd: Add sound support

Stephen Chen (3):
      arm64: dts: qcom: kodiak: Add I2C aliases for CCI
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Correct GPIO_27 label
      arm64: dts: qcom: kodiak: Mark secondary USB controller as wakeup source

Wenmeng Liu (2):
      arm64: dts: qcom: sm8750: Add interconnects to camcc
      arm64: dts: qcom: eliza: Add interconnects to camcc

Xilin Wu (6):
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable UFS controller
      arm64: dts: qcom: kodiak: Add sound DAI prefix for DP
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable USB 3.0 and HDMI ports
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use board-specific CDSP firmware
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop QSPI node and reserve its pins
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map

Yong Zhang (1):
      arm64: dts: qcom: sm8550: fix the swr2 port configuration

Zijun Hu (1):
      arm64: dts: qcom: glymur-crd: Switch WiFi/BT to pcie-m2-e-connector

 arch/arm64/boot/dts/qcom/eliza.dtsi                |   3 +
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 112 +++------
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    |  14 +-
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |   6 +
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 151 ++++++-----
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |   8 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts              | 154 ++++++++++++
 arch/arm64/boot/dts/qcom/pm8550b.dtsi              |  47 ++++
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 280 +++++++++++++++------
 .../boot/dts/qcom/sdm630-sony-xperia-nile.dtsi     |  17 +-
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi |  61 ++++-
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi     |  12 +-
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts      |  67 +----
 .../arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi |   2 +
 arch/arm64/boot/dts/qcom/sdm845.dtsi               |   2 +
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  20 ++
 .../boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi  |   1 +
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  13 +
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 147 +++++++++++
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  21 +-
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  52 +++-
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |   2 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 204 +++++++++++++++
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     | 122 +++------
 24 files changed, 1088 insertions(+), 430 deletions(-)

