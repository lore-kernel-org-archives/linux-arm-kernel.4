Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D7C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlcqflU/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/a8SOj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=; b=SlcqflU/wP+zIC
	2CVJ3gPQUqPxXZUJF1AtHr60Zv2l9vUqtXZoqwukdh7vdUpclwvJcTYeConTI/39iI1N5LU2sgyhR
	6GFlt9OCs2eXL5eimLKPyPhL+BfzfZRB9du0+dsqmJAFZyC+T8l0na5LO7hh5nUouMPGHBSp5xp1/
	FL9ZXTdOYatruSjK2X8503PInt4GUTcrHp5hkgygdZGWLdIeRK1hgEBxdVugfcompU0sO4iL9NJor
	yYWyllOUaLKDtEBOdN+CPXG8mpq91G+bU5QSavtGVeVvSHtnu90j7N7iiKhZ+T1pC6C9UYYk0j88I
	Z0qKOPQszu+K1leTW0Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRU-00000006PKw-2D9f;
	Sun, 20 Dec 2026 15:03:20 +0000
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRR-00000006PJ0-3sXc
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:03:19 +0000
Received: by mail-vk1-xa30.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so625487e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778996; x=1798383796; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
        b=K/a8SOj4+GNh2cKokY+vaaLCY1lACdN/F9kU4TB1MNBO9YEA5Okfi8fvmDhBpw22Ed
         zliWUSGOgaiRcajSDN43vTGr7nf6iZWKiIRUdESK4vOHycolA2bAH7DMD2qvb6llcnXb
         DpuQG1ytkG477wuMc3fGYffk5musgN8IrmEy/44MHGUWa2ekhDKeDXl7nJfYsazQRtu/
         ycW7UV/1Bcg7bwi50/2GmCkWOsmgDfYkIY3euSboFHI3gkc3/h3VHpHKBPeSuOjOOiAS
         ysiFh+2RB1NqtqpCFfS/jZY6nVzpNVN/f+qTlTkdr+ahiSTsU0NfoV5D63hyHVUqt0YI
         ofrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778996; x=1798383796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
        b=gkAXKChwOFiFIRJck173AeovqwXgWTCkw3TzsqkPpX4ebf0xTh+/vHiKE3+3rZtkGB
         QhXpDCBUtzr2Keg1WJ5VmiqJJjGaBYOjqNEn36joEE+N4Ig5NHWl1LZb6TjSeiy7B83C
         jxyPdiaO3zwxHLD6j3IHSvY5aQN8gKIRtc2ISBtJMdh/CDvqfgWvllXLXYKmCbGvOQvt
         PP+s/L4Zt/OUJokcc3x0rBlWnuVnWy2wyHDvCo+qnIk35eUakTTHATstFDMWOuyvyW5G
         xU3MeNPfRgdzWisxaMtlJdwTbFVgqmERin3dotxBBM50ZsTHwuTTxkMApBP4BCpl2lZ+
         1K3g==
X-Forwarded-Encrypted: i=1; AL+hErFCgwx/LOtEkAvDQfwuspmaE4Do8U6nqrMZ254Au+2zFoGsP61BpPYQ0e1lAugW5A+k6Bxv4mUCPcM7Pgqr5Xim@lists.infradead.org
X-Gm-Message-State: AB4q+uHK7zr2bnBnFVAhMZ4BDVTePOiqrXPZmRdWXVCcRRDjkNHBinBF
	MSsjiC0/Io1+o+CMHTIBKQ5wdnhVL0LcaT3y/SvgSj7dI0e+jHFSKLef
X-Gm-Gg: AZFdTZeBmIoPlahXGEhjLoN7CMcTeZRxqFFEw2MFeoVVJpOAh9fk4YDqJg4I5uYSj9O
	RTE3RMuM/+4llOwszxgNWFmWDwH3rRHI6oJ7elKC4RnNKfpb6vYOysQ4RkzhBDpqHJuahkB0pIQ
	dvfypBIOR3mxCBKNiC0y2QJtvpxECdbowWYSUn/ZIWAMB1iq0PyiVDrys+wz0XtcaGLbnbPrv2Z
	LXO5NaGAP9S/Sj+UXXjsZU2f9e2XqXjPKuWRoyCZLj1xquggvGgym3SIjUJ2eDA2n+9ISRk2ZDi
	P97+L0xmyfo/Kn7a2y/TB2o+POuNxz17fpfHROkEmBUm4zveXh8dbOj7pRXzKiKgclPikb0l8xt
	zsq0nrXDi6I27UOzdNkAJznnnw0Tg0B8rQ7dz7s6y35264l4ORk47P1CDUOYmsak4kl5RoL5jsS
	8acAzmZMUGdtmQSzUkAGlTEk8Ozorv4PlvFk8yZBQU1dCftVTqYcCqP0MIvwXHps37TyY5B0Ukd
	WILFwfxWJbOIScMXqvdBl1j0e8cSrDD68D6IItvFPWmrpaPlmA1abZOL4h30PEGOQ5lK3mUzjFG
	LUZHFugo+kDM8hyTzZm3/ZZRacym4J6xPi3VdEscYnA51CrKJNYJQc7IeIG3SpCc1aBYh6GJwyH
	n6zsKHMkvw/IG4a7SUyc5hvrk1aPwcL1Gsdqp5tNRoasgfKnng3F+GiUzPS92PwSxVO1XhZiAR8
	A/xlcnZJMCW8zRYY9y4a6Alw==
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr1155572e0c.5.1797778996495;
        Sun, 20 Dec 2026 07:03:16 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:16 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 5/6] ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
Date: Sun, 20 Dec 2026 15:01:09 +0000
Message-ID: <20261220150110.17055-6-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070317_978362_7C383431 
X-CRM114-Status: GOOD (  12.96  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In imx_src_init(), if of_iomap() fails and returns NULL,
WARN_ON(!src_base) only logs a warning and execution continues directly
into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
dereference.

Return early when of_iomap() fails, matching imx7_src_init(). Also check
for NULL src_base in imx_src_probe() and return -ENODEV so the reset
controller is not registered with an unmapped base pointer.

Fixes: 0575fb754dbf ("ARM: 7198/1: arm/imx6: add restart support for imx6q")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.
- Return -ENODEV in imx_src_probe() when src_base is NULL (Sashiko review).

 arch/arm/mach-imx/src.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
index e49525276..000000000 100644
--- a/arch/arm/mach-imx/src.c
+++ b/arch/arm/mach-imx/src.c
@@ -172,7 +172,8 @@ void __init imx_src_init(void)
 		return;
 	src_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!src_base);
+	if (WARN_ON(!src_base))
+		return;
 
 	/*
 	 * force warm reset sources to generate cold reset
@@ -219,6 +220,9 @@ static int imx_src_probe(struct platform_device *pdev)
 {
 	struct reset_controller_dev *rcdev;
 
+	if (!src_base)
+		return -ENODEV;
+
 	rcdev = devm_kzalloc_obj(&pdev->dev, *rcdev);
 	if (!rcdev)
 		return -ENOMEM;
-- 
2.43.0

