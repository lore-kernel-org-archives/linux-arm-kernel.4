Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B378606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eshxImaA;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=ZE1kghLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r3O/YqvJYQPxpd5JtHDQk2fNHo8jbbKXN2jOM58pNDY=; b=eshxImaA+/sa7Z9IMrAOTGryWH
	XHXYjoRXZVGvM9qB4G/x4LuUDB+ppu6/AWACf6JKtbyejN3VZHRN7n8rW6AAStdjmrfTvvhC5M9TW
	XTFzEt5AMaubGN7Fzhx3q54W6OSwkN5gc1LxujPmbNFNmDwg7qaSDRY7VMrk/ABEMrl4IYImT/hnh
	vaaEIRKzbI6sWDQzIxCUYtDmy0+YVx1ngBtJUGG9s1syvsYQn64+OPnW8hc4WGJV+/zJTwF24HUHK
	7pc82yJ2zupmzw3O/F+D+n/C9MXQudGCrvgQBzYQHLU743OlQ/vwG91iT+EBI+l5bkUyOqS+JNIGB
	IFqW4XXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDM9-00000008xHL-0kbS;
	Mon, 14 Dec 2026 21:13:13 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDM5-00000008xGr-0QtY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:13:11 +0000
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 175354C5E4F563;
	Mon, 14 Dec 2026 22:12:36 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v2 0/3] Add the Exynos7885 watchdogs
Date: Mon, 14 Dec 2026 22:11:55 +0100
Message-ID: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797282757; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=r3O/YqvJYQPxpd5JtHDQk2fNHo8jbbKXN2jOM58pNDY=; 
	b=ZE1kghLUE1oHQdilZqkt+9BJw6uamKbLWGz1JsEkMH2ErudxO1/FK27QN8wV4HExoNnTIF/+N2VN
	QnBoPn7GjiJ/n42kPC5Is8y9Dvca434MwsFzwRCbg79iRLjTwlQra6EuKZXOApKoBAEqDTvtGU3SDZ
	r//jyfo9HTTEhT0Y8CA9EHbo7fgKX7K0z3sx/qwpT8JSqXk5nDIsgS6gfsbGccdgdpJeQhas9ngn9n
	ZseZMn12rV8xie4vDlVyhnSGz9B/hsjLSwAiI0htBNDTxiu03sHZJ+/KPK09HQ3SacEqXqpcxMokqD
	t08XGw4lADMidysegLw0s1PjI1iK1kHA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_131309_630347_2C3E8A03 
X-CRM114-Status: GOOD (  15.65  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Exynos7885 has two Samsung watchdogs, WDT_CLUSTER0 at 0x10050000
and WDT_CLUSTER1 at 0x10060000, controlled through the PMU like on
Exynos7, with bit 23 (cluster 0) and bit 24 (cluster 1) in DISABLE_WDT,
MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variants,
selected with samsung,cluster-index, and the SoC nodes (disabled).

The cluster 1 values come from Samsung’s kernel source for the SM-T510
(Linux 4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c,
which the SoC uses, with mask and reset status bit 24 [2], and the
watchdog node of the SoC device tree [3]. That source uses only this
watchdog; it has clock gates for both [4]. The cluster 0 address,
interrupt and PMU bit were probed on the tablet: the registers at
0x10050000 read as a watchdog running from reset (WTCON 0x8021), SPI
232 becomes pending when it expires with interrupts enabled, and with
PMU bit 23 cleared it resets the SoC with RST_STAT 0x00800000.

Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung SoC
tree.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with a
board device tree that enables both nodes (not upstream yet – it is
meant to share a dtsi with the SM-T515, exynos7885-gta3xllte): both
probe, the timers run and are petted through /dev/watchdog0 and
/dev/watchdog1, and an unexpected close of either resets the SoC after
the 60 s margin, with RST_STAT bit 23 or 24 in the next boot.
dt_binding_check, and dtbs_check of the Exynos7885 boards with both
nodes enabled, report nothing; without samsung,cluster-index, dtbs_check
reports the missing property.

Changes in v2:
- Describe and support both watchdogs, selected with
  samsung,cluster-index, instead of the cluster 1 one only. Sashiko’s
  review of v1 asked for this [5]; the cluster 0 values are measured on
  the SM-T510.
- Patch 3: “Add the watchdogs” instead of “Add the watchdog”.

v1: https://lore.kernel.org/all/20261204174814.453359-1-pmenzel@molgen.mpg.de/

Claude Code (claude-opus-5-5) helped with this series: it looked up the
values in Samsung’s kernel source and device tree for the SM-T510,
wrote and ran the probe of the cluster 0 watchdog, wrote the changes
and commit messages, ran the checks, and ran the tests on the tablet.
Each patch carries a note saying so.

[1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9481434f9b0b644925a9bb2feaf3940219d
[2]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
[3]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L1976-L1984
[4]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/include/dt-bindings/clock/exynos7885.h#L55-L56
[5]: https://sashiko.dev/#/patchset/20261204174814.453359-1-pmenzel@molgen.mpg.de

Paul Menzel (3):
  dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
  watchdog: s3c2410_wdt: Add Exynos7885 support
  arm64: dts: exynos: exynos7885: Add the watchdogs

 .../bindings/watchdog/samsung-wdt.yaml        |  8 +++--
 arch/arm64/boot/dts/exynos/exynos7885.dtsi    | 24 +++++++++++++++
 drivers/watchdog/s3c2410_wdt.c                | 29 +++++++++++++++++--
 3 files changed, 56 insertions(+), 5 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.54.0


