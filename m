Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bX89ALco;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y8fsVeaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oxoNF5ukyLf+98BiwIOM2HjsFJtg6V8rS/wfHAqwYdI=; b=bX89ALcoykpNKgFuQ0/qRYD2+X
	xvQRSFqrQDpNKoAU/Xj1eHmL6BkNyb2e0pSqouNAVC8AywpqLNfUkutiuQwPvFr7n9N85CxdKrOSI
	otIB2jkeP8i6ahaBJgR+nWDrWxzzH0hmIiXZ1sKrtbfhveppoMPj923i34uqoFDXTmiid+R167P78
	nTx2y4VsYJRhfsKlqrJUsa7KMTS2hRtMXA+6BV9oa3KMNCnNiFCMeA40ScX3l4Cv4qyElcpBDqA8O
	S2nd4iZunJuXtqMDar5MZU0WfxEhzzTBSqs2jyDc05Ynknczc33Eq3cy48o4sfRSACrv/ne/dQKpk
	73X8nnKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzi7-00000000g2h-1S7d;
	Fri, 11 Dec 2026 12:26:51 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzi4-00000000g2K-3oGG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:26:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E0AAB4E41968;
	Fri, 11 Dec 2026 12:26:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE6E160223;
	Fri, 11 Dec 2026 12:26:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D02311ED0066;
	Fri, 11 Dec 2026 13:26:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796991999; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=oxoNF5ukyLf+98BiwIOM2HjsFJtg6V8rS/wfHAqwYdI=;
	b=y8fsVeaFd7V7kuk9H8HHDv/JqgW14dLSnVUys4k5Q7lTWcSDrb7DL9/80wEBhHgfqDBrwz
	PC/Jv1+uzwRctd+aJq2e+QCosZlD8mrXVU/S6OyfKUDKCbLGtMJArP1m/HH/WWS7kB8DZT
	+2/YYvpAflp6hJHVv8AK6syjLZ5KhDZfP8zNSO/E2SR5uNdH+ZVWGMvwwevyFsq9o79nJZ
	1PjADAw4QTxK6cfKyVSaTx1SwJ6W5mG2pAgxb/nnA5uMST49UjuUS+EyNa3KBC/pqfMpNO
	0XaOyNtC6eCvAF7reYSiontXND5W11AjIPXvfjU/NnGBoc767ts51QBHFSCyhg==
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
Subject: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
Date: Fri, 11 Dec 2026 13:26:16 +0100
Message-ID: <20261211122620.106367-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042649_105038_88E233F2 
X-CRM114-Status: UNSURE (   9.91  )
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

Hi,

Here's the v11 of my patchset that adds partial support for ACPI 6.5
clock resources.

It addresses comments from the never-happy Sashiko.

The two parts (clk and ACPI) are needed for client code to just
clk_get() the ACPI clocks, but there is no dependency between the two,
which means that they can go through different trees if you think it's
better this way.

Changelog in v11:

[2/4]:
  Instead of adding a new helper clk_find_hw_dev(), reuse
  clk_find_hw() and pass it a new parameter.

[4/4]:
  Reword commit message

Cheers,
-Paul

Paul Cercueil (4):
  ACPI: Add basic support for ACPI 6.5 fixed clock resources
  clk: Pass struct device to clk_find_hw()
  clk: Update clk_find() to support an alt device name
  clk: Search clocks of ACPI device with its companion device

 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   6 ++
 drivers/clk/clk.c       |   2 +-
 drivers/clk/clk.h       |   3 +-
 drivers/clk/clkdev.c    |  48 ++++++++----
 include/acpi/acpi_bus.h |   1 +
 7 files changed, 205 insertions(+), 15 deletions(-)

-- 
2.47.3


