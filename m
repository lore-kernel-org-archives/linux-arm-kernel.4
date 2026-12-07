Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB46606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JbptgHHr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQsLsbxZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=; b=JbptgHHrYCFjDy2UMjcgJV/vvX
	CQiN/o87xKFG2or86VxtfMk0tRbONgHFFwufMP5FdCwapn9va7Gpj7FBh3mFeI03PSma9g1AORh0h
	cjxiayoOylxjlYg07rTqyzzvwwYOhTzPdbUkjQCHh/3T09aMSfneWGi9rAkIXPrEgfPOLihe+vrnW
	KVDbs/zfSoeUBmuV6n3KPRvyPnGiyWKrkNz4XxCgLgLcnZCLfoxXZQy7WCHzOOdxC+FOX6wP9zy99
	f0+TaIyD0yZJrdZZ9SbUUMi1+NQ93TD58FjnXN96ZCwunCUMNZHTeKjIqQy5VLhPiU2KXncxS4Sxl
	4ikJw5IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPIt-00000004WxT-0WrK;
	Mon, 07 Dec 2026 03:22:15 +0000
Received: from mail-dy2-x09.google.com ([2607:f8b0:4864:36::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPIn-00000004Wwn-27MN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:22:13 +0000
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-387362aa672so1179175eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613726; x=1797218526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
        b=sQsLsbxZRbSVhdzHBXF51LDyshGvYDUfObD3AcBBg/LGgWMoAyPVKilboORLyto/nb
         1epKR5KcseyeXKP225cVrRD6NOwfxim7KvssLXIEVPL2fbnDbga0CJZIlzTO159kFmSy
         Kfnc6YlQ4oznukN3PIyw5MeapWR4Qy8MGRtK6QpN2N39SaSARIRjG1lQHnF72ONBxfiS
         H2YxhHmhcrKmOYK1SjhysJRUEUdURkNMdOdkytpOzalPfiPhJHXAPjZoVDVdS1RsW+dS
         rXk0mlWJBreUsROsi4zJU0OsRxjlODVcG2iGBIZpfmRuR3spaHwzAvz1bTHEdNjcunvD
         jgJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613726; x=1797218526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKIVRfKaCw8GBmWk1yJ8vM1b3ZMMNDWff8OTfZc6X8=;
        b=CPMBLzluUKoNBfUiG9EMi92poudpfdR4YV7AszYvsvBjynUPCjhNgFY8B5IDnn4d9j
         8m9wjJqOnLuQ4Lm/TIDX0kVkyj+yxVCrmXYRZg9uYPEEgJ17E6Oc8H4098GC9qR7PihP
         FjR/jxr04ewOYFwr8YIRvih5dhadg9qoGmsSNEf6/fVg9jQMY4dL14OP9ADzTOP/18me
         3qU0pah2FYMqUcnXgQ61D+SI0oz8epZfX0LUl9VD8qiBb8ZLtK5HFBbTeul3kCyvBPTj
         XWuiD9is0ZEnM8z3uLS8XrH7ZuG1CN/b5GuOIC+/3PwkmA92S+VijlpcGNpz30s+Zyn9
         z1kg==
X-Forwarded-Encrypted: i=1; AL+hErHf1+L6fJFsR7ZAFJtPGILX7+A/8qB/AmYaRe7AMfpatpwTMR4sQlvsrR1Qf7OKF0ZqST9jF71Vc3d1BCfRpgYh@lists.infradead.org
X-Gm-Message-State: AB4q+uGsA0RNiava5rhghPOK7H2shEf1fNHBKVIAihD4MT21zWZk1KWn
	kczGWM1ZRzDCVLw6jWoYPOF+l8nymjc1kSE7WjlqY7nuWa9d32wu9kmC
X-Gm-Gg: AZFdTZdQ7hQOlsJulcJDn1dnHJPV9nq1SIe0j+UF9y+kHE4I4mQ7Bu5PrwCCm46/hWZ
	lChIAtnAl3R30fcGNGvUwDy4Ns0oZp2wZGIpZVeg8DDKhEVRY3gb62AoU9XdoWEB46tWU7z1uNZ
	6Ku3vp8qEFTHi11kCjx7rW8OSP3XO6L5Ct1aCGGKdHc+Qtzoq8Enoq+czpxcMNT18s9iIQRFu6z
	HccsrVA6q09JcVa2Vrr0/0OfkzIX6qSgR1BZr7EAVpnZ7CtDDx8YddetqJTZsqbkwjSJGFWbHkH
	kU0ghrd7YiEOB5tHEaKZp2qWhYsjzeFrbcHsIgc3CLMqcKyI1zlgZyYNPBncubjcTzlYf/kSd3k
	LqpwMVl6HZazh4/dQJcq1KHNEzNweXD1nD/GuRMbdnxCJ3uT7gW5cXLYP2Qorqebq3cHRefaNhv
	gpQbjbNv/4DpSQWTZpr/5DeSBxPV5CgZS/ib62n/NzsbxwQ5dpx/g4ECBmvVGC4BvdbH3RGB0Wq
	70BjijnJoynFzwdvqXzYsnGpSRfFQDje5XSJyOuww8B6emt5mVP9HbvY4FmpLxQpzzgfVxMHYUa
	n1MLuePzdqgRhanHfu/bjf9DIS4WipZMWLr2fzW/PK1YmqPFSa7j6QJel8rEbX8qs7G3HfoNu4C
	8QvCmNDwLY8vQsypbdyDXHVqbqILkAu86uge3nFUfEuZ9vRXIf2aND6V4GaZ0+xnFPdfI0XFGsa
	HJgA0N6Jf6ZdobhKj4RLY=
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9782520eec.3.1796613725838;
        Sun, 06 Dec 2026 19:22:05 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36690959eec.27.2026.12.06.19.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:22:05 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Robert Richter <rric@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	George Cherian <gcherian@marvell.com>,
	Peter Rosin <peda@lysator.liu.se>
Subject: [PATCH] i2c: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:21:54 -0800
Message-ID: <20261207032157.15535-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_192209_621047_DC8A470E 
X-CRM114-Status: GOOD (  14.95  )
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

Many files in drivers/i2c contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/i2c/busses/i2c-mv64xxx.c         | 7 +++----
 drivers/i2c/busses/i2c-octeon-core.c     | 5 +----
 drivers/i2c/busses/i2c-octeon-platdrv.c  | 5 +----
 drivers/i2c/busses/i2c-pnx.c             | 6 ++----
 drivers/i2c/busses/i2c-sun6i-p2wi.c      | 7 ++-----
 drivers/i2c/busses/i2c-thunderx-pcidrv.c | 5 +----
 drivers/i2c/busses/i2c-xlp9xx.c          | 5 +----
 drivers/i2c/i2c-mux.c                    | 5 +----
 drivers/i2c/muxes/i2c-mux-pca9541.c      | 5 +----
 9 files changed, 13 insertions(+), 37 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mv64xxx.c b/drivers/i2c/busses/i2c-mv64xxx.c
index 06780dc1f1a4..1e1c575db0fe 100644
--- a/drivers/i2c/busses/i2c-mv64xxx.c
+++ b/drivers/i2c/busses/i2c-mv64xxx.c
@@ -1,14 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the i2c controller on the Marvell line of host bridges
  * (e.g, gt642[46]0, mv643[46]0, mv644[46]0, and Orion SoC family).
  *
  * Author: Mark A. Greer <mgreer@mvista.com>
  *
- * 2005 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2005 (c) MontaVista, Software, Inc.
  */
+
 #include <linux/kernel.h>
 #include <linux/slab.h>
 #include <linux/module.h>
diff --git a/drivers/i2c/busses/i2c-octeon-core.c b/drivers/i2c/busses/i2c-octeon-core.c
index 93a49e4637ec..d18af59d6706 100644
--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * (C) Copyright 2009-2010
  * Nokia Siemens Networks, michael.lawnick.ext@nsn.com
@@ -6,10 +7,6 @@
  *
  * This file contains the shared part of the driver for the i2c adapter in
  * Cavium Networks' OCTEON processors and ThunderX SOCs.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/delay.h>
diff --git a/drivers/i2c/busses/i2c-octeon-platdrv.c b/drivers/i2c/busses/i2c-octeon-platdrv.c
index 6c9e108cefc3..dae40462fe5c 100644
--- a/drivers/i2c/busses/i2c-octeon-platdrv.c
+++ b/drivers/i2c/busses/i2c-octeon-platdrv.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * (C) Copyright 2009-2010
  * Nokia Siemens Networks, michael.lawnick.ext@nsn.com
@@ -5,10 +6,6 @@
  * Portions Copyright (C) 2010 - 2016 Cavium, Inc.
  *
  * This is a driver for the i2c adapter in Cavium Networks' OCTEON processors.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/atomic.h>
diff --git a/drivers/i2c/busses/i2c-pnx.c b/drivers/i2c/busses/i2c-pnx.c
index 9df76f4b15b7..06473b09d3a8 100644
--- a/drivers/i2c/busses/i2c-pnx.c
+++ b/drivers/i2c/busses/i2c-pnx.c
@@ -1,13 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Provides I2C support for Philips PNX010x/PNX4008 boards.
  *
  * Authors: Dennis Kovalev <dkovalev@ru.mvista.com>
  *	    Vitaly Wool <vwool@ru.mvista.com>
  *
- * 2004-2006 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2004-2006 (c) MontaVista Software, Inc.
  */
 
 #include <linux/module.h>
diff --git a/drivers/i2c/busses/i2c-sun6i-p2wi.c b/drivers/i2c/busses/i2c-sun6i-p2wi.c
index cf150dc77267..41cf1f1fba95 100644
--- a/drivers/i2c/busses/i2c-sun6i-p2wi.c
+++ b/drivers/i2c/busses/i2c-sun6i-p2wi.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * P2WI (Push-Pull Two Wire Interface) bus driver.
  *
  * Author: Boris BREZILLON <boris.brezillon@free-electrons.com>
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * The P2WI controller looks like an SMBus controller which only supports byte
  * data transfers. But, it differs from standard SMBus protocol on several
  * aspects:
@@ -19,8 +16,8 @@
  * This means this bus cannot be used to interface with standard SMBus
  * devices (the only known device to support this interface is the AXP221
  * PMIC).
- *
  */
+
 #include <linux/clk.h>
 #include <linux/i2c.h>
 #include <linux/io.h>
diff --git a/drivers/i2c/busses/i2c-thunderx-pcidrv.c b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
index d58c97caf6b6..a48da58cdbec 100644
--- a/drivers/i2c/busses/i2c-thunderx-pcidrv.c
+++ b/drivers/i2c/busses/i2c-thunderx-pcidrv.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Cavium ThunderX i2c driver.
  *
  * Copyright (C) 2015,2016 Cavium Inc.
  * Authors: Fred Martin <fmartin@caviumnetworks.com>
  *	    Jan Glauber <jglauber@cavium.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/busses/i2c-xlp9xx.c b/drivers/i2c/busses/i2c-xlp9xx.c
index ce253a41752d..a586ca09aa3a 100644
--- a/drivers/i2c/busses/i2c-xlp9xx.c
+++ b/drivers/i2c/busses/i2c-xlp9xx.c
@@ -1,9 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Copyright (c) 2003-2015 Broadcom Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/i2c-mux.c b/drivers/i2c/i2c-mux.c
index 53428098ddc7..68d996e28174 100644
--- a/drivers/i2c/i2c-mux.c
+++ b/drivers/i2c/i2c-mux.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Multiplexed I2C bus driver.
  *
@@ -13,10 +14,6 @@
  *	i2c-virt.c from Kumar Gala <galak@kernel.crashing.org>
  *	i2c-virtual.c from Ken Harrenstien, Copyright (c) 2004 Google, Inc.
  *	i2c-virtual.c from Brian Kuschak <bkuschak@yahoo.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/acpi.h>
diff --git a/drivers/i2c/muxes/i2c-mux-pca9541.c b/drivers/i2c/muxes/i2c-mux-pca9541.c
index 9a59129bc50f..e4246dc80853 100644
--- a/drivers/i2c/muxes/i2c-mux-pca9541.c
+++ b/drivers/i2c/muxes/i2c-mux-pca9541.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * I2C multiplexer driver for PCA9541 bus master selector
  *
@@ -10,10 +11,6 @@
  *
  *  Copyright (c) 2008-2009 Rodolfo Giometti <giometti@linux.it>
  *  Copyright (c) 2008-2009 Eurotech S.p.A. <info@eurotech.it>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/bitops.h>
-- 
2.43.0


