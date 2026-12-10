Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D240606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NXWy7PAR;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GwoSsrek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Unsubscribe-Post:
	List-Owner; bh=Bevl3ptabgFcrdvcPCY/g4bInXkQmSEFUOyUVk/ep3o=; b=NXWy7PARZ10oM/
	egFBCyrxxS5zv3k8eOJldjUm3mEPw5WYrRaco/aX6b3CZchXm6cx09pC+eDdPIDjlK+gd4OieE4Vq
	bIb6/QpJ6Bifsoeo6TknIRFRgn3H/sGu9VYWlYL276j4/IASRsAVa4eQwHnjvrnabcEIHMIXWqOmz
	UpkeI+Vd0vXq9phowQ/LrhJ2To1sgC91wQstFwxa8/RExR6z1WGMUIBUIrvmkgjUJeVDspz3B3sGG
	ULO+jult/G/EcyOn6+83xVfk4uESbv3WykrObTMYiJ8NY05TLNQdP3jZZHoXg5zYzXn6o2XgDOzPo
	OtQK1xNiaUMPg3EnnHeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXiu-0000000DyGe-1hRW;
	Thu, 10 Dec 2026 06:33:48 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXiq-0000000DyFz-2nH4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:33:47 +0000
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261210063336epoutp021dd01290e17e7edc3f10b0fb6ad41927~v0Ns2RnmB2296522965epoutp02X
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:33:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261210063336epoutp021dd01290e17e7edc3f10b0fb6ad41927~v0Ns2RnmB2296522965epoutp02X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884416;
	bh=Bevl3ptabgFcrdvcPCY/g4bInXkQmSEFUOyUVk/ep3o=;
	h=From:To:Cc:Subject:Date:References:From;
	b=GwoSsrekBuC5Y21C5CpGinWCmX6UynEUgiJ1CSYkBV5xLmZOZSbhES/z6nXbThU56
	 QhVoKrEhIf3xEIMgG8CVjN7jtYWlQMSkOy0VuZcZgir2qkyCYsItf1+XOT8YYQzs9F
	 mxYPnw8bheRhr1JjPl3XlHOB575OVNGqVSGU61Ts=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261210063335epcas5p45b8de7aa2d1e8f35b2476b04f62de57c~v0NsVpJnk1004110041epcas5p4y;
	Thu, 10 Dec 2026 06:33:35 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jlNFW01q6z2SSKd; Thu, 10 Dec
	2026 06:33:35 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc~v0M86nMC00201902019epcas5p1l;
	Thu, 10 Dec 2026 06:32:44 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063242epsmtip17ffddfbc0dea05d3e4b9b68d3ff24f1a~v0M6e4QLW1538815388epsmtip1g;
	Thu, 10 Dec 2026 06:32:42 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
Date: Thu, 10 Dec 2026 12:20:09 +0530
Message-Id: <20261210065023.3056582-1-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_223345_394132_125924D9 
X-CRM114-Status: GOOD (  17.55  )
X-Spam-Score: -5.2 (-----)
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

This patch series adds clock support for below blocks
found in Exynos8855 SoC
TOP & PERIC
PERIS
HSI
USB
There are many other blocks, for which the support will be
added in a forthcoming patch series.
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
Changes in v5:
- Addressed Peter comments about name mangling 
- Addressed Sashiko review comments
- collected Rb tag on patch-5
Changes in V4:
- Addressed Peter Griffin comments about adding QCH clocks etc
- splited CMU_PERIC to a seperate patch
- collected Reviewed-by tags
- no change in dt-binding, only .h in include/dt-binding is
  updated with new clock defination, so kept all earlier Rb tags
Chanegs in v3:
 - Addressed Sashiko review comments
 - Collected Reviewed-by tags
 - In patch#2, added samsung,sysreg property to the binding,
   somehow this was not cought by dt_binding_check
   Have kept reviewed-by of Krzysztof on this patch  
Changes in v2:
- Removed name duplicates login, as pointed by Krzysztof Kozlowski
-Corrected the sequence of binding, driver and DT entries
- Removed <linux/mod_devicetable.h>, as pointed by Uwe
- Added all the TOP clocks in single patch
- Organised the patches in the order: dt-bindings → clk-driver → dtsi
- Added Automatic Clock Gating, as suggested by Peter Griffin
-Since we are adding ACG, we need to add SYSREG, hence, added that
- Followed the name mangling strategy as mentioned in clk-gs101

link to v4: https://lore.kernel.org/all/20261203151046.1562399-1-raghav.s@samsung.com/
Link to v3: https://lore.kernel.org/all/20261113110612.3265841-1-raghav.s@samsung.com/
Link to v2: https://lore.kernel.org/all/20261009120137.2801911-1-raghav.s@samsung.com/
Link to v1: https://lore.kernel.org/all/20260728121111.2077860-1-raghav.s@samsung.com/

Alim Akhtar (2):
  clk: samsung: clk-pll: Add support for pll_4313
  clk: samsung: exynos8855: add block peric clock

Raghav Sharma (12):
  dt-bindings: clock: exynos8855: add top & peric clock definitions
  dt-bindings: clock: exynos8855: add peris clock definitions
  dt-bindings: clock: exynos8855: add hsi clock definitions
  dt-bindings: clock: exynos8855: add usb clock definitions
  clk: samsung: exynos8855: add block top clock support
  clk: samsung: exynos8855: add block peris clock support
  clk: samsung: exynos8855: add block hsi clock support
  clk: samsung: exynos8855: add block usb clock support
  arm64: dts: exynos8855: add cmu_top & cmu_peric clock DT nodes
  arm64: dts: exynos8855: add cmu_peris clock DT nodes
  arm64: dts: exynos8855: add cmu_hsi clock DT nodes
  arm64: dts: exynos8855: add cmu_usb clock DT nodes

 .../clock/samsung,exynos8855-clock.yaml       |  196 ++
 arch/arm64/boot/dts/exynos/exynos8855.dtsi    |   95 +
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos8855.c          | 2612 +++++++++++++++++
 drivers/clk/samsung/clk-pll.c                 |   11 +-
 drivers/clk/samsung/clk-pll.h                 |    1 +
 .../dt-bindings/clock/samsung,exynos8855.h    |  377 +++
 7 files changed, 3292 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
 create mode 100644 drivers/clk/samsung/clk-exynos8855.c
 create mode 100644 include/dt-bindings/clock/samsung,exynos8855.h


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.34.1


