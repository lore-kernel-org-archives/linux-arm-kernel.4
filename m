Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD18606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vPwfxJqJ;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=A2tc/pRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7EkS3RWYcPSj6DrrKlsE7YzmS3Wn6s/Zf0+qWw/BrB4=; b=vPwfxJqJmDoWKL3N+VIEMdaDmG
	JnObFG0i0CHFxHG/bAd47B8TK2DWiUQyqgiTbSYvEumJi55M+f5MkFcoGFDqrojLoQ3//MPqsHSpw
	m6enh60+rOqs4l6fLQFY07SmdIwhubPX7t9vjO9dz0A1fdAutb0x2fOIX+xk6KJQ10zOuzudxsM8x
	1eDOtj2zFgrOU++aXwsX5Cpm1+FmwG+yLNhnhLVXmLWkhQaPNK+99UvN8kJ392dgUlC9rpRKn0Ap/
	cTQpjSKHJjvdsfmofFDWpD9rVoCRrC/I+c3k3lpPEB9X9LJmhBlld84Wah8H/wKdxVWzse82E/XLd
	6Ger6gBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZt1-0000000EEno-2rsJ;
	Thu, 10 Dec 2026 08:52:23 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZsy-0000000EEnI-3aoB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:52:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=7EkS3RWYcPSj6DrrKlsE7YzmS3Wn6s/Zf0+qWw/BrB4=; b=A2tc/pRjNq0GDn+qjI7Y9q22AB
	vbS0wmhD/trl0mwW64vFxd/ZBNewR8r7LzD4RklLGv3T6S+R5MWJMoFuNoX7yTt9nPbUOuhOxWl0Z
	wt0SaAEm+aGKxdHODxVxqubgY0UhHQnhYdoScBq/it5GuAjyaBZsNKkx0qox7bMGUID3o7y47SFrV
	KJXfbemt2wcI3QTL7zNUnwVTc1gJTD1A1fmXxzD4IwuD4qZDABzUqlnRLVfZ2eh+HLILMXssZDIY1
	LM62zQK5OsRfJ59NCsa0jwZi5FeS3pHHu91ACoDUjj+9FvyWY5JcCr0sG3psvAVLuFF63xOZpdXbv
	MTgxCxAw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZsj-000Poc-0g;
	Thu, 10 Dec 2026 08:52:05 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] watchdog: mstar: add the M7642 watchdog
Date: Thu, 10 Dec 2026 16:51:53 +0800
Message-ID: <20261210085155.7-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005220_900519_31A6D1D8 
X-CRM114-Status: UNSURE (   9.40  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The M7642 is the TV SoC that MStar designed and that MediaTek sells as the
MT9652.  SoC support is being submitted separately; this adds the watchdog
described by that devicetree.

The block sits at 0x1f006000 and is clocked from the 12 MHz crystal: the
timeout is a 32-bit tick count split across two 16-bit registers, writing 1
to the kick register loads the counter and starts the countdown, and a zero
timeout disables it.  There is no register that reads the remaining count
back, so the driver caches the timeout it programmed and a ping loads the
counter again.

Tested on the board.  wdctl reports the driver with the expected identity
and a 10 second timeout; opening /dev/watchdog and not feeding it reboots
the machine when the timeout expires; writing the magic close character
before closing leaves it running.

---
 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml | 38 ++++++++++++++++++++
 MAINTAINERS                                                     | 1 +
 drivers/watchdog/Kconfig                                        | 12 ++++++++++++
 drivers/watchdog/Makefile                                       | 1 +
 drivers/watchdog/mstar_wdt.c                                    | 156 ++++++++++++++++++++
 5 files changed, 208 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
 create mode 100644 drivers/watchdog/mstar_wdt.c

Emfox Zhou (2):
  dt-bindings: watchdog: add the MStar M7642 watchdog
  watchdog: mstar: add the M7642 watchdog

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

