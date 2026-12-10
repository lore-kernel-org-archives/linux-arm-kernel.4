Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE41606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SekMNoqh;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Y/tRUyxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KlfZ8OK27ZYWVhDlBdYJ9gmI2pi5W3QJH2PDsqoqg1o=; b=SekMNoqhsjOurXQum11bmhQ0Jc
	1dvIWDWLyf1lx8oAYDywIyeZb+JzJaqryB3KT1wcmLyqNkKM8QkizU7AVGXkaFwqOD6/65AJTzIVI
	8/jEzXCjCDUxCIG+iHMez3prYeVqy3tP12n2LYUOGi+NbAHlMJgY4qWqZQ2/YRrqugEvI5VJyj/3+
	lje/TaIIWbyj1dWIIcnqP9XgfXHUsjb15USosFrNud1k8hnzwACMJBE3sdUxUM+TrZ1DNEOxcutkM
	P492LQvMly7dlc490aAnkimd3JMYlnC8DP9B6jdo3+FSJ4DIlzTew/vY85zPnREl8zbV7PdQ99M5w
	NL4BgsxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbI-0000000F6Eu-0pYx;
	Thu, 10 Dec 2026 12:50:20 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbC-0000000F6BG-2lH6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=KlfZ8OK27ZYWVhDlBdYJ9gmI2pi5W3QJH2PDsqoqg1o=; b=Y/tRUyxc+WceFXBxLhuCZloPlx
	ZUABos3KQxZ1vgbD56i5+T4fMBJLcEBFXcJKWZ/OHwxPvv/L3RnH6uChLe/MErW3OO5qtsdVO0Xgr
	cfXsuqNrjGvenfL0O0HVzIdwwbXFR4DlHMzPGdNSO1OpErtY++w5GIzx6tGxvFmqBBJkHCuKaUBhx
	4D9nNaa8BUgWELvL/kE7xJrmehHOLZygCnU0suoolshgvFQmxVN1Ryy0Fr5mPlsJpXGK7Gdzshdq0
	H9Lybqo9/JU3XA8HQYwFkwaHBXVW6Kqvi6jRxMo9EFGYqEJtb9MMUWcr/6wfAnCjKCp/Rg8XTAFnp
	5JVr1gLQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdb6-000XcQ-1n;
	Thu, 10 Dec 2026 12:50:09 +0000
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
Subject: [PATCH v2 0/4] arm64: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Thu, 10 Dec 2026 20:49:56 +0800
Message-ID: <20261210125000.7-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045014_706521_036CBDBB 
X-CRM114-Status: GOOD (  10.29  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds arm64 support for the MStar M7642, which MediaTek sells as the
MT9652, and for the FFALCON 65S535D Pro television built on it: the platform
Kconfig entry, a MAINTAINERS entry, the SoC devicetree with its four cores,
GIC, architected timer, serial ports, eMMC PLL and watchdog, and the board
devicetree with its three memory windows and the serial console.

Signed-off-by: Emfox Zhou <emfox@debian.org>

---
 Documentation/devicetree/bindings/vendor-prefixes.yaml  | 2 ++
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml  | 6 ++++++
 MAINTAINERS                                             | 6 ++++++
 arch/arm64/Kconfig.platforms                            | 12 ++++++++++++
 arch/arm64/boot/dts/Makefile                            | 1 +
 arch/arm64/boot/dts/mstar/Makefile                      | 2 ++
 arch/arm64/boot/dts/mstar/m7642.dtsi                    | 109 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts | 45 +++++++++++++++++++++++++++++++++++++++++++++
 8 files changed, 183 insertions(+)

Emfox Zhou (4):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

Changes in v2:
 - the board dtb rule now lands in the board commit, so dtb builds work at
   every commit
 - dropped the ARM_GIC and HAVE_ARM_ARCH_TIMER selects, both of which arm64
   already selects and the latter of which does not exist there
 - uart0 is disabled in m7642.dtsi so the board level override does something
 - the timer interrupts carry the GICv2 PPI CPU mask
 - added the crystal, eMMC PLL and watchdog nodes, whose drivers went out as
   separate series; the timer now takes its rate from the crystal too
 - the first two patches keep their Acked-by

Link: https://lore.kernel.org/all/20261208073144.2257688-1-emfox@debian.org/

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

