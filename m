Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEB8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vO/gN17z;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KtGXRHLC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ExyHvvNR8o7Fs/JktzxO+PJB7xRlSH6MfztGHaOhYnY=; b=vO/gN17zLpukks
	QrVTE2z2VmbWBXNJNJ7+Cf3hvoXhovcxLIYqoixh+COyYOYDJCY5Hj9gpwixR4zFMKul781rZRiVO
	rpa2yJ5+Ct/aEAYCWlTlbNN1NMvJZ9ISLLSmvzqRSwLW10D12S5KR6Is5PxSGLLZNuYKWhOsgPJKH
	7BvWplTZtvAdLUC5wgNNZa+wJGoU4fnhX9Twgtf0+Wful2jkMCwm8kJa8HdzofMowi1+C9Hhl6Owa
	J6MYTt/iPIkt1ubrB+5y9+qA/5EJTadDodWOn/S54HyXCTx/ZhHYbOzPML3H0MZnO5SlCq3oRd9XQ
	Y9MErtx6kAWdUv+UNVmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEH2-0000000HLhx-1V0w;
	Thu, 17 Dec 2026 16:24:08 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGs-0000000HLaD-1W4c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 165A81A1B03;
	Thu, 17 Dec 2026 16:23:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA27F60439;
	Thu, 17 Dec 2026 16:23:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 84D30103C19DD;
	Thu, 17 Dec 2026 17:23:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524635; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ExyHvvNR8o7Fs/JktzxO+PJB7xRlSH6MfztGHaOhYnY=;
	b=KtGXRHLCGWKFnpNRxWcxwRsPeqMnLDZe9ASVScAZBl1uuAspLL2G/DkTp5Rb8IyFKPtg78
	8p6yiXoHPE4F9yGGd0XTxpi+BmwCBIo14Btmfy5XZJhNqe/LMwlPAZPxDzNtrdBTkhGgOL
	vqV/vLKQdmuvnv9+j+YY5ypfsOfv7sSRMNaFIHMa3vtFI9eG3PtCVNLbQNbOV+Ggq9Eu8c
	3/y5UWGz1kkGizkgGZZzimZX2cM7nFy6ajn7N5a+44FC480es/6BGNJ6h6wuHhRJ/Pz7uw
	CfGhdfsGhDSMaq6p0LXvIS/iE550EyGdczq2KXzF14L5atOPygRjyXPp7rhklQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 17:22:55 +0100
Subject: [PATCH v3 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-3-d3ed245d2435@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082358_575118_4291A93E 
X-CRM114-Status: UNSURE (   8.72  )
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
index 41db3b707346..0ba12461af0d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20036,6 +20036,13 @@ F:	drivers/nubus/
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


