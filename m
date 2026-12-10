Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EA2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u3Q/BM1F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TP34IWhz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RWGXcYZmZeFBh5PKG2XzQqC9iSxY6zt0SFEZ6HtK37k=; b=u3Q/BM1F5hCTcZOya1x22G9NCT
	j3UUzK037zCGzy7t/QKD4pPqEEnvjO3gByZN9Rs5qASGP9hoxgDl9PfU6xv7mdx+u0uBmwXZNrcSX
	7wa8cMm7f5a2b2tiK59i3xOYB/SSP2VAY7fg4brKpNowSuPAORLpOMWhjvhL9H8ID5uHlbDuQKg+V
	/K3aFh1bCXPcgV80VrQMgTAt50QYWcfqypcNsPYZ6AR9D2e2KL58M70JrA3Bi/Dosts4A/LRng+gt
	r4DJmtNyd+Gld2YJFg47gDM9yQMf5Lj1h0FcXzB4JcMJcxA8x8MIjd8acY+aoltDak7Rt6L1Iac7r
	UmjQB7mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZaf-0000000E9OA-2Sii;
	Thu, 10 Dec 2026 08:33:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZaZ-0000000E9MD-3d73
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:33:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6160841E8B;
	Thu, 10 Dec 2026 08:33:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07ECB1F00A04;
	Thu, 10 Dec 2026 08:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891599;
	bh=RWGXcYZmZeFBh5PKG2XzQqC9iSxY6zt0SFEZ6HtK37k=;
	h=From:To:Cc:Subject:Date;
	b=TP34IWhzrQYirF9zSpHt0XJz4ANt9oQjVV2vHbLrl3+14PBHTifyN+RsWygKAovzy
	 IZV8Np/CsCVBwg7rjBiDShH0nTYm7ncPksmNEOhTOQ7WafYTTqQ28oIPyxsSE20Ig4
	 DG5T/QRkUlY3fkqrZkNiDc0eeIm58VLdzL7jX3PHZNMBZUr1zsrrGLmTaUdZUPLqBG
	 Bl1Qs9KpbRIQnfziS87n4U144AMbpEHA7iSpxNDhzDD0Rn+Nm+CQYiutzKEouWgRga
	 g91DRbam8KHLxobHHr7skZUTKb+A2nRK3eqOYNfZsjkuerjMGVC1WwvaZ8iJWsTisx
	 c26Sk+BfFhfdg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Olivia Mackall <olivia@selenic.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] hwrng: ixp4xx - Remove driver providing no entropy
Date: Thu, 10 Dec 2026 00:31:59 -0800
Message-ID: <20261210083159.82775-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per the "Intel IXP45X and Intel IXP46X Product Line of Network
Processors Developer's Manual"
(https://www.intel.com/content/dam/www/public/us/en/documents/manuals/ixp45x-ixp46x-developers-manual.pdf),
the IXP45x/46x RNG is a purely digital PRNG with no physical entropy
source (Sections 2.1.19 and 24.1).

It uses a 128-bit linear feedback shift register fed by a second
deterministic 42-bit shift register, described as a PN (pseudo-noise)
sequence generator with maximal period 2^42 - 1, shifting into a
16-word (64-byte) FIFO (Section 2.1.19).

On power-on reset, the FIFO pointers and all internal flip-flops outside
the FIFO are initialized, and after reset clears the unit initializes
itself and begins filling the FIFO (Section 24.4).  The hardware exposes
only a single read-only FIFO register with no control, seeding, status,
or health-check registers (Sections 24.1 and 24.2).

Consequently, as documented, it provides no true entropy at all.  After
power-on reset, it deterministically fills its 64-byte FIFO with the
same sequence on every cold boot and every chip.

Because ixp4xx_rng_ops left quality at 0, hwrng_register() defaulted it
to 1024, crediting full entropy to the kernel CSPRNG from a
deterministic PRNG.  Lowering quality is not a fix: any non-zero quality
would still allow hwrng_fillfn() to credit 256 bits of fake entropy and
prematurely initialize the CSPRNG, quality cannot be set to 0 to disable
crediting, and /dev/hwrng should not expose a deterministic PRNG.

Remove the driver, its Kconfig and Makefile entries, and its
MAINTAINERS entry.

Fixes: d7174bcb919c ("[PATCH] Add ixp4xx HW RNG driver")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 MAINTAINERS                         |  1 -
 drivers/char/hw_random/Kconfig      | 13 -----
 drivers/char/hw_random/Makefile     |  1 -
 drivers/char/hw_random/ixp4xx-rng.c | 76 -----------------------------
 4 files changed, 91 deletions(-)
 delete mode 100644 drivers/char/hw_random/ixp4xx-rng.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 69c93db734861..9f53f19e566bd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3101,7 +3101,6 @@ F:	Documentation/devicetree/bindings/timer/intel,ixp4xx-timer.yaml
 F:	arch/arm/boot/dts/intel/ixp/
 F:	arch/arm/mach-ixp4xx/
 F:	drivers/bus/intel-ixp4xx-eb.c
-F:	drivers/char/hw_random/ixp4xx-rng.c
 F:	drivers/clocksource/timer-ixp4xx.c
 F:	drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
 F:	drivers/gpio/gpio-ixp4xx.c
diff --git a/drivers/char/hw_random/Kconfig b/drivers/char/hw_random/Kconfig
index d3108991c2518..a61a227bd6dd4 100644
--- a/drivers/char/hw_random/Kconfig
+++ b/drivers/char/hw_random/Kconfig
@@ -178,19 +178,6 @@ config HW_RANDOM_VIA
 
 	  If unsure, say Y.
 
-config HW_RANDOM_IXP4XX
-	tristate "Intel IXP4xx NPU HW Pseudo-Random Number Generator support"
-	depends on ARCH_IXP4XX || COMPILE_TEST
-	default HW_RANDOM
-	help
-	  This driver provides kernel-side support for the Pseudo-Random
-	  Number Generator hardware found on the Intel IXP45x/46x NPU.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called ixp4xx-rng.
-
-	  If unsure, say Y.
-
 config HW_RANDOM_OMAP
 	tristate "OMAP Random Number Generator support"
 	depends on ARCH_OMAP16XX || ARCH_OMAP2PLUS || ARCH_MVEBU || ARCH_K3 || ARCH_RZN1 || COMPILE_TEST
diff --git a/drivers/char/hw_random/Makefile b/drivers/char/hw_random/Makefile
index 8fce2aa6cf7d0..37d48a52bf76a 100644
--- a/drivers/char/hw_random/Makefile
+++ b/drivers/char/hw_random/Makefile
@@ -16,7 +16,6 @@ obj-$(CONFIG_HW_RANDOM_N2RNG) += n2-rng.o
 n2-rng-y := n2-drv.o n2-asm.o
 obj-$(CONFIG_HW_RANDOM_VIA) += via-rng.o
 obj-$(CONFIG_HW_RANDOM_EXYNOS) += exynos-trng.o
-obj-$(CONFIG_HW_RANDOM_IXP4XX) += ixp4xx-rng.o
 obj-$(CONFIG_HW_RANDOM_OMAP) += omap-rng.o
 obj-$(CONFIG_HW_RANDOM_OMAP3_ROM) += omap3-rom-rng.o
 obj-$(CONFIG_HW_RANDOM_PASEMI) += pasemi-rng.o
diff --git a/drivers/char/hw_random/ixp4xx-rng.c b/drivers/char/hw_random/ixp4xx-rng.c
deleted file mode 100644
index 7df5e9f7519d3..0000000000000
--- a/drivers/char/hw_random/ixp4xx-rng.c
+++ /dev/null
@@ -1,76 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * drivers/char/hw_random/ixp4xx-rng.c
- *
- * RNG driver for Intel IXP4xx family of NPUs
- *
- * Author: Deepak Saxena <dsaxena@plexity.net>
- *
- * Copyright 2005 (c) MontaVista Software, Inc.
- *
- * Fixes by Michael Buesch
- */
-
-#include <linux/kernel.h>
-#include <linux/types.h>
-#include <linux/module.h>
-#include <linux/moduleparam.h>
-#include <linux/platform_device.h>
-#include <linux/init.h>
-#include <linux/bitops.h>
-#include <linux/hw_random.h>
-#include <linux/of.h>
-#include <linux/soc/ixp4xx/cpu.h>
-
-#include <asm/io.h>
-
-static int ixp4xx_rng_data_read(struct hwrng *rng, u32 *buffer)
-{
-	void __iomem * rng_base = (void __iomem *)rng->priv;
-
-	*buffer = __raw_readl(rng_base);
-
-	return 4;
-}
-
-static struct hwrng ixp4xx_rng_ops = {
-	.name		= "ixp4xx",
-	.data_read	= ixp4xx_rng_data_read,
-};
-
-static int ixp4xx_rng_probe(struct platform_device *pdev)
-{
-	void __iomem * rng_base;
-	struct device *dev = &pdev->dev;
-
-	if (!cpu_is_ixp46x()) /* includes IXP455 */
-		return -ENOSYS;
-
-	rng_base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(rng_base))
-		return PTR_ERR(rng_base);
-
-	ixp4xx_rng_ops.priv = (unsigned long)rng_base;
-	return devm_hwrng_register(dev, &ixp4xx_rng_ops);
-}
-
-static const struct of_device_id ixp4xx_rng_of_match[] = {
-	{
-		.compatible = "intel,ixp46x-rng",
-	},
-	{},
-};
-MODULE_DEVICE_TABLE(of, ixp4xx_rng_of_match);
-
-static struct platform_driver ixp4xx_rng_driver = {
-	.driver = {
-		.name = "ixp4xx-hwrandom",
-		.of_match_table = ixp4xx_rng_of_match,
-	},
-	.probe = ixp4xx_rng_probe,
-};
-module_platform_driver(ixp4xx_rng_driver);
-
-MODULE_AUTHOR("Deepak Saxena <dsaxena@plexity.net>");
-MODULE_DESCRIPTION("H/W Pseudo-Random Number Generator (RNG) driver for IXP45x/46x");
-MODULE_LICENSE("GPL");

base-commit: 4a0b86f8d3026460046cf6a2177527c85737809d
-- 
2.98.0.rc0.2.g460126620f


