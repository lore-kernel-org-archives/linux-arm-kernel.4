Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8213D606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=foYUSSM0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF3diF+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dBXrwOsiFinPDQjHLxdAsuFrMkK6uSPKpXupWQffCuQ=; b=foYUSSM0qsGaaNWnZ9N/Zwz3EM
	cEQORVR/g8yQqLcjU4FcRkh05ZDIsIFkQvdvtKZwtQDCZept3lOudCQ3x3OkHFvf/H6+3jO9J2amf
	fFpnKEZokbaGxNwzU5pHlzoGOweh7+sgagWDWLcRTnCQc2Ui/CIajhTe9QLpV8NRODonUQfw9y3QA
	im9InzTf5iJNxPf+Pc+vyO6Mtlmyzrsk2siAQNwcmaTpSkQr7rMBiohTboSKDxeMnJvTaptWBd1q8
	jM39gMzYC6ogG67Jvlbr+ryiHh0C3r0Io23Qc4CCyCld0S5xtoeoAz8W7r6cLJgWNuNU+kIN4+7nL
	MUlBGMrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxAd-00000009Q0H-1tYf;
	Tue, 08 Dec 2026 15:31:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxAZ-00000009PzN-0Zn0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:31:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBE7A40E11;
	Tue,  8 Dec 2026 15:31:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C8B1F0092B;
	Tue,  8 Dec 2026 15:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743914;
	bh=dBXrwOsiFinPDQjHLxdAsuFrMkK6uSPKpXupWQffCuQ=;
	h=From:To:Cc:Subject:Date;
	b=JF3diF+GfqBfj/bB6TjsWSzL2Sbsj49hgf6rNaS7egrC9+pApE5tGtP/j8H2Qujn4
	 hmEK4BnUNy4JYDN8YqzY0074sRAJH1tXSys5Y0CyPU2QGF/pAzZI8apgRCumtAlKYH
	 Lsw97wG1LE201g4cZfmcvRZ68q8ts5LY/mxFlLgfidcswAF1mDSkjs5h9/0fJ/EitM
	 mQ3sLDQqYvBbuXq6QkS1g+K9gRxV8WLxHUUQlNESmro12wsiV7M4sFZ0xFnAY0NIWo
	 +HQSMHqVnuFGxKzhhTy/65Kri8o4GNONOpcO605Sc6oepQ+AEPhVITB7gWTcAZU6F/
	 rxtoItAEbF9PQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Dmitry Osipenko <digetx@gmail.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	Gregory Bean <gbean@codeaurora.org>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>,
	imx@lists.linux.dev,
	Jacky Bai <ping.bai@nxp.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-tegra@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Mark Gross <mgross@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Nishanth Menon <nm@ti.com>,
	NXP S32 Linux Team <s32@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Shawn Guo <shawn.guo@linaro.org>,
	Sowjanya D <lakshmi.sowjanya.d@intel.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Subject: [PATCH v2 00/11] pinctrl: Fix 11 critical and high bugs across pinctrl drivers (batch 3)
Date: Tue,  8 Dec 2026 15:30:14 +0000
Message-ID: <20261208153145.1241156-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto next-20261207
 - Drop pinctrl: sunxi patch to avoid conflicting with Yang Siyuan's earlier in-flight submission
 - Rework pinctrl: imx group parse error handling to preserve non-fatal malformed DT behaviour while preventing uninitialised group_desc insertion
 - Clarify why pinctrl: stm32 must retain pctl->irqmux_lock with hwspin_lock_timeout_in_atomic()
 - Collect Reviewed-by tags from Antonio Borneo, Bartosz Golaszewski, Frank Li, Ju Nan, and Neil Armstrong

Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>
Cc: "Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>
Cc: Alexander Sverdlin <alex@sverdlin.org>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Dong Aisheng <aisheng.dong@nxp.com>
Cc: Fabien Dessenne <fabien.dessenne@foss.st.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Gary Bisson <gary.bisson@boundarydevices.com>
Cc: Gregory Bean <gbean@codeaurora.org>
Cc: Haojian Zhuang <haojian.zhuang@linaro.org>
Cc: Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>
Cc: imx@lists.linux.dev
Cc: Jacky Bai <ping.bai@nxp.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-gpio@vger.kernel.org
Cc: linux-omap@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-tegra@vger.kernel.org
Cc: Lokesh Vutla <lokeshvutla@ti.com>
Cc: Mark Gross <mgross@linux.intel.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Nishanth Menon <nm@ti.com>
Cc: NXP S32 Linux Team <s32@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Sowjanya D <lakshmi.sowjanya.d@intel.com>
Cc: Sowjanya Komatineni <skomatineni@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>

Lee Jones (11):
  pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
  pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()
  pinctrl: single: Protect group and function updates with
    pctldev->mutex
  pinctrl: imx: Avoid inserting uninitialised pin groups on parse error
  pinctrl: tegra: Require at least one register bank in
    tegra_pinctrl_probe()
  pinctrl: imx: Serialise MMIO register updates with a spinlock
  pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
  pinctrl: keembay: Check src before calling keembay_find_free_slot()
  pinctrl: ti: iodelay: Protect generic group addition with
    pctldev->mutex
  pinctrl: stm32: Protect irqmux restore with irqmux_lock and hwspinlock
    during resume
  pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

 drivers/pinctrl/freescale/pinctrl-imx.c     | 88 +++++++++++++++------
 drivers/pinctrl/freescale/pinctrl-imx.h     |  2 +
 drivers/pinctrl/freescale/pinctrl-imx7ulp.c |  3 +
 drivers/pinctrl/freescale/pinctrl-imx8ulp.c |  3 +
 drivers/pinctrl/freescale/pinctrl-vf610.c   |  3 +
 drivers/pinctrl/nuvoton/pinctrl-ma35.c      | 21 ++++-
 drivers/pinctrl/pinctrl-keembay.c           |  6 +-
 drivers/pinctrl/pinctrl-single.c            | 12 +--
 drivers/pinctrl/pinctrl-sx150x.c            | 12 +--
 drivers/pinctrl/stm32/pinctrl-stm32.c       | 33 +++++++-
 drivers/pinctrl/tegra/pinctrl-tegra.c       |  2 +
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c     |  7 +-
 12 files changed, 154 insertions(+), 38 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


