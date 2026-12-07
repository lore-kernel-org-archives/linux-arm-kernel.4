Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81EE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z6YmD4Wo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GE3VxOWy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=clNxES1Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=; b=z6YmD4WoAoBrgobsI7jemu/sYn
	QXGxSjZm9n42qQc0YpjPHNkvtNX6uao5WagDC8xkmElF83hM0m0gZ27yBuADW7OxZfWjr7wONMS2M
	Eb2Os+3M+VAhJ2vCYUqGvj6SVUQjHsH0orglytCylpDr/NtA/3FoeXij0vfun4IUPasg4nS5B4ODj
	zbvbI8k0DHw62L1MdI55qBNrnanYNJsyuFQ4C9EDKnSghhbBW6VrCJuzruDv14DfFOl/nGttFihuk
	E7g8jcPgskQ3CrGgVZo5rtb41I/zY9T6rqq0mbrRNGmcmtSUhJ4Rj4xUpKRsaN6uNtRTn/YHOlsYA
	y+QwTrdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5a-00000007BT8-1uaJ;
	Mon, 07 Dec 2026 20:13:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5Z-00000007BRd-1iRR
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 20:13:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=; b=GE3VxOWyVhlgLaU0bno9NNjb7a
	LtpDxtP1h56j0j+UlPb+QQbPVGwPsovUUMLY20+co4wwvjE1l8YLeL8IQNoEuN5bzPtcoFTv8CLCy
	kBfvXt+rRhE4I+SyXEOt3iBQBkektsKYY4TDHo6UGeFwBLVr15nvR/xFEEwaQLMuGGRWUVLi50YKM
	ZR1wiepnYkbifN+MSL5jTzfLo7mweW5l1jtLITMrt6gttM4/Aqt3HBYyNU1yKxqb6s7J+v+2xLBu1
	MlscrbqvfBpvkWD2qOYjzMQjTOwMJ8klfxduArSBFTHHNmgJAUXqxjLJgEUnb/L7bSVcFPWW3jKKB
	QiaQMBfA==;
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5E-0000000Go5m-3Mec
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:13:16 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2147723a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674386; x=1797279186; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
        b=clNxES1YoEd6/jqMhmCemtBBLy/kAKAtePQX44o3O0myfjshVWl3tO0/P7sP3aegww
         SEmEfTz9nABW3S7ZkVMS9ljzeIFatssnzGuadmb4647KFZJ8UVBJ1uUF8dbm07fSj2ht
         oKkt5+wNKqtErumxBsvmIu3qYoJ985qf2MPFGxv0Zj99gPdABK9/b4aHkpyEbCx6vm1A
         CUQYqC8woZhYEeaTjWWBEfbGK+Ko/+KqoZcK9yhB8WxCl7p+vwrXwj5I5nCOjb215713
         DGVKJTJcQFjb8ol8C2lWUZ/YGQvpZwd+vZrqUkJIvTdgcPW6v6+tlk0zy4GhIBwMmkO3
         c08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674386; x=1797279186;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
        b=POjQccrdsUmdhrNSapS2g9OWGjVq7UlcJ4PfIrvyDa3D8eWCLBQ+qFjCVU3h4lw2AE
         8fZ1OQpqrctQSeWacmeX0dZUdcee3z06kx0xo4GXd0QAZQVB8jiWYTPyy65fOgqu+f70
         +DLL0cJibS7rroOydIyt92WJPO2BDlSMRza3/0qMEwaRJfI6TNaaiKqdxHbJfJfYK5/r
         wukxXRGzp2BauADsEjkHZ+KYu4UITxjL3VmIXRWBa/zRPMAAU81euOcldJiwNhzKAmaH
         LdmO5EakjkM1bT9/sqYTlBLTSbR/9cesRdqskGIn4+35sm+2zSpik/vuqGHcHYrT1sK5
         hO8g==
X-Forwarded-Encrypted: i=1; AL+hErEvA26T2ShWJuuZtdN5BTq+QvRoacw/tJTWsus/ApkYvP5RVmNcRi9YmomJqcDA9CHOo9PwPnSAiDF6x4VobDYU@lists.infradead.org
X-Gm-Message-State: AB4q+uGRaK2pNnXdn/wMvd4xHRt788jBUPgRNQo+x2SaLOqWRY/ZbieT
	9sQdj9PfmGemgJugW0GVdJI1aaDzhpEVaBjgLnKkwKanGNf4HRyfYVlvurZwiq38mRQlMnEXL+K
	mDaBMisU=
X-Gm-Gg: AZFdTZfIkcqnmiM2MTBrr2DbWW4vQPrQVkhJjzZMS+4kbiJ14KYdN3CwVQ/FPmh2K0i
	4Ni/KyAvUG9qVgcgk7Or3ImSqr5e/RJk6k3Nm01RRlGZoaHL+aXv0Fczua4kkb1pHv7Alk/w62j
	93vUuA4EiTrCMoNCN2dyIhD5HrH1aFuZOo22/mQGNJgnLSHfqfSFhlzCmQBjmnrz6KgH7CKUg8Z
	6ZUyqZnaHc0Gs/O97keMreTiy5QN/L0YOh094lvAnNkxkuQX8PUnkNiM8WqA+dUH28q6HR55Lnl
	vDMyUAXH3FIFlknOY6lcrm18AmZiyNtFGaISAUew2uwqurvDccLkCBKuqARVD1GlO5MAupTtfse
	pT5GQFgGNQjm4iv4yF9cuSPOC9j0IKw/k7spcxj1zvihUmdFE/6gBLg0MrbxKy0+sj+tYq3z4nu
	pGvKu1FiGko7jE58L1rrWx3pkxbD8YpZoOgRZZTQjmu7gKLVyr1n5AbqcQTqw8K0LiSekgLX4+V
	mY/RJuZ2XvUqeC6XcVoTdU1cSjVMBdagnpbl+iG4/SXCYFgs6VFoZ6K/KDYB8OQIlGBn3Mkn7pF
	jPOOk1ZnQAh2p8DLKjIT73ThkA==
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10236804a91.2.1796674385916;
        Mon, 07 Dec 2026 12:13:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b84f5f7075sm27142a91.1.2026.12.07.12.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:05 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] ARM: dts: ti/omap updates for v7.5
Date: Mon, 07 Dec 2026 12:13:04 -0800
Message-ID: <7h33s8onn3.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_201314_534423_FCC67968 
X-CRM114-Status: GOOD (  12.22  )
X-Spam-Score: -0.2 (/)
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/dt-signed

for you to fetch changes up to 5e299f153a87c8bce75f29f3e6773c5f52c3d345:

  ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor (2026-12-02 16:18:29 -0800)

----------------------------------------------------------------
ARM: dts: ti/omap updates for v7.5
- more conversions to DT schema
- updates for dm816x (incl. removal of the related ti816x hwmod data)
- new board: BBB RevD
- misc fixes

----------------------------------------------------------------
Andreas Kemnade (1):
      ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor

Andrew Goodbody (5):
      ARM: dts: omap: dm816x: Fix pinctrl range
      ARM: dts: omap: dm816x: refactor and align MMC node
      ARM: dts: omap: dm816x: Update USB node
      ARM: OMAP2+: ti816x: Remove hwmod code for USB
      ARM: dts: omap: dm8168-evm: Correct SD card pinmux

Bastien Curutchet (1):
      ARM: dts: ti: var-som-om44: add local-mac-address property

Bhargav Joshi (3):
      ARM: dts: omap36xx: Add unit address to ABB regulator node
      dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema

Christopher Obbard (1):
      ARM: dts: omap: dm8168-evm: enable MUSB multipoint support

Ettore Chimenti (3):
      ARM: dts: omap: dm816x: Add specific pinctrl config defines
      ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      ARM: OMAP2+: ti816x: Remove mmc1 hwmod

Krzysztof Kozlowski (1):
      ARM: dts: ti: omap: espresso-common: Fix magnetometer interrupts

Robert Nelson (3):
      dt-bindings: omap: Add BeagleBone Black RevD
      arm: dts: omap: Add support for BeagleBone Black RevD
      arm: dts: ti: Enable overlays for BeagleBone Black RevD

 .../devicetree/bindings/arm/omap/l3-noc.txt        |  23 ---
 Documentation/devicetree/bindings/arm/ti/omap.yaml |   1 +
 .../devicetree/bindings/bus/ti,omap-l3-noc.yaml    |  71 ++++++++
 .../devicetree/bindings/bus/ti,omap3-l3-smx.yaml   |  68 ++++++++
 arch/arm/boot/dts/ti/omap/Makefile                 |   2 +
 .../dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi     | 184 +++++++++++++++++++++
 .../arm/boot/dts/ti/omap/am335x-boneblack-revd.dts | 166 +++++++++++++++++++
 arch/arm/boot/dts/ti/omap/dm8168-evm.dts           |  17 +-
 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h         |  20 +++
 arch/arm/boot/dts/ti/omap/dm816x.dtsi              |  78 ++++++---
 arch/arm/boot/dts/ti/omap/omap36xx.dtsi            |   2 +-
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts  |   6 +
 .../dts/ti/omap/omap4-samsung-espresso-common.dtsi |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-var-som-om44.dtsi  |   6 +
 arch/arm/mach-omap2/omap_hwmod_81xx_data.c         |  46 ------
 15 files changed, 587 insertions(+), 106 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/arm/omap/l3-noc.txt
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap-l3-noc.yaml
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap3-l3-smx.yaml
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-revd.dts
 create mode 100644 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h

