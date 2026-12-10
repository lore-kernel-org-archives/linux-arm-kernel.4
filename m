Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D89D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rt2WWLzC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ei9JKmwm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fvKJRAqOGQkbT9kDSLlTCI37mrIpS37v4cLC74HkEdo=; b=rt2WWLzCFskBVn9NQh4a0CPdBM
	HebCI8bVumdUXk2iGLR15G5EEd9PhpHs3CwjQDmHSEe3OXJbICDD/Rej+8fx/EWe92uKsTTx4Ah6S
	BLXkb6/RQkymh6cmIErWiTHLparCytdxzNCB9HDe1p7LCZckOEE0i6moFqgDK6zA37vaVNC+QmfI9
	F3USlBKLtGDSsauK7dk5xVQIh2ljdDqevBY/FV0Jr7+PK9+EFhDsAd3qq5OjSxfjPOZzm4hIZ2ipD
	6WQXpZVXonTRTQHXHqb6QYTHsZ0amwaAUeo8FAEplCBnv/kHqiQAlAyM6vGA6UmTHbNK2XnTic7A2
	+lFfuZrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS4N-0000000DXmj-0G0d;
	Thu, 10 Dec 2026 00:31:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS4L-0000000DXmR-2rVJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:31:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 093554415B
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:31:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15921F00936
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862692;
	bh=fvKJRAqOGQkbT9kDSLlTCI37mrIpS37v4cLC74HkEdo=;
	h=From:Date:Subject:To:Cc;
	b=Ei9JKmwmO0+RDHJyfMFBXQFoQy1nJzGUA2ugBdL2kuUmdC72Iqc/5MdpfBCMshdoN
	 wApFn+J8zprx3gzDPfrKdiyXiZ9UjQPmwj78pBz7u40iVK37bmlcmF1g2W3nj0/xoL
	 HqfgxVgOQiuBcJLaAKRxmQIoayLmHRmopguJrPLhbgTNb6cWLnk+T43ZgIczfVQ3TA
	 dW7JAFgub9oIX0Kk2GuzTq5OmppROlFQWQgMZkDkxymMjRFxt6334sbxVkYzfHTWYD
	 n2ftSyu9PgArkY53SsTPnYSVWmdMKjmEcY74TYibTm8z4/5mNMRyiwAJIix7rLI79R
	 oBR83s2twYqIw==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00804c30aso4063201fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:31:32 -0800 (PST)
X-Gm-Message-State: AB4q+uFHXIgBcA7YuzKhC5RpOI4WV3EYby2Ux2GuyBcCfzHxoBSSTtnB
	OHpRJAUkP1J9kVZODmiVQeZmHDirJER8C7RizKYDbcyd6dD/jagJKuhQ71x3UnBaJQmv9soPHtB
	ceeaQZplRgZ2grLif6VE3NWXqkJIx8M4=
X-Received: by 2002:a05:6512:3983:b0:5c3:9ff6:9b72 with SMTP id
 2adb3069b0e04-5c418fd65afmr191000e87.22.1796862691642; Wed, 09 Dec 2026
 16:31:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 01:31:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com>
X-Gm-Features: Aa3M54pRltFb2-uKf8lvurKxcl7j5hK1Cea8_FjVlgdqayZkfl_jtSLpPLDp3iU
Message-ID: <CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com>
Subject: [GIT PULL] Ux500 DTS cleanups for v7.5
To: soc@lists.linux.dev
Cc: Linux ARM <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SoC maintainers,

I am trying to get these old device trees (some of the oldest) free from
warnings iteratively.

This is a big set which makes the kernel a better place.

Details in the signed tag. Intended to be pulled on top of earlier
DTS changes to these files, which I guess is the DTS branch
anyway.

Please pull it in!

Yours,
Linus Walleij

The following changes since commit ce2efbd2e360243deaf4b2a7502714da1a50d06d:

  ARM: dts: ux500: Remove DB8500 EPOD regulators (2026-11-22 10:23:53 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git
tags/ux500-dts-cleanup-v7.5

for you to fetch changes up to 297560cb32428b48a594f1f812d8d2f46b4f3a59:

  ARM: dts: ux500: Connect the AB8500 ULP PLL supply (2026-12-10 01:10:20 +0100)

----------------------------------------------------------------
Ux500 DTS file changes for v7.5

This set is essentially starting to remove device tree
warnings that bother us in the Ux500 device trees.

- Unit addresses on memory nodes.
- CPU cooling in a map node.
- Thermistor names and dangling pins (using reserved
  word "gpios")
- Drop unused clock-frequency from all I2C peripherals.
- device-chemistry rather than battery-type for simple-battery.
- Sharp proximity hysteresis shall be bytes.
- Unit addresses on DSI panels.
- Drop unused io-channel-ranges.
- Rename SD regulator nodes so as to avoid reserved "gpio" names.
- Drop unit addresses on GPIO keys.
- Correct clock names on the PL011.
- pins rather than ste,pins spelling error.
- Fix camera unit address.
- Use proper I2C bus node names.
- Unit addresses on some memory-mapped peripherals.
- Fix all Nomadik clock node names.
- Move the pin controller out of the simple bus, it does
  not have an address and no unit name.
- Move other addressless devices out of the simple bus.

The final patch adds a missing supply.

This is applied on top of the previous power domain pull
request.

----------------------------------------------------------------
Linus Walleij (20):
      ARM: dts: ux500: Give memory nodes their unit address
      ARM: dts: ux500: Put CPU cooling properties in a map node
      ARM: dts: ux500: Correct HREF thermistor and pin group names
      ARM: dts: ux500: Remove bus clock rates from I2C peripheral nodes
      ARM: dts: ux500: Use the standard battery chemistry property
      ARM: dts: ux500: Correct STUIB magnetometer supply names
      ARM: dts: ux500: Encode Sharp proximity hysteresis as bytes
      ARM: dts: ux500: Give DSI panels their unit addresses
      ARM: dts: ux500: Remove unused IIO channel inheritance on Janice
      ARM: dts: ux500: Fix SD regulator node validation
      ARM: dts: ux500: Correct GPIO key descriptions
      ARM: dts: ux500: Correct the PL011 functional clock names
      ARM: dts: ux500: Correct the STMPE interrupt pin property
      ARM: dts: nomadik: Correct the camera I2C unit address
      ARM: dts: ste: Use valid I2C bus node names
      ARM: dts: ux500: Correct memory-mapped controller unit addresses
      ARM: dts: nomadik: Correct cache controller and clock unit addresses
      ARM: dts: ux500: Move the pin controller out of the simple bus
      ARM: dts: ux500: Move addressless devices out of the simple bus
      ARM: dts: ux500: Connect the AB8500 ULP PLL supply

 arch/arm/boot/dts/st/ste-ab8500.dtsi               |   1 +
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi               | 147 ++++----
 arch/arm/boot/dts/st/ste-href-family-pinctrl.dtsi  | 369 ++++++++++-----------
 arch/arm/boot/dts/st/ste-href-stuib.dtsi           | 151 +++++----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi   | 136 ++++----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi   | 110 +++---
 arch/arm/boot/dts/st/ste-href.dtsi                 |  19 +-
 arch/arm/boot/dts/st/ste-href520-tvk.dts           |   2 +-
 arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts      |  10 +-
 arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts        |  10 +-
 arch/arm/boot/dts/st/ste-hrefprev60.dtsi           | 107 +++---
 arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts     |   2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts       |   2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus.dtsi          | 363 ++++++++++----------
 arch/arm/boot/dts/st/ste-nomadik-nhk15.dts         |   4 +-
 arch/arm/boot/dts/st/ste-nomadik-s8815.dts         |   6 +-
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi      | 152 ++++-----
 arch/arm/boot/dts/st/ste-snowball.dts              | 363 ++++++++++----------
 .../boot/dts/st/ste-ux500-samsung-codina-tmo.dts   |  13 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts  |  14 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts  |  16 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts  |  18 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts  |  19 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts    |  15 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts  |  15 +-
 25 files changed, 1028 insertions(+), 1036 deletions(-)

