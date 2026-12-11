Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC21C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UCAZ3vSU;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7iPsbIq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=C6jFydUwVTUKTiqUfWQJIkTDEu/aLv1B3+PZ4IQMuS4=; b=UCAZ3vSUoPIxIfXk6GlbXeUhRm
	2vVGPi4Xq2F8tAiLRkO71H/HiWqSiIeB+5CiIUDhNrJXmLxD89hP5zcViFyGm/mim84On2e0dHZwZ
	Xv1e8s6ip89AG6oQ/TMqopnfQuUu/ZfZoq4HyGY3eumXCb4hKl7U07e6F26LyC/4l32JdznAeHda/
	L+eznBtmxlfgHRmn5YsAAV39HjA9l0GS/kCuqOKEujqRPy8kNgyIuvMI13I8iDeIBh/WA8X/IzVar
	JzMok0Ckrsi1Xb7EgJ7u+Y0f6KGvg1KD2Xsf/sEX+KSFrCtnVdUTtuyKkZiFluIOQwM/L93Jgeddk
	LpK/miLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1wf-000000012mm-3AkX;
	Fri, 11 Dec 2026 14:50:01 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1wd-000000012lj-0m9T
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:50:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 81C231A1A4E;
	Fri, 11 Dec 2026 14:49:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4D9B760223;
	Fri, 11 Dec 2026 14:49:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 929FC11ED014D;
	Fri, 11 Dec 2026 15:49:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000592; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=C6jFydUwVTUKTiqUfWQJIkTDEu/aLv1B3+PZ4IQMuS4=;
	b=r7iPsbIqM37cogveFwrUlUUGWSIEh4NJCtBZ/65rRgQtblJsHwGpuq5/15bY5XESWYN/Ib
	9FlyyqFxDj5ThD48vkBDZLf8t08vUWMiBSAOxNH9ysev10aAWQqv7hQCU2kPtAfQboJ2GA
	kpRGgRSrbZl8fVO5sL3CJH3pU2tfSdX4sXdIxCb9T2pVdvQrqbuZGTWY5pPT82YKa8a4ca
	VjTeH8WCCj9VAR2ZVQ6BahXxtpuM1nA+ABhlKMAvjBxny71e/x+dD6xj18c+DohQUZrjrk
	GR3Q6MrtdQUX3U0DR8B0GrUBCpyYIsWdfki3S6dwiQ5op/ejSAtLfcQHJgp1KA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: dt for v7.5 (#1)
Date: Fri, 11 Dec 2026 15:49:51 +0100
Message-ID: <87cxr73m9c.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064959_365222_EAB248E7 
X-CRM114-Status: UNSURE (   7.93  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here is the first pull request for dt for mvebu for v7.5.

Gregory

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-dt-7.5-1

for you to fetch changes up to 276cef61eb25ac1a141a751b915049c784ab9764:

  ARM: dts: kirkwood: Rename netxbig LED child nodes to led-* (2026-11-27 16:56:16 +0100)

----------------------------------------------------------------
mvebu dt for 7.5 (part 1)

Various fixes and cleanups for Armada 388 Helios4: board revision GPIO
polarity, GPIO expander interrupt, unconnected EHCI controller, fan
tachometers, microSD write-protect and LED description.

Add the SDIO wifi node quirk on the Armada 385 WRT3200ACM (rango).

Remove a duplicate DS212 compatible from the binding and the DTS.

Rename the netxbig LED child nodes to led-* to match the binding.

----------------------------------------------------------------
Artem Novak (2):
      dt-bindings: arm: marvell: Remove duplicate DS212 compatible
      ARM: dts: kirkwood: Remove duplicate DS212 compatible

Georgi Valkov (1):
      ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom

Rosen Penev (6):
      ARM: dts: helios4: fix board revision GPIO polarity
      ARM: dts: helios4: use a level interrupt for the GPIO expander
      ARM: dts: helios4: drop the unconnected EHCI controller
      ARM: dts: helios4: describe the fan tachometer inputs
      ARM: dts: helios4: use disable-wp for the microSD slot
      ARM: dts: helios4: describe LED color and function

Udaya Kiran Challa (1):
      ARM: dts: kirkwood: Rename netxbig LED child nodes to led-*

 .../bindings/arm/marvell/marvell,kirkwood.yaml     |  1 -
 .../boot/dts/marvell/armada-385-linksys-rango.dts  |  9 ++++
 arch/arm/boot/dts/marvell/armada-388-helios4.dts   | 49 ++++++++++++----------
 arch/arm/boot/dts/marvell/kirkwood-ds212.dts       |  2 +-
 arch/arm/boot/dts/marvell/kirkwood-net5big.dts     | 14 +++----
 arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi    | 14 +++----
 6 files changed, 51 insertions(+), 38 deletions(-)

