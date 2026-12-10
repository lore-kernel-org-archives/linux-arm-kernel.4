Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C53606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PoAKFlNw;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=UuqwXhJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=50eFmhOGoRAUN3jT3jKAmw7YOXf9pJGKBNChm4/LktY=; b=PoAKFlNwtMLw4vdKVW9+RgyRZH
	8M7dpUzlguVMjq/wQPxpdrw+0GF3P8eluXVSRPQbkNGJ6ZZLtROYsHhP8lLYi7WbXUSqiRlyZZitY
	UO635uV2PbkJIle6IEBQM1/aKwvzNJbV96ngLDfnq/rLeRNvkCXUrudulg98Y9yymDp9194E6VfFg
	UrKaEpDVoZdmYola6mxqanqyfyhLUYFD19z31sP7Ye/6Ib6ZJMSElqHD+AbL17Fj0umAu0H4F4v3r
	V/lEkhwZ3m4YZNXdSCOOBL12Ewn00aNsVElAqo+TSIi5uTRkb/OkzoJAbwNguxxgS2hj4km3eJXpF
	WPXSRRvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqm-0000000DVcC-1Tzx;
	Thu, 10 Dec 2026 00:17:32 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqO-0000000DV2t-2C0P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:17:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=50eFmhOGoRAUN3jT3jKAmw7YOXf9pJGKBNChm4/LktY=; b=UuqwXhJLbEwuDk/5+jbLnXq2B1
	Tb5OOgoVzJ6CFSmIbOve5xaL4vd/EssWmlp06jQvT+h1rodAfdB+aPGxfmW1frFIaQsOaj3joMqXu
	vTQax12HD5yzlEGlDnGd4HSyih0LFbONR5H3Sw2Qp1GvdXhqnhdQw9e4jbsOwDTn5yIuaKNxVDRnc
	PxxAWyI+31OitIXJYkXchY87QtSJArjuKFG8zLGtG7pglVt8iYe2LpoAsHOILLru5fZVPcKsmchuR
	+Mu/Hyk3oDcZTaB31o7sZA9eZyU0qFdMzSQtv+iU1K0JofKdBpEtFNy3rzEzALRYQWzBp5RunmvtR
	XHoMomZw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xbRq7-0008OS-0n;
	Thu, 10 Dec 2026 00:16:51 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Lukas Wunner <lukas@wunner.de>,
	linux-spi@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v18 0/6] spi: pxa2xx: PM fixes, teardown overhaul, and LPSS restore for MacBook8,1
Date: Thu, 10 Dec 2026 08:11:49 +0800
Message-Id: <20261210001155.12001-1-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: fourdollars
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161708_661176_0EF009D4 
X-CRM114-Status: UNSURE (   9.10  )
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

This series fixes interrupt/clock teardown races, adds LPSS private
register context save/restore across S3 for PCI-mode Intel Lynxpoint-LP /
Wildcat Point-LP controllers, and enables the internal SPI keyboard and
touchpad (applespi) on Apple MacBook8,1.

Changes since v17:
- Dropped v17 Patch 2 ("introduce clock enable and disable helper
  functions") completely per Mark Brown and Andy Shevchenko. Both
  pxa2xx_spi_platform_remove() and pci_device_remove() already invoke
  pm_runtime_get_sync() before pxa2xx_spi_remove(), so relying on the
  runtime PM core and CCF reference counts avoids any custom clk_enabled
  flag or mutex.
- Fixed pxa2xx_spi_probe() ordering per Mark Brown: call
  dev_set_drvdata() before request_irq() so shared interrupts arriving
  during probe cannot observe NULL drvdata in runtime PM callbacks.
- Added Patch 4 ("ACPI: LPSS: extract shared LPSS private register
  context helpers") per discussion with Andy Shevchenko and Mika
  Westerberg to eliminate code duplication between
  drivers/acpi/x86/lpss.c and drivers/spi/spi-pxa2xx-pci.c by moving
  LPSS_RESETS*, LPSS_PRV_REG_COUNT, lpss_deassert_reset(),
  lpss_save_ctx(), and lpss_restore_ctx() into
  <linux/platform_data/x86/lpss.h>. Further unification at the PCI PM
  layer can be evaluated after reviewing this baseline.
- Clarified the Wildcat Point-LP hardware topology in Patch 5 per Mika
  Westerberg (independent PCI function 00:15.4 [8086:9ce6] with ACPI
  companion INT33C1 skipped by drivers/acpi/x86/lpss.c because it uses
  PCI BAR0 on pci_bus_type, rather than Skylake+ intel-lpss-pci).
- Applied Andy Shevchenko's style cleanups (single-line request_irq(),
  PTR_ERR_OR_ZERO() for gpiod_ready, SoC capitalization, explicit
  <linux/container_of.h> and <linux/bits.h> includes) and removed all
  Assisted-by trailer tags.
- Corrected the Windows 10 Boot Camp MMIO observation wording in Patch 6
  commit message to accurately reference 00:15.4 BAR0 FIFO registers.

Testing:
- Compile-tested with W=1 (CONFIG_PM=y with CONFIG_X86_INTEL_LPSS=y,
  and CONFIG_PM=n).
- Verified struct layouts with pahole and style with checkpatch.pl
  --strict.
- Verified on Apple MacBook8,1 hardware across module reload cycles and
  5/5 consecutive S3 suspend/resume cycles without transfer timeouts,
  PCIe Completion Timeouts, or CCF warnings.

Note on tooling: AI coding assistants were used to help review PM/IRQ
interaction paths and draft refactoring/commit text; all changes were
manually reviewed, compile-checked, and hardware-tested by the author.

Shih-Yuan Lee (6):
  spi: pxa2xx: rename local status variable to ret
  spi: pxa2xx: acquire active PM runtime reference in interrupt handler
  spi: pxa2xx: overhaul teardown and suspend sequence to synchronize IRQ
    before clock gating
  ACPI: LPSS: extract shared LPSS private register context helpers
  spi: pxa2xx-pci: restore LPSS private register state across S3 resume
  spi: pxa2xx-pci: disable DMA and runtime autosuspend for Apple
    MacBook8,1

 drivers/acpi/x86/lpss.c                |  44 ++----
 drivers/spi/spi-pxa2xx-pci.c           | 192 ++++++++++++++++++++++++-
 drivers/spi/spi-pxa2xx.c               | 142 ++++++++++--------
 drivers/spi/spi-pxa2xx.h               |   4 +
 include/linux/platform_data/x86/lpss.h |  60 ++++++++
 5 files changed, 345 insertions(+), 97 deletions(-)
 create mode 100644 include/linux/platform_data/x86/lpss.h


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.39.5


