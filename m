Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AD2606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mITTRerc;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=H9ZObPWF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X4FiQHlqWFQ5vYJBrXVHNf+He1eQ582BAwQNy+Z2EjA=; b=mITTRercztpKVboznHrKpU1hut
	W2OjokyxH95TkoVT4aDQnU2Uavv7RZJEiBPiRND7Rg7KyO1RaMqXDxD8z6Oj4l1B1jGm1HRFPrFBx
	RY6oOakC2A9h45JetxG1jpy1c6jFHLIsf83Iy7KB2J1obEXzG3LcinxX1ThfCp/Wq7M9YVRE729v4
	TIeqs6E9+U/LPmkYl09Tw1ABKrR2lxlRhTruaw8SdBfm5rfLsshPdMt+gRfsNPuEY+yfQ2WL8A44L
	EVnLjfIORX+0iTjly4aKlBH2plFY6uxyPIeGvBZEnn045XcQAO2++3JCOXTaAFuB0yVtcMrJfKDvn
	gD+2wg+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZUx-0000000E8Ef-0RJ2;
	Thu, 10 Dec 2026 08:27:31 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZUt-0000000E8EH-3mz7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:27:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=X4FiQHlqWFQ5vYJBrXVHNf+He1eQ582BAwQNy+Z2EjA=; b=H9ZObPWF2JYa7Jwf2XuwKbydsD
	9eGsiRxRmNFtFh4HWBVKsaXjLJEslb9c5+igjmd6IljDyi+EQwkA/7YorGLwOqD1s9eSJu4LwOxSg
	zwrPXbrcyXoyc1asQy947YVh2Bbe37ZOUodTKretiq+gdK27X6HrAEw8ac5QF13eRYjro76Oq1L/Z
	SfIDUwBbfcppELhRHYrHtl1sG91w81H35+OIBO3GTvXaGAyxfRQk/ws9SVgKMUcKqpTab3WrknHwk
	Y/DSmyWD4ReLmdwpvxS/RzD1vBEdwFu020wbByosXJgD+E9EKIudKK8CZ/ym5VT8J2oVALCN8JEpv
	pTSQC0iA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZUj-000OsK-0T;
	Thu, 10 Dec 2026 08:27:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] clk: mstar: add the M7642 eMMC PLL
Date: Thu, 10 Dec 2026 16:27:08 +0800
Message-ID: <20261210082710.7-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002727_975967_F92C40A8 
X-CRM114-Status: UNSURE (   8.81  )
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
MT9652.  SoC support is being submitted separately (arm64: mstar: add the
M7642 SoC and the FFALCON 65S535D Pro); this series adds one clock block
from it.

The eMMC PLL offers discrete frequencies, not a continuous divider.  Its
parent is the 12 MHz crystal, which the binding requires and the driver
resolves through the clocks property.

The gate is not in the PLL block but in CLKGEN0, hence the two register
ranges in the binding.

Tested on the FFALCON 65S535D Pro (M7642, arm64) with 7.4-rc6: the clock
appears in clk_summary, the enabled row reads back as 200000000 Hz, the
hardware enable state reads back as Y from the gate bit, and eMMC
throughput is unchanged.

---
 .../bindings/clock/mstar,m7642-emmc-pll.yaml | 71 ++++++++++++++++++++
 MAINTAINERS                                  | 1 +
 drivers/clk/mstar/Kconfig                    | 10 ++++++++++
 drivers/clk/mstar/Makefile                   | 1 +
 drivers/clk/mstar/clk-m7642-emmc-pll.c       | 304 ++++++++++++++++++++
 5 files changed, 387 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
 create mode 100644 drivers/clk/mstar/clk-m7642-emmc-pll.c

Emfox Zhou (2):
  dt-bindings: clock: add the MStar M7642 eMMC PLL
  clk: mstar: add the M7642 eMMC PLL driver

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

