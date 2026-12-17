Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392EC606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VhfpQK+q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWKv9SD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=; b=VhfpQK+qV4FRTQvgLua5PAgVHg
	lDyj66GGZ5nehx1FFrkNJsCuQbSeaEflQSa80Rd0SiwSNyqY8UqMgvosKcl/AGCmQwNhkKVeuzBfk
	eKQTN4784Jp9zI8zVLFILNe7JnYJkvUikAgqeGctC2mz5ipwC+MkrcVLES/GLfsoz7qicmxQjRl4/
	HZ4faUPamjM04yuvzUYE90bEyloalKJGQ9De5aIZUbWl0nzso8+3xiXu1LcR+my26X+O7ZrBAIH6o
	lU86nqU60HrJ2rrv44dFyroseloDEb2oeCFnxMH/rO8AKDHXbaqMKRT0iLyQ+DVN/DQYBEs6aflAL
	ftga4aBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEit-0000000HS2v-0TTJ;
	Thu, 17 Dec 2026 16:52:55 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEip-0000000HS0x-3WPa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:52:53 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33fb4680717so12638eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526371; x=1798131171; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=zWKv9SD0gcGAC+3/+hMP1AK5eSblMp3xjEflUH8Xrcvthnsu6GvCee3PXe5fG1IkMe
         B7VF2A9/4ooblmWBu+OwQmmvRAN4pvgzw9f1uRw/uduAT/QUi1GoCzx40P2AXYEWCVyI
         kEzhD++K06Jb4JYiCIxDY/EnKRy0xHGtpV2PgrKXCdyfpeSkQbSE0pGvHMp3W0xj+eL6
         Fmt7qd4ejQ+NDbUBP+n1o9hLQDGiVJjV2vLnCA4J/IPHwz8nWWganwuIU9wdRuifSM6X
         UCHVXg1RMZDqlipOLyuVloYUQfaIVr48U7v3CsoXrq98WdKoI1pquG5uFi2tFqdyFenU
         TNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526371; x=1798131171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=AUUOJP9z1F9T+JeG5z4dXaqn59zEKuJUZJZHNcaYp3pWcKLzi6oPz2bG2JRDYJjOOm
         U8Y1djCDuND6vWZhHZoIXO7OwaLuBu5Kl3g1v3TJ1mBnF9yHVzBjLK3+8zudun6mvx8F
         7EfxZUGyTWj/+Q2rY4ETOEqfK2O3Cwq5C1Q39xX0TvcDyldzaDkf/THg8k7W9MVSfZtv
         npfeVVirKoXks/TJ7b+KVnrhfgIYyPRR3k2qNaiWrsZ/snpomVNbE87T76MyInBDMSj4
         v0DTEG339e8U0PDc/ZFcXFUaKQ269to+RLJ0iWSotLgC3WSMjUTSifaFNWzM2Y/INuWA
         dqXQ==
X-Forwarded-Encrypted: i=1; AL+hErHNxcIJDVJhpOVD85O6pk+mrawmJ1zlb4PYQ041oIEckzOdWmfsHA/LLVLcBhjzZHO8MgM2L0uFLer8jnzPtjrB@lists.infradead.org
X-Gm-Message-State: AB4q+uF0YnXEu0M/Zt7xDVCgX9OQKqBcBJq7ktq798b3vy49JjLlFsKL
	1zBut5OLR7YxkEkG/GLn+KmRaediDFbhRxwBXEAU6axes1dOKJaUbjC0
X-Gm-Gg: AZFdTZdXwHXjWXweT/yskw4+8RyWNxILIhAWvf5cyBYW1adwJeP4eQw6zLGp46fH7Cv
	HnHvKY7LZMN7xZOx9CQyCQ1tRK4q+E8kKuCvXCrRpjppSHFWAOl4Ws5jIun/oWjD+yxmwTB93yS
	1eP3cXb2FzCHUGNM2iqdAxOI8eT8wec1R5mPvX/1xDx2axldNWr/UGA9vDWn28Z+DF8f9MwPJYu
	dfpINji7otxVOxKFOY3xddG0zq5FzQY3sES+w5IZV76NesZ4qIxqydXIVRV6P6NXr46qxqPMzhg
	hVpThyWpUAb5cIF4ZYQjGu/sNShcFExGhTbUCO4k0pmW8A5JCInfAHJXgO8eMV27nw/NpwmX4Am
	8n3oLRdREQ6EHLuGL+9RN9aybrnfDmaYrf/xLjoBMTfOwcUgH/AKIeceUSFEse98aCLuUNJ7YAz
	PA2xk4r8Cx+wmewu5LeQWlRC9W3IuJxS+PFyjz0WBcegoi4XJ6bNjWakJK6W/uViEW3pvpCeHm3
	HKDbuPYLvMjDsaJ5QPg0fZUUJMs1DibiXwowMqAOD2HY6CjzZi0Rqv8cblrujGOGUPmzUlZskwe
	37fCdA0U5ebjsshfmtOb0YSHz44dEKOMsHf/bc2y+iekZrEQvSD6qk+l7CS7X6BKXT41/YKByZd
	gFIbr34k/Ngy9KDIaLTu7Y3Tbt/uA37Qmhxbn2NdQCw==
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3160309eec.17.1797526370736;
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 0/3] Add the YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:41 +0000
Message-ID: <20261217165244.2284702-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085252_436312_DA8D2913 
X-CRM114-Status: GOOD (  15.41  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The YourLand CodeBook is a 14-inch RK3588 laptop made by Gedu
Information Technology (Shanghai) Ltd., whose brand YourLand is. This
series adds the company's vendor prefix, nanocode (after its website,
nanocode.cn), the board's binding and the board's devicetree. The
company agreed to the board going upstream; Zhang Yinkui of Gedu is on
Cc.

The board's Bluetooth node uses the BCM43752 compatible from a separate
binding patch, sent to the Bluetooth maintainers on its own:
https://lore.kernel.org/r/20261217165157.2284544-1-weihong.guan@gmail.com
The devicetree depends on it: until the binding is applied, dtbs_check
flags that compatible, so 3/3 should wait for it.

Tested on the machine: a 7.4-rc6 based kernel booted with this
devicetree, built from for-next (b26739a00150): the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, microSD, SPI
NOR, Wi-Fi and Bluetooth (on the fallback compatible), the keyboard,
touchpad and both USB-A ports (USB storage, each with its VBUS switch),
USB 3 on the left USB-C port, the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording (built-in microphone), the RTC, the
lid switch and the charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec. brcmfmac looks
for the Wi-Fi NVRAM as brcmfmac43752-sdio.nanocode,codebook.txt.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Changes in v2:
- vendor prefix nanocode for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland (Conor); compatible nanocode,codebook, file
  rk3588-nanocode-codebook.dts
- the BCM43752 binding sent on its own (Heiko)
- devicetree: comments that only repeated the node dropped (Heiko); the
  two USB-A ports' VBUS switches added (v1 relied on the bootloader
  leaving them on); microSD at most 150 MHz (SDR104 at 200 MHz fails
  reads); GPU sram-supply, microSD supply no longer always-on, no
  cap-mmc-highspeed, nodes leds and charger (Sashiko); the commit
  message says why the left USB-C port is host-only and why the
  headset microphone isn't used yet
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-1-weihong.guan@gmail.com

Weihong Guan (3):
  dt-bindings: vendor-prefixes: Add Gedu Information Technology
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-nanocode-codebook.dts | 1418 +++++++++++++++++
 4 files changed, 1426 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3


