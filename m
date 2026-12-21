Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF889606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vAy8+CKB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYj6Qjhs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=; b=vAy8+CKBcim1cNgnbdopwOCwX1
	ZnspkXwvOWoWr1igMUCp0V4sxlCUMtxgAvI5VGZkP7Yq/vPRjzpDK7HOAYHGqsyjuVfoduUgUtVDp
	icm0ruN01Nfj1vqVSLJ32HrqIrB96gYWzuz/uZ1nLUHAZ9Pi4zA52DyJeiBIYgV+tO5Zqihzf8AQG
	8QYyGc9M4UPAUdirN3vNrbaM8IUMSpZ59hxPVOIOcFcx3XwJDSqJrodziHunLI693SvSi1I9q6b4h
	LXhUl2lbzto7JADYmD3lNx7FLjB9C93ScCz9CoFXnfFS/bVRZ4yh3PVQ8/05HDkQwZNqLelbGEFU0
	H3XP7lyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRXL-000000070XD-2EEg;
	Mon, 21 Dec 2026 00:45:59 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRXG-000000070Wl-3GpZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:45:58 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2595397b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 16:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813953; x=1798418753; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=aYj6Qjhs2wApu6kJMKOpVKpDlR9mT1mAU1ZmkLU29+UhuoUeNqgRKbGMiu+W5iXp0S
         wByxnFaw8nEBBSKFiDLTuqpjFwB43tEpTsfranlHDjxfGcXqdT1pECJ9FtL/nN2tDcxT
         RfUs1I4iNt7J7z62p7z3hlfV5bZHKyI4dRAn7X3NckIsxbnqaWEARG0EQ+ja/e9Y6LFb
         ODTialcC2tXg80EPmL2vPu6/PiNHeyvSzzyhPwlrht0mN5trRIyAU0P44T6up786SDNm
         kauY7ouyUuidbNgPIeFl8diwIpqziPYv05g5RPp7WThwNUdjU0crP6lSzIZgxzQJ2bEP
         TJrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813953; x=1798418753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+d5HCL5JAhiFCaJ1UFcKP76GmLUb/jl6jLW/IwRbIQ=;
        b=LHX1LcAX5BvV0kQ3NfLI27Nfe2hJIYm2UMS/O2gqqTjP9q/7HVbJAdjvLD+yiFQfDB
         /st5Bavc1Wwo/jer6jr6h4Dtlia7v2ieQoDffgLLFRIsXSbl8pVp8wnm9TIFk8GNnewg
         RdAksiJyM8VIyZW1tGoQA6yJ9dQO6UKmMaEp+hp/3D0+8Z8+frmw960u2571wlLbXjdu
         hG4K/upfbbmUUMn2bIkNEeCl/MzshIotIlpblKDDvnXLga1lUXQZkJ7C92U3Bbh4iX2L
         oj/IjIFy3f/Dv2NGpoVq0K4bAWDZp9wQUo9WMVx01EAMDlvrkkkHU2EVE+f9tSuPrW/J
         I3KA==
X-Forwarded-Encrypted: i=1; AL+hErGFOXzKeWkThYvUXz4KQiZ9apIxx9gPTnuY0zDuxu4EXEDBE5zK8xjgqW/AwE+f4Pr/OGmTg8j2+BudX59wl5tY@lists.infradead.org
X-Gm-Message-State: AB4q+uHexWrCILq5wIm9rlk+3atQyVGkP36635hFRwwOCKuZ3Tc3gQF7
	5CSPB/NHMHbfL7bV8R/a6++7iWqWyUvc5qcFy4bAEoz1Pd3YnZwPN8xM
X-Gm-Gg: AZFdTZcMyLOv++B+LZFdeWpLq145IduVeYd8llkSQDWhm+DBLv33hOF4J1CBdl0/Trt
	JlSyonlB4NVYkkAbzrAJKQ+mYlpU4fgELwpfQRrVoVKj77bsHQHctspsJazkY+o6KStgpyzJ52n
	pdG4lPWNB1Y2NvTOH6rNTQQxc5gJHl/Y092zcVbF2C5dLRIS3WJu3klyYr1CWoeWAPsNb35CkYu
	PDOaMOnrKAbwaqOCjoiVWPPpyuVBAZhN+nt5WPlnULpAJmRaqHhCDOgaYRQGQDekWF8IrYx+wpK
	ms5gcpZvFyp/AYkEXXHsNvibY9+2+w7z9sfBkKT/K3g8G3CcJ+Y9/6JulW3SczozJhTKN8rydBR
	i6+1hHW6aWMWvpCU9Jka/yuufNCnFlJbAOI6vnQEEQ0FSPXLdqh0wpXrlJdDZ4BfsgSZLMpkl7v
	cY/pN/lLKiu7q4IeW5fqPMLrST+6hU2NnLvPeKsTxnLo6dPMa2Wr/CcT2xE/hMEj9nYU0TVhkDD
	Fh0u0MeqJxm0+MdTBTzQf08IxKT3RYpFBl2j963X7XlZLYg31DGzpet5vVcLEVwYooQlu9EcSw8
	Xz9ABuYwgBJNiyT3P+xLsNUZF5kZ1nGz2QrT3AiIqMgpM+IcbgduNVTUJs7JVD0=
X-Received: by 2002:a05:6a00:4286:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8f2460db97dmr4018010b3a.47.1797813953492;
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:45:53 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: allwinner: add WalnutPi 2B (T527) support
Date: Mon, 21 Dec 2026 08:45:30 +0800
Message-ID: <cover.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_164554_827168_01C33DE5 
X-CRM114-Status: GOOD (  12.50  )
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

This series adds initial support for the WalnutPi 2B, a single-board
computer based on the Allwinner T527 (sun55i) SoC.

The first two patches add the WalnutPi vendor prefix and the board
compatible; the third adds the board DTS and its Makefile entry.

This initial submission enables only what mainline supports today:
UART0 console, four-wire UART1, IR receiver, microSD, eMMC, 8 MiB SPI
NOR flash, GMAC1 with RTL8211F PHY, the USB 2.0 ports behind the onboard
WCH CH334 hub, USB-C peripheral mode, SDIO WiFi, Mali GPU, RTC and the
AXP717/AXP323 regulators.

The board has an onboard WCH CH334 USB 2.0 hub on EHCI1/OHCI1 with three
downstream ports wired; its fourth port is unconnected. EHCI0/OHCI0 are
the host side of the USB-C OTG port and remain unused in peripheral
mode.

SDIO WiFi requires an out-of-tree AIC8800 driver.

Display (DE/TCON/DSI), MIPI CSI/VIN/ISP, PCIe 2.1, USB 3.0, the PWM fan,
the A523 audio codec and other blocks not supported in mainline yet are
deliberately left out for now and will be sent separately.

U-Boot support will be prepared and sent later.

Ready-to-use images can be found on the Manjaro forum.

Based on 7.4-rc7.

Mikhail Kalashnikov (3):
  dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
  dt-bindings: arm: sunxi: Add WalnutPi 2B board
  arm64: dts: allwinner: add WalnutPi 2B board

 .../devicetree/bindings/arm/sunxi.yaml        |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 ++
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun55i-t527-walnutpi-2b.dts | 422 +++++++++++++++++++++
 4 files changed, 430 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts

-- 
2.56.1

