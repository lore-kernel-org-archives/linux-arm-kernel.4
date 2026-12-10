Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F84D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBXofuTn;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=t0oUOFnN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RsYMItJDGjrHVpsBae+2Bkubif+cifo7tAY0X9KJLzg=; b=RBXofuTnTN1w3W
	Elkkvg/Y9Gid87muWryhHUjFFzGV/cGdY6SrSnWkeTA019TCYS0OH7MWeVv5FnJr8staX4y3E1ypD
	8S98RCbZfxj0zsWEnhYZOOZIzDLsN4rhSA8DyAW8awcnb6MaKYW+EbMGdgVEpuuE6uPr5CTbcZmq4
	kuFzn6F4kKrI+CVzyCyWR+V+Zq7CqRd5LLZBnOZsv7m6b2UC441opNSVVwWwY0Z5ZKF2SFH3cV2YL
	kp8oIArR9Wg27TZ6Gx8LiaBQR8dHmnLtUxIdaCN7E9syQufcPDsIUugwHmgyymCWFsdxptu80tbmq
	mniMQh5VIFhr8tRgQEjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZtC-0000000EEs4-3rnx;
	Thu, 10 Dec 2026 08:52:34 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZtA-0000000EEq2-0Trm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:52:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=RsYMItJDGjrHVpsBae+2Bkubif+cifo7tAY0X9KJLzg=; b=t0oUOFnN0hjft+EzSrk3FIwgJp
	gbqUOi2HGOhIpZFJYKGsmfA6jEqnsoHaB10uef/VKQMmTBzZU1puFWFRYoraYGPjmJUB4zH5IK1M5
	EBb8gXUOV7nGtcMFJk5CfcspmnDA53dxp4uPFU6xuSxXuYGStCSu4FHZ9wBX3dMoUDNClXdwxsuPE
	uvX8UCIj6zCu56WA8G2/+FtpnmmOCdIWV4FNyOCLRuw2edt+G933GlbJucOetBMUMhgReYmoOpXyG
	u/olkPiy35sGcxY4ZxeLFT891xYpcW8A/LYVePx5I+MwGgSBRBMPB0w/4c8xP276bG6tR2ccgLBWC
	i539dxMg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZt2-000Pp3-0L;
	Thu, 10 Dec 2026 08:52:24 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
Date: Thu, 10 Dec 2026 16:51:55 +0800
Message-ID: <20261210085155.7-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210085155.7-1-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005232_158186_735B6839 
X-CRM114-Status: GOOD (  23.86  )
X-Spam-Score: -4.4 (----)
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

The block sits at 0x1f006000.  Writing 1 to the kick register loads the
counter and starts the countdown; a zero timeout disarms it.  The current
count cannot be read back, so the driver caches the timeout it programmed
and a ping simply loads the counter again.

The node is already in the SoC devicetree that is under review.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/watchdog/Kconfig     |  12 +++
 drivers/watchdog/Makefile    |   1 +
 drivers/watchdog/mstar_wdt.c | 156 +++++++++++++++++++++++++++++++++++
 3 files changed, 169 insertions(+)
 create mode 100644 drivers/watchdog/mstar_wdt.c

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 9123f72b2fae..f871ba3aa7cb 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2328,6 +2328,18 @@ config PCIPCWATCHDOG
 
 	  Most people will say N.
 
+config MSTAR_M7642_WDT
+	tristate "MStar M7642 watchdog"
+	depends on ARCH_MSTAR || COMPILE_TEST
+	select WATCHDOG_CORE
+	help
+	  Watchdog timer built into the MStar M7642 (MediaTek MT9652) TV SoC.
+	  It is clocked from the 12 MHz crystal and can only be kicked or
+	  programmed; the current count cannot be read back.
+
+	  To compile this driver as a module, choose M here: the module will be
+	  called mstar_wdt.
+
 config WDTPCI
 	tristate "ICS PCI-WDT500/501 Watchdog timer"
 	depends on PCI && HAS_IOPORT
diff --git a/drivers/watchdog/Makefile b/drivers/watchdog/Makefile
index 9ac406677aba..eae24b1d8ab7 100644
--- a/drivers/watchdog/Makefile
+++ b/drivers/watchdog/Makefile
@@ -244,3 +244,4 @@ obj-$(CONFIG_MENZ069_WATCHDOG) += menz69_wdt.o
 obj-$(CONFIG_RAVE_SP_WATCHDOG) += rave-sp-wdt.o
 obj-$(CONFIG_STPMIC1_WATCHDOG) += stpmic1_wdt.o
 obj-$(CONFIG_SL28CPLD_WATCHDOG) += sl28cpld_wdt.o
+obj-$(CONFIG_MSTAR_M7642_WDT)	+= mstar_wdt.o
diff --git a/drivers/watchdog/mstar_wdt.c b/drivers/watchdog/mstar_wdt.c
new file mode 100644
index 000000000000..369f594ffc04
--- /dev/null
+++ b/drivers/watchdog/mstar_wdt.c
@@ -0,0 +1,156 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MStar M7642 / MediaTek MT9652 watchdog.
+ *
+ * The block sits at 0x1f006000 and is driven by the 12 MHz crystal:
+ *
+ *	0x00	byte, write 1 to load the counter
+ *	0x10	u16, timeout in ticks, low half
+ *	0x14	u16, timeout in ticks, high half
+ *
+ * There is no register that reads the remaining count back, so the driver
+ * caches the timeout it programmed.  Loading the counter also starts the
+ * countdown, so a "ping" simply loads it again.
+ *
+ * Writing a zero timeout disables it: the block treats itself as stopped while
+ * both timeout halves are zero.
+ */
+
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/watchdog.h>
+
+#define MSTAR_WDT_KICK		0x00
+#define MSTAR_WDT_TIMEOUT_LO	0x10
+#define MSTAR_WDT_TIMEOUT_HI	0x14
+
+/* The counter runs off the 12 MHz crystal. */
+#define MSTAR_WDT_TICKS_PER_MS	12000u
+#define MSTAR_WDT_MAX_MS	(U32_MAX / MSTAR_WDT_TICKS_PER_MS)
+
+struct mstar_wdt {
+	void __iomem		*base;
+	struct watchdog_device	wdd;
+};
+
+static inline void mstar_wdt_write_ticks(struct mstar_wdt *wdt, u32 ticks)
+{
+	writew(ticks & 0xffff, wdt->base + MSTAR_WDT_TIMEOUT_LO);
+	writew(ticks >> 16, wdt->base + MSTAR_WDT_TIMEOUT_HI);
+}
+
+static int mstar_wdt_start(struct watchdog_device *wdd)
+{
+	struct mstar_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	mstar_wdt_write_ticks(wdt, wdd->timeout * MSTAR_WDT_TICKS_PER_MS);
+	writeb(1, wdt->base + MSTAR_WDT_KICK);
+
+	return 0;
+}
+
+static int mstar_wdt_stop(struct watchdog_device *wdd)
+{
+	struct mstar_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	mstar_wdt_write_ticks(wdt, 0);
+
+	return 0;
+}
+
+static int mstar_wdt_ping(struct watchdog_device *wdd)
+{
+	struct mstar_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	writeb(1, wdt->base + MSTAR_WDT_KICK);
+
+	return 0;
+}
+
+static int mstar_wdt_set_timeout(struct watchdog_device *wdd,
+				 unsigned int timeout)
+{
+	struct mstar_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	wdd->timeout = timeout;
+
+	/*
+	 * Only reprogram while the watchdog is running: writing a timeout to a
+	 * stopped watchdog would start it.
+	 */
+	if (watchdog_active(wdd))
+		mstar_wdt_write_ticks(wdt, timeout * MSTAR_WDT_TICKS_PER_MS);
+
+	return 0;
+}
+
+static bool nowayout = WATCHDOG_NOWAYOUT;
+module_param(nowayout, bool, 0);
+MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (default="
+		 __MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
+
+static const struct watchdog_info mstar_wdt_info = {
+	.options	= WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING |
+			  WDIOF_MAGICCLOSE,
+	.identity	= "MStar M7642 watchdog",
+};
+
+static const struct watchdog_ops mstar_wdt_ops = {
+	.owner		= THIS_MODULE,
+	.start		= mstar_wdt_start,
+	.stop		= mstar_wdt_stop,
+	.ping		= mstar_wdt_ping,
+	.set_timeout	= mstar_wdt_set_timeout,
+};
+
+static int mstar_wdt_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct watchdog_device *wdd;
+	struct mstar_wdt *wdt;
+
+	wdt = devm_kzalloc(dev, sizeof(*wdt), GFP_KERNEL);
+	if (!wdt)
+		return -ENOMEM;
+
+	wdt->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(wdt->base))
+		return PTR_ERR(wdt->base);
+
+	wdd = &wdt->wdd;
+	wdd->info = &mstar_wdt_info;
+	wdd->ops = &mstar_wdt_ops;
+	wdd->parent = dev;
+	wdd->min_timeout = 1;
+	wdd->max_timeout = MSTAR_WDT_MAX_MS;
+	wdd->timeout = 10;
+	watchdog_init_timeout(wdd, 0, dev);
+	watchdog_set_nowayout(wdd, nowayout);
+
+	watchdog_set_drvdata(wdd, wdt);
+	watchdog_stop_on_reboot(wdd);
+	watchdog_stop_on_unregister(wdd);
+
+	return devm_watchdog_register_device(dev, wdd);
+}
+
+static const struct of_device_id mstar_wdt_of_match[] = {
+	{ .compatible = "mstar,m7642-wdt" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, mstar_wdt_of_match);
+
+static struct platform_driver mstar_wdt_driver = {
+	.probe	= mstar_wdt_probe,
+	.driver	= {
+		.name		= "mstar-m7642-wdt",
+		.of_match_table	= mstar_wdt_of_match,
+	},
+};
+module_platform_driver(mstar_wdt_driver);
+
+MODULE_AUTHOR("Emfox Zhou <emfox@debian.org>");
+MODULE_DESCRIPTION("MStar M7642 watchdog");
+MODULE_LICENSE("GPL");

