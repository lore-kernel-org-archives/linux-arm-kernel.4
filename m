Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB839606C28F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jTUHlFl4;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=; b=jTUHlFl4oB+fu0tk4nc516mQxr
	KQs+8laclDwa4ge3WVaZYJUy/EO4nWtRfDO6f8XEfVJ/xjJoXS0Us9sErSxgOyokK2WJi14jBLF2c
	TzVmQN4cxmh640jwch84f/5/cmZ4X58MM56qdfXyw5A8Y9hliPgdWgvi9IjVapB6Z5VfX93yB2lF8
	pJtghCCfhxKjK1kdJZJ9ngfe5Q6HnalCaK9j5HvR5A2siUVcq9nA73ewpbi6FFPaFPxWVZK+etz1M
	cXBrNKPY6CA1vygelH9NWmYn1uPqoSZw9rPOg5Kp4vA2kdqV01D34a8I77XOqkk+DIBiql5FS0KFE
	04Atbosw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemN-0000000FPJB-2UFf;
	Thu, 10 Dec 2026 14:05:51 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelw-0000000FOnW-05w6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 006CF4E41949;
	Thu, 10 Dec 2026 14:05:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C119D604ED;
	Thu, 10 Dec 2026 14:05:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E06811ED1283;
	Thu, 10 Dec 2026 15:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911515; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=dvK7pjce01y3OoCnV6UMrrvHORTibBSPeRo7D8Jbmr85ZLsVaVYzoCLuUnkH3tIEAUo4ro
	QTxm8bXiIoFqknZ0Lgvt7X+h91SSqalWabJg5JR1czHJSkZGjTb4c+ha/qZuN+qJezVqk9
	/zyIY3sZhqrGIWP5xH9t6iqcdfP3pl7A6dHqkgXv/znuNE/mJld/h6/+dI15RzNNgpy4fK
	69OXzsd8B96PicEn+HzGYSZNeVavU7MJrKHU4QVNozinrT22CwiH3ASYiIH0SJW5i97F+Q
	sKQCBu5707w00WXq2QEjejHJFrmWKFv/fxT8REtvBftYjAYk8sMkahDrEMUl3g==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v10 0/4] ACPI: Add ACPI 6.5 fixed clock support
Date: Thu, 10 Dec 2026 15:04:52 +0100
Message-ID: <20261210140456.147872-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060524_291216_FCE6F465 
X-CRM114-Status: GOOD (  14.42  )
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

Hi,

Here's the v10 of my patchset that adds partial support for ACPI 6.5
clock resources.

It tries to address the concerns that Sashiko had on my v9. The change
to the clk/clkdev was becoming quite big, so I split it into 3 small
commits.

This patchset was tested both for devices that are probed at boot, and
also through hot-plugging of ACPI tables using configfs. The ACPI
clocks are correctly probed when a new ACPI device is discovered, before
the driver probes, and are correctly unregistered when the hot-plugged
ACPI table is unloaded, after the driver is removed.

The two parts (clk and ACPI) are needed for client code to just
clk_get() the ACPI clocks, but there is no dependency between the two,
which means that they can go through different trees if you think it's
better this way.

Changelog in v10:

[1/4]:
- Fix deadlock occurring on the error path of acpi_dev_init_clocks()
- Move the list_empty() check inside acpi_dev_init_clocks(), now
  protected by the mutex
- Fix comment clk_get(NULL) -> clk_get(dev, NULL)

[2/4]: New patch

[3/4]: New patch

[4/4]: New patch
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

Cheers,
-Paul

Paul Cercueil (4):
  ACPI: Add basic support for ACPI 6.5 fixed clock resources
  clk: Add helper function clk_find_hw_dev()
  clk: Update clk_find() to support an alt device name
  clk: Search clocks of ACPI device with its companion device

 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   6 ++
 drivers/clk/clk.c       |   2 +-
 drivers/clk/clk.h       |   8 +-
 drivers/clk/clkdev.c    |  48 ++++++++----
 include/acpi/acpi_bus.h |   1 +
 7 files changed, 210 insertions(+), 15 deletions(-)

-- 
2.47.3


