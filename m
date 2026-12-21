Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DA460795A8
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXOHVg3i;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=bGAJASfI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ykYkv0p8bgIKmUfvVADjYRhIXBd6ORw7GWcaR80GwY4=; b=iXOHVg3iuWqEoPbn4NQB7Ckifn
	jMpq5QrylTlJxjVDHBZHcuVsgdG4BPoE1rptDuDkE3pSKTdlV6/b+SCz0R5+YcnGDlDWjqzAltsvf
	qu81TFB/JHzVUpnXoPiCCI0zr8d5VBW0NWIwZ9aMoIgxa70VQJp1NzN1/W7ItCzFROdmEEc/paWcT
	wVnBJHzT8B/d9Cthn20Pa04p3cxvh4t+31VhQE/1EEdBcDuJEVZSU5K94ogVngmoeyghfWlJU89KZ
	EINYnYfRLE7/BG0vM7+BlBaJHYZwYww2IW0cdatFws4okST2dbmHpSJ7LVoFMa+defuCpiHbxEgkr
	gn+eUJww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhgl-00000008sc4-2fs7;
	Mon, 21 Dec 2026 18:00:47 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhgg-00000008sZ1-1V9B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:00:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ykYkv0p8bgIKmUfvVADjYRhIXBd6ORw7GWcaR80GwY4=; b=bGAJASfI7JsPa0fMMwhxQxC2UF
	JPJJt0KAAgdfbIm0R5ZoPSVQu9+3Dzke8gC3VOU010ppS3gaT2OuMUFgvQNupDUG5DV4NpObrcALT
	KBy+r9C4udmsBBp2dBF1hOdveAoyvW3UsZFJ6DSs8TfKk6f3zqbBtcE3DtuICUdMJg35XqjKYQHrW
	PaF8PiuZh8zDhvsdV+I9Xww5x3+fwylnS6uvCwlGXZEPND7+kHrKABV2gPMSFZWx2fvI9TJ/7Rjg1
	Tb36y+3JBc04PC2IJ8fNwxsMl4mri9hH2gWV8IL7/hjN7xD92pL9CnuWpRqujx/tbt1L25oUUmGq4
	Ro6LdGhg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhgY-000uW7-01;
	Mon, 21 Dec 2026 18:00:34 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] arm64: dts: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Tue, 22 Dec 2026 01:59:38 +0800
Message-ID: <20261221175942.4-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_100042_412200_70D73093 
X-CRM114-Status: GOOD (  12.18  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds arm64 support for the MStar M7642, which MediaTek sells as the
MT9652, and for the FFALCON 65S535D Pro television built on it.  The SoC
describes four Cortex-A73 cores, the GIC-400, the architected timer, the
8-byte-stride 8250 UART, the 12 MHz crystal and the watchdog; the board
describes its three memory windows and the serial console.

The watchdog is the existing MStar MSC313e block, so this version uses the
existing "mstar,msc313e-wdt" compatible directly and does not need a new
watchdog binding.

Changes in v3:
 - drop the eMMC PLL node; its clock binding needs rework because the gate
   lives in CLKGEN0, not in the PLL block
 - remove clocks from the armv8 timer; arm,arch_timer forbids it
 - rename the fixed-clock node to clock-12m
 - use the existing mstar,msc313e-wdt compatible for the watchdog; no new
   watchdog binding is needed

Signed-off-by: Emfox Zhou <emfox@debian.org>

Link: https://lore.kernel.org/all/20261210125000.7-1-emfox@debian.org/
---

Emfox Zhou (4):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

 .../devicetree/bindings/arm/mstar/mstar.yaml  |  6 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 arch/arm64/Kconfig.platforms                  | 12 +++
 arch/arm64/boot/dts/Makefile                  |  1 +
 arch/arm64/boot/dts/mstar/Makefile            |  2 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 46 +++++++++
 arch/arm64/boot/dts/mstar/m7642.dtsi          | 94 +++++++++++++++++++
 8 files changed, 169 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

