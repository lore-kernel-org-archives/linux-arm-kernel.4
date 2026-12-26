Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30732606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 14:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KsTWWm6x;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=LChrePIe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T02dW5rl2BIo0FAS3Ck/orrpfjUqQDcs1YCj2b8JgB8=; b=KsTWWm6xGQETCwwxGjNLZNuDxW
	jeATn30D4FnVNBDtW/2w9BWK1vFr3SB/7xCK8DkB8uiWvAwkhVAhEA/LdWLrvlcV6ywopABKtYIYR
	e17bpI6yqxTvBQNkH7qlOrGYmMhmoggL86BXtCI3WXa/AwIw9crjhLPywPlmEp0lrTSlr5tXgGrJC
	sX478I7heYaxw8fZ2wF2tVJlm67PB1ip8WILTOjh9W2Mr9scstl6r/8z0P9N7TTXbpk1FDiiSqdkK
	xmY8BCwpL0OBzdXrbnFHMRrFmmLQeulGB07rtgWPJOZF34iDka7mQULROE1n/tFS210JVz0RQhObF
	RB+7XgtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhT6U-0000000HWQ9-1JAq;
	Sat, 26 Dec 2026 14:50:38 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhT6Q-0000000HWPU-0i6U
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 14:50:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=T02dW5rl2BIo0FAS3Ck/orrpfjUqQDcs1YCj2b8JgB8=; b=LChrePIe+VDYMBrgGnEINlYXyl
	bfWph3r5jGr7MNdAOCKUMy0Hf1G/2a5Bcg846J7YAxriqzMlmLizq7otWg5X1+rZMLdzG5m/AodWD
	Y+EQ4cvqvCMKrXDh1vKgz4NaPsZNHKQozmtlez7zmPF6yjWKEqXmQHVUQtu7xZ/AOqgwMDtAISm0C
	7Q0IbQUy0F4WMc8n8TRSrKNePKizDSB3NYD026eUzvvAt48alHUJyfskwsPDCzSY23clfIs3J0kE9
	1I4Umh6+qTz6KWZtMXQ2PVvXIcyAR9jv46Et0c7DDWfZYlmrL8nnVTzMG0EkEvfAIBm/A7enrQeWq
	1VQuoaRQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT69-004jBM-2G;
	Sat, 26 Dec 2026 14:50:18 +0000
From: Emfox Zhou <emfox@debian.org>
To: Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 0/5] arm64: dts: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Sat, 26 Dec 2026 22:49:59 +0800
Message-ID: <20261226145004.5-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_065034_215766_C9913868 
X-CRM114-Status: GOOD (  12.63  )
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
MT9652, and for the FFALCON 65S535D Pro television built on it.  The SoC
describes four Cortex-A73 cores, the GIC-400, the architected timer, the
8-byte-stride 8250 UART, the 12 MHz crystal and the watchdog; the board
describes its three memory windows and the serial console.

The watchdog is the existing MStar MSC313e block, so the existing
"mstar,msc313e-wdt" compatible is used directly and no new watchdog binding
is added.  The watchdog Kconfig dependency is included so the driver can be
built for ARCH_MSTAR.

The UART uses reg-shift = <3>; dtbs_check warns because the generic dtschema
reg.yaml currently allows only 0..2.  The value is hardware confirmed and the
8250 driver supports it.

Changes in v4:
 - add the watchdog Kconfig patch for ARCH_MSTAR
 - drop the misplaced UART0 register-stride comment from the SoC DTS
 - narrow MAINTAINERS to the M7642 and FFALCON 65S DTS files


Signed-off-by: Emfox Zhou <emfox@debian.org>

Link: https://lore.kernel.org/all/20261221175942.4-1-emfox@debian.org/
---
Emfox Zhou (5):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON
  watchdog: msc313e: allow building on ARCH_MSTAR
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

 .../devicetree/bindings/arm/mstar/mstar.yaml  |  6 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  7 ++
 arch/arm64/Kconfig.platforms                  | 12 +++
 arch/arm64/boot/dts/Makefile                  |  1 +
 arch/arm64/boot/dts/mstar/Makefile            |  2 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 46 ++++++++++
 arch/arm64/boot/dts/mstar/m7642.dtsi          | 88 +++++++++++++++++++
 drivers/watchdog/Kconfig                      |  2 +-
 9 files changed, 165 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

