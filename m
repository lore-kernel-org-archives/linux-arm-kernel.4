Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A31606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xJyAc9Uh;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wPfUUuvK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U2BeG0Wc+DPNqN99TV0EHfcleVReXzUtpM3x1Y7Kn+c=; b=xJyAc9Uhgibh3y
	S6EFcxzOIcjmFILxSEirw/th93m8ajbKexTnjILpRpkkah+XxGiZ2pbcw9pur4Jyo2WycTbIskcMx
	zXpBQHzNACiDaRwz2a88tjdaOQ1g9xGOa0ABOzb1RY1Tpwe51tMBcaNYs6mk/Osmgv2AEGf2MtpDr
	EC5Oe1AKDelTNTdKUjQuswYYoDbam3zeI+UekLEys9xjohcdpb+cXlD6LutfII+NjcCeg/UTiOzSX
	32Smw3KysA70x+qwGadC2GdnfcUtjSp+aTS/hydbKVTPM3CWNEdh9Jm9eDSirnkD0Pc9mJNzNWBvE
	nzS6tZxbIE3k9dJoL8iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9uo-0000000GdbD-0QHc;
	Thu, 17 Dec 2026 11:44:54 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9uj-0000000GdY5-2Lpv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:44:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0A66F4E419FF
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:44:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D5471604ED;
	Thu, 17 Dec 2026 11:44:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B2E7103C1172;
	Thu, 17 Dec 2026 12:44:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=U2BeG0Wc+DPNqN99TV0EHfcleVReXzUtpM3x1Y7Kn+c=;
	b=wPfUUuvK8bGG/EvUR9jszr33g1mLuG8kOQSzubWccQZK1BnQfpjVHLVP8invmHFUU5r8jT
	B7bVScGDCe1eJnt63ygw21retkv2e3hoCPGfrsAZ4/oe80Bmvdhag5r0GmKo96BU/JXAjM
	2LaV4xFGgvCULV9P0WoDvrzEVvEy1TgLBlA5kGJIt0FAwVWMQh9TENj/tJ5Fs95fBOwzvU
	yCjP9y+YeEIXzFUAa77FAWTl8dOOeQ2Jr3wfRKJ+skgktg8Ou6vOP9CLDvA6G5FJ2tLlWc
	iuGC8S17ULCMaTq0DaVtdtS4ueSoPMKl3tqnxXGMOvAzcIrx3+5wVTydNiZl4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 12:44:32 +0100
Subject: [PATCH v2 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-3-49a7b573eb40@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034449_767865_496A4306 
X-CRM114-Status: UNSURE (   8.98  )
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

I have the platform, I currently use it for my developpements and
therefore I care about the clock controller driver and the SPI
controller driver not being constantly broken. I would like to step up
to help the Nuvoton team (not visible in the diff since they created
an MA35D1 catch-all entry) in the maintaince of this driver.

Acked-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..cfceb0a635dc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19982,6 +19982,13 @@ F:	drivers/nubus/
 F:	include/linux/nubus.h
 F:	include/uapi/linux/nubus.h
 
+NUVOTON MA35D1 SPI CONTROLLER DRIVER
+M:	Miquel Raynal <miquel.raynal@bootlin.com>
+L:	linux-spi@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
+F:	drivers/spi/spi-ma35d1-qspi.c
+
 NUVOTON NCT6694 MFD DRIVER
 M:	Ming Yu <tmyu0@nuvoton.com>
 S:	Supported

-- 
2.56.1


