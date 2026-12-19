Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFCA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 21:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nF3M/m6N;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D5LyXOzL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YEJ0aVn86ozP4E+g6VBME/vwi6A51YRly3dy2+iLFDE=; b=nF3M/m6N1fP8zF3PQTu9cQSRRJ
	kNVfnoyffAWyLXVwUHLPrTpGoJUgIaDusLiLsGQ8sclZNeI54j7nlghj2LUenMpsyawFHDz/eEA4A
	jXu+3brwC+wf0Y3IMOdv8qbwHCakh6CeJXvMzdXTfw5KrgC0Xo2FfVBgPHrKimgmxpkPwsLu6t7Ju
	EXU3ljpuQ33Elo+MsFoYdOWS2I1kcacN9TUPwK7RkN9cQyzBN9E/XA4ziYKRxCOCjK4bd3uKUHB3y
	yGosAm8svwFh2414dnySugXScoS1dsoK2fk8mdNJRgQPcvHzmijlQTq0HPpSp9xNu9s6u5wxhAr89
	MZqSpFGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1t4-00000005KxE-0vDB;
	Sat, 19 Dec 2026 21:22:42 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1t0-00000005Kwa-1WL2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 21:22:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E08E64E41A4D;
	Sat, 19 Dec 2026 21:22:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AD8F16088C;
	Sat, 19 Dec 2026 21:22:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8F8C1103C100E;
	Sat, 19 Dec 2026 22:22:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797715351; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=YEJ0aVn86ozP4E+g6VBME/vwi6A51YRly3dy2+iLFDE=;
	b=D5LyXOzLu+pLA1PXkZ/OyuAT4zt3XRO1h2cj+4E2Ojwe55sm/o9gVZIz3dRJGMK1j2tkgJ
	xX0gnopH2L+tntzsvAeE+QExnyeUaLE62wZEqAtIx/me1oTwSZqihB0cPMn4L9bUd0awCe
	pKWvoPR0AdAlxUAsvUeU4+ivzmpdM0xh+D+pzAe+hK7aQzwvfL8pXZEPIqsrd+bLPAiNPx
	Rw0WCiYNMi0po3U1swqxPN6Y4Ipe8sELZncOyRS2HbsYLZfga51uA3VOSuGFcew4wUuhS1
	nxQuTs/75UstjOtApheJp9f25timQ3+sFoGUyjcG4C5e8fOokuCkNIDo6T6ADA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: dt for v7.5 (#2)
Date: Sat, 19 Dec 2026 22:22:28 +0100
Message-ID: <87bj6h0xuz.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_132238_610099_11A41AA7 
X-CRM114-Status: UNSURE (   7.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here is the second/late pull request for dt for mvebu for v7.5.

Gregory

The following changes since commit 276cef61eb25ac1a141a751b915049c784ab9764:

  ARM: dts: kirkwood: Rename netxbig LED child nodes to led-* (2026-11-27 16:56:16 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-dt-7.5-2

for you to fetch changes up to d0fd217d21c00c6c6214b785a7fed441839130ce:

  ARM: dts: marvell: orion5x: describe the SPI controller clock (2026-12-18 13:51:57 +0100)

----------------------------------------------------------------
mvebu dt for 7.5 (part 2)

Fix the netxbig regulators and SATA LEDs, and the WRT3200ACM (rango)
wifi resets.

Sort the Helios4 pin groups and add the Orion5x SPI controller clock.

----------------------------------------------------------------
Gregory CLEMENT (1):
      ARM: dts: kirkwood: fix netxbig regulators bus and net5big LEDs

Michele Salerno (1):
      ARM: dts: marvell: armada-385-linksys-rango: fix wifi card resets described as LEDs

Rosen Penev (2):
      ARM: dts: helios5: sort pins alphabetically
      ARM: dts: marvell: orion5x: describe the SPI controller clock

 .../boot/dts/marvell/armada-385-linksys-rango.dts  |  31 +++--
 arch/arm/boot/dts/marvell/armada-388-helios4.dts   |  38 +++---
 arch/arm/boot/dts/marvell/kirkwood-nas2big.dts     |  40 +++----
 arch/arm/boot/dts/marvell/kirkwood-net2big.dts     |   5 +-
 arch/arm/boot/dts/marvell/kirkwood-net5big.dts     | 131 ++++++++++-----------
 arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi    |  29 ++---
 arch/arm/boot/dts/marvell/orion5x.dtsi             |   1 +
 7 files changed, 131 insertions(+), 144 deletions(-)

