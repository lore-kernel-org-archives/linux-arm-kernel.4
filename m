Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8582B606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=14Wm9U9M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz6DqlZ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8t5kgQf7dGaNb/DuHbjm2K6iD/1P22WVZ+QLUobGjbw=; b=14Wm9U9MS4TYrfMQRrkF6lvsWm
	NdkLFYctqZ4n/9fRj0C8uUCfEStY9d8IbmXfekvQ4P5gfi81msGDA2cd4e21FOYiAcm1kLKgzW5R4
	1rZPy8Us/4B4LoRPnQlSB68PcvLObDE7+7OtKVQPCRjh3el+yZl/KQYNIgFKkoBaY1xEyb+Oc5f2u
	bUkRm8ARjUlWNDWHvE+2x1c78jACImdH4lLaNn+pQQCavNZpNzgTgZ40YtFZtYgVJrwdEK47f29F4
	+Vbn0Q05+lVg8xeMQVqyCf29V+Rd/V8ZX3Nv9C1XIdnfjzPoWcCoA/mcMaz1on7p1yq9dKHOk0E/p
	Lhyx6Dzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQz8-00000004dut-1eWN;
	Mon, 07 Dec 2026 05:09:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQz6-00000004dun-30Ah
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:09:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39BB743A90;
	Mon,  7 Dec 2026 05:09:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756281F00936;
	Mon,  7 Dec 2026 05:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620195;
	bh=8t5kgQf7dGaNb/DuHbjm2K6iD/1P22WVZ+QLUobGjbw=;
	h=From:To:Cc:Subject:Date;
	b=mz6DqlZ0BfOnjL15I7TQX1sJwA5J0hbBk1gxv+0NnyYGJbbHVzVg4V6LgXFz4zUEH
	 zWIj4WdslH99M6p3huOu+dP4Cxh9Zhyltc1ipihzf4BR6edyCldBK4/nrnU2DUNgOf
	 73VA0Jf63tobC9PeOb/vG/qf3q6LNqxZCyV3iUWzdqFvJ4eHWmUDxWgPpzdlfzdKCx
	 ZOVs41FwEgaMJ5gWMU1qlhCviCNFwcPoviDmda+uBSlcTE/wQv7tE+kL6+J1S4scm2
	 GzCttUcdyVNpCoe1bsCJ0cmEtqe1oYJSf+Zr3L9cMxx7HsYujvKj7R/fplpKh8HVrQ
	 di5kMIRULoIXA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-clk@vger.kernel.org,
	Sylwester Nawrocki <snawrocki@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] clk: samsung: improvements for v7.5
Date: Mon,  7 Dec 2026 06:09:42 +0100
Message-ID: <20261207050942.576027-2-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2725; i=krzk@kernel.org; h=from:subject; bh=wH8w3EzVLnI88w7eKRWmvnv91brkSFMajRkiLht7qcY=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj+Wr9xnYPLWmiRu8Ox/7CWcnjcF8uFcPEe3a 43x/cQZsGWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY/lgAKCRDBN2bmhouD 12SfD/4wHJ+Qama/HDgbeyLP0wc4DVWNpMSoaox/P2Or20nI0nD4/acr7hNocwUjpB2gO39xhe1 YrE4jghVOWMz8kjHW0eHsJQ9BCe6n9NDYO/ZJ/U4Palyxq16YL2g+EQ5k7Ih00+z3A9iyxny1+E 2s8DpsPN4qvN6VxPHwxnvbGu09zjJOffwv2akznqXhE5HWU4eu68bDc5VGK3VA3ffaJ8tghcmuZ rFq3X7q5RUwjyvR87HgG594hzlsvLuEUBg+gw9hne1yWVqK+k4keBFES/ULXad9ed5lgAjOnnGk 5QEBAblEHsDx7RtBi4P2AS2ZKIDytVlFf7EOc7lto+QWrJrXcBXIOOWcyG7xlS+k4RKflbKeU+Z WWrdFRwDbjnlCDkhj91LKRbo7GL2FgOKivBBeu4VCDlwz5kLHijxBORZCetWCkYFNltcHAAnDWz sWGgraABK+P5FeWthQyyIrdUlzcwFYbLPMs5CDhJagWgSGQQTlTvxa/o1jrnsh9Chyd0oir5SS9 zIFLATYjIP5ppYKfklcFJhtxqySpCRjl7WVtg+W4SWoj7TMNXIwhIGr0aJ8VEVBK/sbgKf+Fo1I eivt2szFCZuRE78uIVEEoueYVUIPBt60Gc6hP/xX80ekrObxTfvDDEXq/H9RMdM0Wq6CnRgytHE G+QEDOtfbdQ4JjQ==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-clk-7.5

for you to fetch changes up to eda1eb4ef988b0bf701c55a7699e868f60f80502:

  clk: samsung: fsd: Terminate PLL rate tables with sentinels (2026-12-01 05:57:43 +0100)

----------------------------------------------------------------
Samsung SoC clock drivers changes for v7.5

1. Several fixes for old issue of missing sentinel in PLL rate tables.
   These were present in almost every driver and went unnoticed for
   several years.  New drivers also copied the pattern.

2. Reduce boilerplate with subsys_platform_driver_probe().

----------------------------------------------------------------
Brian Masney (1):
      clk: samsung: exynos3250: convert to subsys_platform_driver_probe()

Lee Jones (13):
      clk: samsung: exynos5420: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5-subcmu: Detach power domain on add failure
      clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
      clk: samsung: artpec8: Terminate PLL rate table with sentinel
      clk: samsung: artpec9: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5250: Terminate PLL rate table with sentinel
      clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5410: Terminate PLL rate table with sentinel
      clk: samsung: exynos7885: Terminate PLL rate table with sentinel
      clk: samsung: exynos850: Terminate PLL rate table with sentinel
      clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
      clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
      clk: samsung: fsd: Terminate PLL rate tables with sentinels

 drivers/clk/samsung/clk-artpec8.c        |  1 +
 drivers/clk/samsung/clk-artpec9.c        |  3 +++
 drivers/clk/samsung/clk-exynos-arm64.c   | 26 +++++++++++++++++---------
 drivers/clk/samsung/clk-exynos3250.c     |  8 ++------
 drivers/clk/samsung/clk-exynos5-subcmu.c |  9 ++++++---
 drivers/clk/samsung/clk-exynos5250.c     |  1 +
 drivers/clk/samsung/clk-exynos5260.c     |  2 ++
 drivers/clk/samsung/clk-exynos5410.c     |  1 +
 drivers/clk/samsung/clk-exynos5420.c     |  4 ++++
 drivers/clk/samsung/clk-exynos7885.c     |  1 +
 drivers/clk/samsung/clk-exynos850.c      |  1 +
 drivers/clk/samsung/clk-exynos8895.c     |  5 +++++
 drivers/clk/samsung/clk-exynosautov920.c |  1 +
 drivers/clk/samsung/clk-fsd.c            |  6 ++++++
 14 files changed, 51 insertions(+), 18 deletions(-)

