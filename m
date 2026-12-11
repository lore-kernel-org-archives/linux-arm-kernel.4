Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2FF60A2637
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q+C0gcBJ;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=jpwQLbL9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tSesA7uVGo+hk+H7EBaoEN0gmEjx5yruq2sHmeNPSQE=; b=Q+C0gcBJcZRgDjYtGnNfp8p3gX
	L0C29fz/k31sWoCRP/CcY3xDQlCRkZQv2fj2HQJnSMngYSy9oXNQ9tTL7ERrTvuu5rzhTPeVHrTZy
	7dUYPCFmEGJ7yCt24q8bORQDxqUP+klOjliJLVsZC+lGg6mo1F50XE6XZfNAKPPpPrv1PEVI3lwHe
	s1HtNAwc+KJ713qPBgOjN5hz22y42qTZutjsQMcwe2gmz7JA9i2fmZ2aVZkd84Pzo58elTPKwPPw7
	alqpV/cIo2FnIQJWZMGhYavbEYvl/wcJd+P03t9jgFHQEs5zPIdL/8uL7PwE4EgtBHAdSeOEY+w/T
	t1udKsMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ml-00000001SON-2uEh;
	Fri, 11 Dec 2026 17:25:07 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Mj-00000001SNI-3uDP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:25:07 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 71764234BB;
	Fri, 11 Dec 2026 18:25:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009903;
	bh=tSesA7uVGo+hk+H7EBaoEN0gmEjx5yruq2sHmeNPSQE=; h=From:To:Subject;
	b=jpwQLbL9DGEyMQKnDnpM30AMVkCcy7l1geH4pkP7xek2JpRvb2Ec2T3A2Z+tW5LV+
	 OD58+kLYmA+81rzsas1Qw3wCXGNqRfGuwZ4Xp2aqRSABSIRVN4ghjl/JaWV4yDL1dn
	 ukvUTbFpGkcJnapmDROsbC8c8X3MJ0SUgVpVOOUFVa9fi9thEJArQy9dhUWszL7J9x
	 qFgn5CbWqT5xgabdMLJWQ64smas+JaBP9ja4OQLy3Eq9b5OttJjx2QKl64iT4br8ns
	 UV0oKzBYgemwhGmSrM6lam06KE5W2kw/P6+MsBAEB/X5No8R40eIwlXJlJQhktSan2
	 12i0/UGKriHTw==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/6] arm64: dts: imx-verdin: Assorted collections of small fixes
Date: Fri, 11 Dec 2026 18:24:48 +0100
Message-ID: <20261211172456.218207-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092506_128215_B38E8733 
X-CRM114-Status: UNSURE (   6.88  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Assorted collections of small fixes and cleanup for Toradex Verdin i.MX based
boards.

Francesco Dolcini (6):
  arm64: dts: imx95-verdin: Fix Zinnia UART_2 CTS GPIO pin group name
  arm64: dts: imx95-verdin: Fix usdhc3 200 MHz data pin comments
  arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
  arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
  arm64: dts: imx8mp-verdin: Configure the ETH_1 PHY interrupt pad
  arm64: dts: imx8mm/imx8mp/imx95-verdin-ivy: Drop unused mux.h include

 arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi   |  1 -
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi       |  2 +-
 arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi   |  1 -
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi       |  2 +-
 arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi    |  1 -
 arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi |  2 +-
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi        | 10 +++++-----
 7 files changed, 8 insertions(+), 11 deletions(-)

-- 
2.47.3


