Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F41606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 18:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sneGPFuX;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=lP6f4DY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3C12al9GI267oT6SJiEP4KJbYfDb/P3FuNj5vxV5IzI=; b=sneGPFuXH79BqJeZA6DjgyW/eF
	VAvYh9k3D9y1RELF5rtOrr0v16VleVdi+5jlOtQXuEYMyIn4OjEh6H2EtA1imYjyJ4kZYhiH+prEv
	tfJVFhHAmwCixRIvL9UxOdq7w2XvJEjNPVlHZxqzw1pYyTomCQ1d9vGGf95To5DqGZzsL/xGUndVc
	zVUJcKnKljS5F6bN1gVIRRcNDFxsYFDWn0a5i8cMbbh7yWxVLSQfiVMdxE9mAJ3S+u3gk39yWmsyB
	iusHzcyqdKV/XFYNh+BbM1jIuhbcnxfNRpSNdsUghy+dq6PNmaLBShoCoVCRu5osZw5gZ3DB4pnaf
	k5lm9xyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRFs-0000000Dztn-3Rgv;
	Wed, 23 Dec 2026 18:40:04 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRFp-0000000Dzt4-0KA4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 18:40:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798051201; x=1829587201;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bR79JFSuwN12SiyNqPUYRHycxoAG/rzyEsKz5N3kkko=;
  b=lP6f4DY3Q+3PtK8RUHrfzEyiTwVqs9dypg60esN5uhMCTQ9BBl6LwpXB
   EqCbcL+GfEqEukm4KlnM8bWv6OpjznrgXQvVQhySU7SMqqfozQkTshrqp
   721C7UnQV/GDE2M1FgiWr236nw0MVFoHDj2W8XVr3nEAqRaJE1dkrP9BT
   XJvfk+P6/83nBdb11yEVuD+vNKJMFFWXzOvBmTQclTe14L/inhmE/ydNA
   AzVGSaGZOk9V86t1gs98EdltmKNU2IP67CtaYh+SQlguNybeqeu/RDNR9
   GzVqRYEdUpdc+zNHMUQxnrSXJvKZxmTGt7mvU5fPKmTUnRULGyLLIwSxt
   w==;
X-CSE-ConnectionGUID: 3EWSFnsURMemkaUgWiZr8w==
X-CSE-MsgGUID: qYyNXQ/HTxajOGcQzkZ/nQ==
X-IronPort-AV: E=Sophos;i="6.29,123,1794898800"; 
   d="scan'208";a="67286730"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 11:39:59 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 11:39:59 -0700
Received: from ROU-LL-M51280.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 11:39:57 -0700
From: Aubin Constans <aubin.constans@microchip.com>
To: Robert Marko <robert.marko@sartura.hr>, Adrian Hunter
	<adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>
CC: Eugen Hristev <ehristev@kernel.org>, Romain Sioen
	<romain.sioen@microchip.com>, Nicolas Ferre <nicolas.ferre@microchip.com>,
	Ludovic Desroches <ludovic.desroches@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, Ryan Wanner <ryan.wanner@microchip.com>,
	<linux-mmc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/1] mmc: sdhci-of-at91: disable selectively clocks on pm runtime
Date: Wed, 23 Dec 2026 19:39:18 +0100
Message-ID: <20261223183920.421213-1-aubin.constans@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_104001_393115_EC95D742 
X-CRM114-Status: UNSURE (   9.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.5 (-----)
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Robert,
Per Adrian' suggestion [1], please take this patch in your series aimed at
supporting the Microchip LAN969x SoC [2].

This patch makes the run-time clock disabling scenario conditional for
SDMMC hosts in newer Microchip SoCs, notably SAMA7G54, SAMA7D65 and
LAN969x.

[1] https://lore.kernel.org/r/8701b079-9195-43fb-95f6-a7604b290cd2@intel.com
[2] https://lore.kernel.org/r/20260907132617.1198548-1-robert.marko@sartura.hr

---
Changes in v3:
- Edit the commit msg, referring to the "GCLK cannot be stopped" silicon
  erratum.
- Link to v2: https://lore.kernel.org/r/20261014202619.715573-1-aubin.constans@microchip.com

Changes in v2:
- Edit the commit msg to say the patch prepares SAMA7G54/SAMA7D65/LAN969x
  SoC support w/o immediate change.
  Also, move and summarize Romain's own commit msg close to its sign-off.
- Restore Claudiu's author and sign-off email to the microchip.com address
  he had upon writing the patch.
- Link to v1: https://lore.kernel.org/r/20260918153414.909333-1-aubin.constans@microchip.com

Claudiu Beznea (1):
  mmc: sdhci-of-at91: disable selectively clocks on pm runtime

 drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 15 deletions(-)

-- 
2.43.0


