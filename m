Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9FB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fpT1o8i4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ss1/btJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=; b=fpT1o8i4rF3NpYFUJojx1p3eVF
	2P8tuJgCBxj62GyZV0TEgnJBSvJ20j1eApJjOXaLjDZt81OT+qHa30VkwoBD/LbxnWADKVbSD3Qop
	XCA2fPpeeXe5p/IEbh7sifiaPudw1FSP/V/3zVn7WeWbB12oCm6IPgHKP4ifkAvgFDB2wmU0ClDvR
	BEeNO9lBKCqyRL2l+gtEGFBpuXO5Dd36SPYvihdkQFbazbMCCt26jsno+To0SZ4n4RrrskOL1x0cq
	KShcGmio+Iv70Cexi05EVNlfn6O0uH0xykBVpGgNmWE2xs0qGQqRW44+qSBEG8e9Rt8TEabZ4WlE+
	A6mSmx7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK7H-000000048LP-1ASq;
	Sun, 06 Dec 2026 21:49:55 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK7E-000000048Kr-0Ap9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:49:54 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38754910f39so746234eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 13:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593791; x=1797198591; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
        b=Ss1/btJRAR2Izl41vPCHsYdujh6w97sYveaeisWpuwBmy2kGpHTksTR054SFVZmGWA
         jWLWa8eMrwHKxJRW5ZcN9DVwJqkIFbWLrOxit2CXnYUvcPzYcBaySCePhZ/tnFfm7OBN
         AOJguRTO5Oo2eoNK8Fv01bGhQGnZzNIIY/Uz48WQ9UIqJOeZIXIxhIOiG5jEfVH8QhvT
         L0oTil4nSMOeFjLzFMhCfXYQoasdCiTMNOo0mkC8TLgxn6peOot5Ruvjvn/ibBMTX+Xs
         km9EMQeMXW8de2py/aXX7mubyjg4M9In1oWfCFHMc0AiVvdciMYCemL8o0i9b0zaAWFD
         3RQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593791; x=1797198591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
        b=Nw9l9wYPF3Kg9KBrdsP5sjR3l71UFGbCEbHJfltLQwtqOmacK7GPS2sIB82Mz8dt3W
         0SzHFHY4Vez9XwqUpzY2z2MzfIbn+icDt206r3z42oUbjjiaHEjsQs1RAj6N1H6QQvzv
         LviqObFMgYf7ceHGR0aGxvJe42FUvn6Tlsr8cVk6glKflKsBRMpg/EAOra4TWRes7s2l
         aRy2HpHgilBmaK+WBcvhXUha0e9U46LGKkOOLr/cL0raslJeptGHR/bx7xPFr/cXxzaz
         qS0RWCqh+mGRKaV3RX13HJyYYU+1TCQYtFvIXTDCtwYajyiovioYMEAJBrh+Jz1wlmL6
         7ePw==
X-Forwarded-Encrypted: i=1; AL+hErEP9MYakjw3ugrkaJ8hhTvoR0PjshUzYpjXoy1h9CUTaTjB9uRZVcQYGLti7ntYIBOMEVS1qadd21YYn56vuXZo@lists.infradead.org
X-Gm-Message-State: APuU4Z/6fkbtB1gPUMn5ZR5v8Q8q1+qLgdVGwe+Jk8MchOdRr7zYakWK
	HmqmAtSo7hTvRTWVhY+pZ13OD+PgqzwIy+r5qLK9Qzu2Y4K9QREFi0Va
X-Gm-Gg: AZFdTZeESL/vZChCc3lBbsE3H1ADJFXshnln+9bVYQyrPGukFwW0mwF84jmlmVaqTwD
	o0sls2irAbfhT7OVWP5RWvq94i7R1ESdBUIf4dbufNvf3fIcKiewCdmilgmYcEK0yp2vJsn9d1P
	vT06Y+g7z6j5oDn0ibGhVIgHTTaZmAkfaII1nBGHn0MuIxS7mzEVqJV7FDKJ/0teN/CtlOBVN0N
	s1ko0Aq8hFPFkcKrpkL1jYHJOBUxHHSHmRP4RuDJIDX43DkRmcbrHjqpoE1/WeA2NSABWBMLfN9
	lfxhYBzXNNRehgKz/FhN4ZG7E4gR/IR6v1D57ZinRDyqxFxmgOA21orn5+7VZQlyHVp7XUATOdH
	X9TwKVtuHERv1Nev5dkRRwemSzcyyV0+5MAU8CDSXsVil5wkeYids9lp21eZhil+QNZHEvUsyNt
	viNOb3EvlmjgsiwWsMurb+vLKuWF0DoI9znp81xVDbfMRPHrCCzFk9S95WJwQZXBkzCgSBITYtu
	qZA7fD5gqvRnXl/Vo7o0BjAjFMZh5P0vOP/utUESBtdKdpboBu5pgfEgdPIzvKZjWvA/VH5CYS2
	y9GBc2NVC/VEr68KUqid4wXfLnXUIRFqBkFQ/InweokTo/L6Trt8Cmbq+7J9FQoveIElGe9bCcD
	6FZZml8gZC9P9yQc5rnNMiWKZeS5yIpR+tkOnKgbUf1n+MBDrWP9m/vWdYbNw+OrEPC51zB+thK
	eiO1VpNqWiKdj2ffJyQeU=
X-Received: by 2002:a05:7022:5f14:b0:1b5:a243:198a with SMTP id a92af1059eb24-1b5e0bb9fd6mr5088341c88.18.1796593790928;
        Sun, 06 Dec 2026 13:49:50 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm32287642c88.0.2026.12.06.13.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:49:50 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Kees Cook <kees+treewide@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@axis.com,
	linux-omap@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jesper Nilsson <jesper.nilsson@axis.com>,
	Lars Persson <lars.persson@axis.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>
Subject: [PATCH] pinctrl: replace remaining GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:49:39 -0800
Message-ID: <20261206214944.225180-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_134952_113968_DDE4782D 
X-CRM114-Status: GOOD (  10.65  )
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

A few remaining pinctrl drivers contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----
 drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
 drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----
 drivers/pinctrl/pinctrl-single.c            | 5 +----
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
 5 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
index 074b2c626f6f..95550361cfe8 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0+
 /*
  * Marvell 37xx SoC pinctrl driver
  *
  * Copyright (C) 2017 Marvell
  *
  * Gregory CLEMENT <gregory.clement@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2 or later. This program is licensed "as is"
- * without any warranty of any kind, whether express or implied.
  */
 
 #include <linux/gpio/driver.h>
diff --git a/drivers/pinctrl/pinctrl-artpec6.c b/drivers/pinctrl/pinctrl-artpec6.c
index 8c06dc73bd4f..10533340f136 100644
--- a/drivers/pinctrl/pinctrl-artpec6.c
+++ b/drivers/pinctrl/pinctrl-artpec6.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the Axis ARTPEC-6 pin controller
  *
  * Author: Chris Paterson <chris.paterson@linux.pieboy.co.uk>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/device.h>
diff --git a/drivers/pinctrl/pinctrl-lpc18xx.c b/drivers/pinctrl/pinctrl-lpc18xx.c
index b154cd22aaef..cc5a031eeaac 100644
--- a/drivers/pinctrl/pinctrl-lpc18xx.c
+++ b/drivers/pinctrl/pinctrl-lpc18xx.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Pinctrl driver for NXP LPC18xx/LPC43xx System Control Unit (SCU)
  *
  * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/bitops.h>
diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index 10f52a7a52c1..338e33da88ce 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Generic device tree based pinctrl driver for one register per pin
  * type pinmux controllers
  *
  * Copyright (C) 2012 Texas Instruments, Inc.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
index 28c893bcad2b..40991a946be6 100644
--- a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
+++ b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Support for configuration of IO Delay module found on Texas Instruments SoCs
  * such as DRA7
  *
  * Copyright (C) 2015-2017 Texas Instruments Incorporated - https://www.ti.com/
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
-- 
2.43.0


