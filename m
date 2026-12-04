Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1711606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fecDkOsM;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=LhkjJtrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r5pJ2BigiqOShVhY6HOAEYM57kROAzG+U64w5/jR+yw=; b=fecDkOsM7qzvyl5V2qiohDiKO7
	ZlL9GqI5y5ziNiPdo8FD2hTt83HzEchzT/fn9fId1JCmg+pAx4EZRg+Y+kLh7dpB9Jqm5hBbddj1H
	DmEFao/88Cx1HW+kLepTFtJpCVRZDkADkK66q63YASANd3K8mhylPwTwsqjWs1i8WvRJKJlm/dL5v
	u8dH6aM10KCxWskceU7JrmwOgjJGBAE3mYxN2lpbFtj/0PuKpxEyMFyWcfouau0kN7B71ksOJ3PrW
	B5C7bSRBAZmekxAKEoJcKSAaGieQ/BibPkRQCbQEBj5bZFBNag7EWiEvtGRYiWMNqUyrnL62Wu3k7
	BZcWXfIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXP8-0000000164E-1b1e;
	Fri, 04 Dec 2026 17:49:06 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXOw-000000015zw-3Rft
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:49:04 +0000
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id C5F154C442F933;
	Fri, 04 Dec 2026 18:48:20 +0100 (CET)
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
Subject: [PATCH 0/3] Add the Exynos7885 watchdog
Date: Fri,  4 Dec 2026 18:48:09 +0100
Message-ID: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406501; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=r5pJ2BigiqOShVhY6HOAEYM57kROAzG+U64w5/jR+yw=; 
	b=LhkjJtrO9rObgYQteyORikTqE+ykMraoANKkVPLGP7qoJ1MLCg9Rpp/9bnTrfuA8AmKT7AaSjpaK
	j8raZ83KutlYUdkPpE6BflkNtdBdWLQ5IT8k0VaRuoGCeNDmSuQQETgg11qdc+6FceefMLIQy6iWxt
	zgFSAder+dxfpbQEPqnVbfxoKettOhegw+4Swewky1if1lR17HenNPHAOFmLV2lf2Ru2lsYx1mDhrB
	hCEwNph01/jcf+0oNL+5zSGPd2jr1EHyDcZbRDG39FPaNQSgcnBEFdhlSK1lDQTnGhCdnp/9L5JAT9
	GkA+U2cxn0WGdowRCy6jcG/g5xz4y8RQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_094855_309366_2377B6CC 
X-CRM114-Status: GOOD (  14.94  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Exynos7885 has the usual Samsung watchdog at 0x10060000, controlled
through the PMU like on Exynos7, but with bit 24 in DISABLE_WDT,
MASK_WDT_RESET and RST_STAT. Add the compatible, the driver variant and
the SoC node (disabled).

The values come from Samsung’s kernel source for the SM-T510 (Linux
4.4) [1]: the samsung,exynos8-wdt variant of s3c2410_wdt.c, which the
SoC uses, with mask and reset status bit 24 [2], and the watchdog node
of the SoC device tree [3].

Patches 1 and 2 are for the watchdog tree, patch 3 for the Samsung SoC
tree.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with a
board device tree that enables the node (not upstream yet – it is meant
to share a dtsi with the SM-T515, exynos7885-gta3xllte): the timer runs
and is petted through /dev/watchdog, an unexpected close resets the SoC
after the 60 s margin, and RST_STAT bit 24 shows the watchdog reset in
the next boot. dt_binding_check, and dtbs_check of the Exynos7885
boards with the node enabled, report nothing.

I found no other work on this watchdog on the lists.

Claude Code (claude-opus-5-5) helped with this series: it looked up the
values in Samsung’s kernel source and device tree for the SM-T510,
wrote the changes and commit messages, ran the checks, and ran the tests
on the tablet. Each patch carries a note saying so.

[1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9481434f9b0b644925a9bb2feaf3940219d
[2]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
[3]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L1976-L1984

Paul Menzel (3):
  dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
  watchdog: s3c2410_wdt: Add Exynos7885 support
  arm64: dts: exynos: exynos7885: Add the watchdog

 .../devicetree/bindings/watchdog/samsung-wdt.yaml    |  4 +++-
 arch/arm64/boot/dts/exynos/exynos7885.dtsi           | 11 +++++++++++
 drivers/watchdog/s3c2410_wdt.c                       | 12 ++++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.54.0


