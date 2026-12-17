Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B41606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9LJ+iIM;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u5U5+hbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=emv3A+U9dyZvGvgCSNCSdLJ2yloKzch4Gken/iHW4EQ=; b=T9LJ+iIM11wmNFHtfsGzaWZ36A
	IC1+c1/Bx/XZFaQAKeWVgbvhrw2isZJhs4IWByrc+OLMDun3zkuH6DqfvTBEC/swWwtXYXnq+1F5q
	0SssVXs1ZxHH/Sn9GvgFkEnDeNl63Pj8pb9i0GN3x2zqJP+YZwxRHQN1QQi/cRGm8krNFILDx8wGL
	nuzynk1LJA/5ijVzkZ2NiJnAxB+ECR4pog4UnkcZ721RkYHQHEImD8rLmPYvK572jK/57X+Hr5aNR
	YlMAMD4QTqaWgMXZe+tegso6VrOO88HOfKhEOOy+C0hF9xNyPeOLwfhXZNzx8diw9Fxzry0syse8+
	QxpZQndw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGs-0000000HLb6-0HVd;
	Thu, 17 Dec 2026 16:23:58 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGn-0000000HLXa-0rXh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:23:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1A59AC072A8;
	Thu, 17 Dec 2026 16:24:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 770EF60439;
	Thu, 17 Dec 2026 16:23:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CD11103C1F87;
	Thu, 17 Dec 2026 17:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524629; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=emv3A+U9dyZvGvgCSNCSdLJ2yloKzch4Gken/iHW4EQ=;
	b=u5U5+hbM2SIuIbIpYbhCrZocP+vEvHgnOBQcL05PAJEzkdiista9QMXexS6E1aeA5APY0H
	TxEkkIOwKk7ygoFJYU7DXeyKPW/AK3ocvZ+RkZzdXnKfoWNXFRrueLx4JiT2/P5gKecr/l
	2uQbqO7Z8/0enBpPF+fHnbfB1BR3/xrv1iRaEDlOI8omMspUwGqd1DqvjOIRIdDAXOAqtR
	1WgAmqqX+jofBv1z8TkVCL3zpx/r3Tzl3vhT83/dyYGNsNIxC+7rpBW+VS4Hy56H6XK81D
	0q2Wd6Ptk6Qug09cIjOZ5NNCbZfXjErRjKeddaXrtO4D0toYpSnpnW1w/KKkxw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/3] spi: ma35d1-qspi: Fix continuous reads
Date: Thu, 17 Dec 2026 17:22:52 +0100
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52NwQ6CMBAFf4X07BraAkVP/ofxUOgCm0iLLaKG8
 O8WLsajHue9ZGZmAT1hYMdkZh4nCuRsBLlLWN1p2yKQicxEKgrOeQkPspWzBu5DGD3qnmwLvZa
 54XALA0Ht7AjxMNDQEwTqUiqsNaqCRefgMc5b73yJ3FEYnX9t+Ymv67+liUMKmKdFoY3ABuWpc
 m68kt3XrmdraxIfv+DqV7+I/uygVZUriVWWfvuXZXkDCCRhQkwBAAA=
X-Change-ID: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082353_393310_1E63149B 
X-CRM114-Status: UNSURE (   7.79  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller is arbitrarily limiting the size of the SPI
accesses. Patch 1 drops that limitation, which makes it suitable for
flash continuous reads.

Patch 2 is a general improvement follow-up.

Patch 3 is a proposal to step up as co-maintainer of the MA35D1 SPI
controller driver, because I do care about it at the moment and
constantly seeing it break is a bit annoying.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v3:
- Rebased on linux-spi/next
- Link to v2: https://lore.kernel.org/r/20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com

Changes in v2:
- Collect tags.
- Add a second yielding point upon 4kiB transfers through the regular
  SPI API.
- Link to v1: https://lore.kernel.org/r/20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com

---
Miquel Raynal (3):
      spi: ma35d1-qspi: Drop a pure software limitation
      spi: ma35d1-qspi: Reschedule during long PIO transfers
      MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer

 MAINTAINERS                   |  7 +++++++
 drivers/spi/spi-ma35d1-qspi.c | 23 +++++++++--------------
 2 files changed, 16 insertions(+), 14 deletions(-)
---
base-commit: 2ba66b26621dbe9fb204975cc4b6c6d5f6202bc3
change-id: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


