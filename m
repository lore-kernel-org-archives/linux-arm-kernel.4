Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBF2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=frUqW9Vz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKBKQepA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pFymaCd8X2PNuNuPcHdV70T0ODBobdSZ1uC3PVTqxhE=; b=frUqW9VzS2mRSrEnGYGjjOYz39
	w5KroIGkEnmbvucKPrKz6nS8orfczyP05J63ZX7BIFTweo/ywnyK5Agbde6W1n6Gz/mesrp346R1Q
	MZoF7PLfbCnn37BEyByWlNDWcDHMCxvrHDvofpdVrK/mqVixm+VPX4JwIMohDkZovawjrDTER1658
	rKGl+5dxEaKfbLVMsoeO49CKAFFndRflXLYUj+9mSR6EJGbdX1Rw2sotwscknEygUC1dyvp/EJqjj
	l0IUylzcGrv5gIzsULxFKAjq/StwlVhqGDRkDvapyU9FgHuaTwWVqUmaZWsvkeT2QsZK2UhUx6ZIy
	gwLtsYsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr7-000000011U3-3o33;
	Fri, 04 Dec 2026 17:13:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWqo-000000011SB-0E8k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3695E60E4B;
	Fri,  4 Dec 2026 17:13:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F1E1F00A13;
	Fri,  4 Dec 2026 17:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404416;
	bh=pFymaCd8X2PNuNuPcHdV70T0ODBobdSZ1uC3PVTqxhE=;
	h=From:To:Cc:Subject:Date;
	b=MKBKQepATOu9rvD/luHcs054gyVmN/kCuz2G0tbvKojsrO/12pJ5vbburyQWSxKPU
	 dqeox7xzof9CSYBJZVhwi0+diiVGT/STlRVOujho6FwO3dqvy7TRx3C78Q4fMZjuZf
	 r3RI08xWtRV/9JhQ96c43tWgPDPC26cd6RANUFfICHTdu6imkdCNhyJqppV9n+xtL6
	 UiDqiwOpTqMLg4mVAszm1EGf8yYGSxLMIlCntYMkjurpaEUfGHZOOlDb49wNWHSBsg
	 UBqS8MAA+B5Rw52/NyV5D5fFZf4YAkXypE4X3kTNnMaXCHccmt8443SusIoupvMhvh
	 5cu82qwjIXKKA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 0/9] arm64: dts: allwinner: h6: orangepi: Common dtsi cleanups
Date: Sat,  5 Dec 2026 01:12:50 +0800
Message-ID: <20261204171319.745792-1-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This series is a set of cleanups for the Allwinner H6 Orange Pi boards
(One Plus, Lite 2, 3, and 3 LTS) to reuse the common
sun50i-h6-orangepi.dtsi file as much as possible and fix discrepancies
and board differences found when checking all four schematics.

Specifically, the series:
- Converts sun50i-h6-orangepi-3.dts to include sun50i-h6-orangepi.dtsi
  instead of duplicating most of it.
- Moves board-specific AXP805 regulators out of the common .dtsi
  (CLDO2/CLDO3 to Lite 2; ALDO3 to Orange Pi 3 and 3 LTS) and drops the
  leftover One Plus model/compatible from the .dtsi.
- Fixes pio vcc-pg-supply in the common .dtsi from ALDO1 (3.3 V) to
  BLDO3 (1.8 V) to match the One Plus, Lite 2, and 3 LTS schematics.
- Moves common hardware properties into the .dtsi: HDMI hvcc-supply
  (BLDO2), per-LED pinctrl selecting the weakest 10 mA drive strength
  (all four boards wire both LEDs to ground without series resistors),
  and cpu-supply on cpu1-cpu3.
- Drops unused usb0_id_det-gpios (all four boards force USB0 to host
  mode and Port C lacks IRQ support, causing unnecessary polling),
  leaving an inline comment documenting the pins.

This series is based on sunxi/dt-for-7.5 (on top of the Orange Pi 3 LTS
support). Each commit was verified by compiling and diffing all four
Orange Pi H6 DTBs against its parent to confirm only the intended
changes appear; none of the patches were hardware-tested.

The schematic cross-check, patches, and commit messages were drafted
with Antigravity (AI coding assistant) under my direction and review.

Thanks,
ChenYu

Chen-Yu Tsai (9):
  arm64: dts: allwinner: h6: orangepi-3: Use common
    sun50i-h6-orangepi.dtsi
  arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
  arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
  arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common
    dtsi
  arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dtsi
  arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
  arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
  arm64: dts: allwinner: h6: orangepi: Drop board model and compatible
    from dtsi
  arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3
    LTS

 .../allwinner/sun50i-h6-orangepi-3-lts.dts    |  55 +---
 .../dts/allwinner/sun50i-h6-orangepi-3.dts    | 262 ++----------------
 .../allwinner/sun50i-h6-orangepi-lite2.dts    |  46 +--
 .../dts/allwinner/sun50i-h6-orangepi.dtsi     |  62 +++--
 4 files changed, 93 insertions(+), 332 deletions(-)

-- 
2.47.3


