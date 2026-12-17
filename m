Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3F7606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IC0bH1g1;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lEx6j8yA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5SwREPVQoTHSXC8WBiAzQcltk768a0tnEolTLgG7+lE=; b=IC0bH1g1TyfsRX93rJr9Zhm8/N
	izhelhcPqvi8hbZ9DDoFIt5tu/5vtoMA2aJlZsoPvAhlpFWsaTnJMWPw6Igman9ENlF0XU6YYH0fB
	tiA+LCIh2Jr6Atd+nxkDXeIoAqmpHBI7I7Oe8fN20TmarxNdWNLa6XUwpJ2Esb9lZiTrAB3wwVRt0
	yqbpZj98UmsW2DMqsSK20A0HkTn5gmPWzGojYn11N5iJ9bHpbP07MQOqke/L+N2sgChXNkpzCMb/D
	AEI63umN8RYJhQJkwzUuUuunRZHV469/RjAQuWVQU5mCWpueSGaGBP5+4M8rt3eqZtepPOh0D5oB1
	hXZVWFMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ug-0000000GdWm-34EA;
	Thu, 17 Dec 2026 11:44:46 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ue-0000000GdVq-2IYY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:44:45 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CF8444E419FA;
	Thu, 17 Dec 2026 11:44:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99FFD604ED;
	Thu, 17 Dec 2026 11:44:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22680103C1165;
	Thu, 17 Dec 2026 12:44:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507877; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=5SwREPVQoTHSXC8WBiAzQcltk768a0tnEolTLgG7+lE=;
	b=lEx6j8yA030ClYAQeC3Nz2xFT6fVXB8COZ6Uz7KzyaKkhrEUTAhoE3/CtE0cE8Sd2bfrU8
	9ctBNPFY5TbMbxRxmBhTycH/o2hAgIYJRfPy4s5MGuc3k6psSX6pL88FpX33xOGwT9Fgus
	aCbpnUIfK7tKhKGh0yGVcKg8LpdZaT5YvLxXY/sR+F/zt0msK7sTv43p7eOtp+FUR+DH3W
	30qnLhVGkMe+2yjWZrvqWBJZN4Ofop3ahEy/6aQeNRORTsvDsOqkn38TYWv+Eh1bvxeJPR
	BO8PbsV0Aj9phpRUnxrBk3vpIM4qrctS+Q5CJkrQ6HuXe4LetoHI+pX6kJYzPw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
Date: Thu, 17 Dec 2026 12:44:29 +0100
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52NQQ6CMBBFr0K6dgwtoRBX3sOwKO0Ak0gH24oaw
 t2tHMHlez/5bxMRA2EUl2ITAVeKxD6DOhXCTsaPCOQyC1UqLaVs4UW+Z+/gucQU0MzkR5hNVTs
 Jj7gQWPYJ8uBgoDcoNG3VoDXYaJE/l4BZH71bl3mimDh8jvwqf/bf0iqhBKxLrY1TOGB17ZnTn
 fzZ8iy6fd+/BD84n+wAAAA=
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
X-CRM114-CacheID: sfid-20261217_034444_732813_5616E0D2 
X-CRM114-Status: UNSURE (   7.45  )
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
base-commit: 69dbffe2d549f5dc52058d8182623ba9721dc06a
change-id: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


