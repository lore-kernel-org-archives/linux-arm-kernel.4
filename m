Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE94606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JjFLpTDw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWPQoBND
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=; b=JjFLpTDwfZ34DkWUCUE9sU6aUN
	2/GGxa5rHDQAbLyp+6qnLpqdS3yo6KQIORTPcT+P56tTmn2w4Hz7cZJrxGDaOFe+MGs+oUWnx7Tjr
	XgkJW3Cta+wfea63aPJT4rR9UdsfT8L9LhwzAmCfMwh6gK1WdwOqvC1og0xwiFuFVHxfzWmvzrijf
	1lJfeJWsePy/WIf3sMreg9sig1oeJp8F6WG2rmyeU4kDdEsMmaG6cqVPdavxX0VAr8kedzyMlKD87
	XfWkfVE202vlrG8KiYpbbBa2UG5tnrLz2mKUfHGMIMNNcF6/yyc0E8kEohTe8q/BuPTn1U840qmib
	ck6u0/ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK4Q-0000000481Z-2dW3;
	Sun, 06 Dec 2026 21:46:58 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK4O-0000000481D-3oMx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:46:58 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-36a6ce64b95so1266562eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 13:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593614; x=1797198414; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
        b=fWPQoBNDGTaP3u8/5e3HRirzQIYHNT+fJBO6nwdvda4VLhK+UnIzN4oV0A1ninu6jX
         JF3Q3U3gxdKTmQcDrx5PJHUY67ZeBOmhV81bEkMIeoEnvKXqfFeIn8voJFzpe1X3jGIa
         yYWBZ+yLy6PT6+YejYheArMZSkoPZD/B8c+ReTLwn2y5inj2Nf8UkEfa9+B+DxF3lE/Y
         qq88zk6gkdvqhKqCfaoR/LUSN8jNkthF7le8ZrCj1j6QBYECGhzIU2VHGurZXqFkyhDx
         q0QmxoMGY+mluMwta/E4ZLFWSFit1Ne0GOsF64FEEEugZqkU2X+zl7FSfvTvlgV89oKm
         ZFqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593614; x=1797198414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXxN/HszkbFhotOftOmSacMmz+l8w2x8nWFN4tIRl9A=;
        b=DuU/R8RRalE4xb+WvVEGllexrUtiIKYiJZg66y4791iEjuyIPdpkaDF9tbJCqT2pYQ
         apZhGxLKf1lF2FkZREJy6xGE6+7O56n9olRuaA49DbmNOp22+jqZxdxPurVLgJkWTSQP
         neXMdI7CeJoenVb9SdJ1ycOQdwE3rbpqBBNfE+UP9T12SS/xd3hKHpDQm4mt1phUlvXR
         Jkcsk0jg8NsRPGPr3oQDXcbE7FNHJDjCwFYPvTtcoqyUHGHbXqNe7Npr0XN42U0aWc63
         b8pXxa0dXMUvuUoUG0WNHi5UH3y79GDHkDce96kkU9R37/OKSx6tMSKMLAgovB17Pt8o
         Gfww==
X-Gm-Message-State: AB4q+uGEGrLeFnw5sSoxAnFhVnMIBqZOcsmRqxG+KMI/nKPbnRAS5y90
	U0j0/1XSPTqfc8ZQCH3ncPp8Cmnjs/sd5021UKZfrp7Gx7YZ8QQCENGivNxLhuvE
X-Gm-Gg: AZFdTZd6yfdhUBEsZKGOiHansJ2bUyb9Ezy5byhrKfooR+ZY3OcUaiGRXcHzkzpwUKN
	mv+Jqp5zYW3rrxbItY95cgIasoM6KIlJzqzLKZg39sBDBvWK9ADPn3/zUkeg+kvJ8Xuv/RQjt33
	+6NGpD2wmR49PNj91RHkcdzMvKy1trPn/HhX2pDDjMOCH7LOxFP8VPTg+7uXOYhVadzoV685Are
	KggnF6cJMQ/M1xI+14bqAqsAYZBuBdpzgbcEhCAgT083YXfq/N1ee9aVkt3+6aj4gSSoR8S+due
	Uq1Rrkh03ZJJdKLBaPewNQFKCf3NiCs6p1zmwKGUS3hiPeWyTqRFzoWVczGHNaa0eYJSY4DC6nB
	PzFuaeyFUCEha+BjfPvoOHpHVTIjCBxEi2QtqK8jM2SYL2IhCwwsR0On3HuQr2dntzx81T+YUvI
	6KMB7jdi5+hnlYZVFTVZKvnTVe6/SQVpA8K3Cf0bB2WJf2Hx4gceMzD6v19cUdX58asKolVrkzm
	gQITmQOMhv8aYsTzxN9qqMd2xhoMbbu6AoFoa/+foGAipHN+k4tzjh4novP/lh1EegEO8aLxjTj
	0LoVVyffAo3M5XXIWTU45HYpgzrhaVtrF7hjC1As0iPcI4SZ/MOObz+vNfLTRPuJjE+zIAd5+HW
	vDjJobNejWn6VBBs0wCGDNd1LfdFeiB8Sou2rR5gFi6ZgFWthBn4Ijyc7nZa10C0PO/jFgMdhdh
	p1AjQkRsebHMjN+V/EmpryeGhZgk0GrQ8Wli25t0ti
X-Received: by 2002:a05:7300:104:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38752154100mr8705940eec.16.1796593614160;
        Sun, 06 Dec 2026 13:46:54 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm35597431eec.8.2026.12.06.13.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:46:53 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH] pinctrl: spear: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:46:46 -0800
Message-ID: <20261206214649.216303-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_134656_974814_B21A1503 
X-CRM114-Status: UNSURE (   9.07  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/spear/pinctrl-plgpio.c    | 5 +----
 drivers/pinctrl/spear/pinctrl-spear.c     | 5 +----
 drivers/pinctrl/spear/pinctrl-spear.h     | 5 +----
 drivers/pinctrl/spear/pinctrl-spear1310.c | 5 +----
 drivers/pinctrl/spear/pinctrl-spear1340.c | 5 +----
 drivers/pinctrl/spear/pinctrl-spear300.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear310.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear320.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear3xx.c  | 5 +----
 drivers/pinctrl/spear/pinctrl-spear3xx.h  | 5 +----
 10 files changed, 10 insertions(+), 40 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
index b5fc76e114be..a83e2afc5702 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * SPEAr platform PLGPIO driver
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <viresh.kumar@linaro.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear.c b/drivers/pinctrl/spear/pinctrl-spear.c
index b1c3080de75f..6a7eed65c49e 100644
--- a/drivers/pinctrl/spear/pinctrl-spear.c
+++ b/drivers/pinctrl/spear/pinctrl-spear.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr pinmux
  *
@@ -7,10 +8,6 @@
  * Inspired from:
  * - U300 Pinctl drivers
  * - Tegra Pinctl drivers
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear.h b/drivers/pinctrl/spear/pinctrl-spear.h
index 63a0b5ea56ef..51aa11965981 100644
--- a/drivers/pinctrl/spear/pinctrl-spear.h
+++ b/drivers/pinctrl/spear/pinctrl-spear.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Driver header file for the ST Microelectronics SPEAr pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINMUX_SPEAR_H__
diff --git a/drivers/pinctrl/spear/pinctrl-spear1310.c b/drivers/pinctrl/spear/pinctrl-spear1310.c
index 4885648050bf..161c12aecc95 100644
--- a/drivers/pinctrl/spear/pinctrl-spear1310.c
+++ b/drivers/pinctrl/spear/pinctrl-spear1310.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr1310 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear1340.c b/drivers/pinctrl/spear/pinctrl-spear1340.c
index f6b681cfe9e8..246a467696aa 100644
--- a/drivers/pinctrl/spear/pinctrl-spear1340.c
+++ b/drivers/pinctrl/spear/pinctrl-spear1340.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr1340 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear300.c b/drivers/pinctrl/spear/pinctrl-spear300.c
index 4391185d1e46..8288bad1f3dd 100644
--- a/drivers/pinctrl/spear/pinctrl-spear300.c
+++ b/drivers/pinctrl/spear/pinctrl-spear300.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr300 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear310.c b/drivers/pinctrl/spear/pinctrl-spear310.c
index 6418bb666bfb..8d119e9f4c78 100644
--- a/drivers/pinctrl/spear/pinctrl-spear310.c
+++ b/drivers/pinctrl/spear/pinctrl-spear310.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr310 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear320.c b/drivers/pinctrl/spear/pinctrl-spear320.c
index 73a208977600..f9f592fc4ab3 100644
--- a/drivers/pinctrl/spear/pinctrl-spear320.c
+++ b/drivers/pinctrl/spear/pinctrl-spear320.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr320 pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear3xx.c b/drivers/pinctrl/spear/pinctrl-spear3xx.c
index d3119aafe709..29bdca528056 100644
--- a/drivers/pinctrl/spear/pinctrl-spear3xx.c
+++ b/drivers/pinctrl/spear/pinctrl-spear3xx.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the ST Microelectronics SPEAr3xx pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/pinctrl/pinctrl.h>
diff --git a/drivers/pinctrl/spear/pinctrl-spear3xx.h b/drivers/pinctrl/spear/pinctrl-spear3xx.h
index ce19dcf8f08b..c4437a7ed6a4 100644
--- a/drivers/pinctrl/spear/pinctrl-spear3xx.h
+++ b/drivers/pinctrl/spear/pinctrl-spear3xx.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Header file for the ST Microelectronics SPEAr3xx pinmux
  *
  * Copyright (C) 2012 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef __PINMUX_SPEAR3XX_H__
-- 
2.43.0


