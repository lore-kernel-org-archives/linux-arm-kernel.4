Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE10606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SeT1Z0uO;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=SaesU4Y+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FWgjKkes6TlVENvaptYQ3JVGIikXZSw3cd2bUSr3Ji8=; b=SeT1Z0uO7V0M3T
	OERmkbELDq1evJ2+lMX1PSrzX73rDJgM7v8pGDxo7S1FoujvnFQFesP5bp1H7mqsDJjuInzcddOB3
	6Xv3v2OGTo3WAA1CSL+OxJ/0su8ladFXzwg3G9EdnbhAazs+OgDVFOjeBH15PlJMwjeMlquAmcWNC
	hvj9iSP2/L24dhfWQn4BZfcrdisu+lJ807t1OaUmcLz0OfOTg55D26WgARNo1lA3/RzNwPWQ2kSWZ
	MS+h8sMlgJJ7r94u7DCJHNnHuZ0cOTXAxCqPeon3I/UA09wIelrAsZWYQwLLCCcVkjJYg+QFTSTyZ
	2eLJOZg6W1Ovje4Gw1Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbciC-0000000EqwQ-1dqX;
	Thu, 10 Dec 2026 11:53:24 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbci2-0000000EqpZ-3o6g
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:53:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=FWgjKkes6TlVENvaptYQ3JVGIikXZSw3cd2bUSr3Ji8=; b=SaesU4Y+3zw+3QcJcpTn5JaJNw
	gZOWRg/tMb1QFJv06QzDlsx30+il1cSJhXcmBTWs1ALzCUP32t5ij/7XqYWJuqb1mtfuhAYbtwvLV
	/v5Fflb+Xsy0Uuv7u7e/WMN5MoFVsMVhQe8WGH4NmMAHqHS0PMJ+XxriKBl+svRhcoN2LKQPyENEc
	76/oVODAQEWasmeK0JEuSD4nEkzS8jUtpKU2q8T43l1J0EqENd1i+Dpbv0TyYxd2wfcC7+etS6YU9
	lcp0rJug/UuOdcAKC9elAfvHJxpJcT4PDIKzTgivt8HzDJZSrR+IAGBLw2cBsrX9dpBUpBpz0CCfA
	gUUgHokQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbchv-000Vl0-1U;
	Thu, 10 Dec 2026 11:53:08 +0000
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
Subject: [PATCH v2 2/2] watchdog: msc313e: add support for the M7642
Date: Thu, 10 Dec 2026 19:52:36 +0800
Message-ID: <20261210115236.7-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210115236.7-1-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035314_948616_8833E43C 
X-CRM114-Status: GOOD (  18.03  )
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

The watchdog on the M7642 (MediaTek MT9652) is the same block as the one
on the MSC313e: 0x00 loads the counter, 0x10 and 0x14 are the two halves
of the timeout, both sit at +0x6000 in their SoC, and xtal_div2 on the
MSC313e works out to the same 12 MHz this one counts at.

So add the compatible rather than a second driver, and while here:

 - allow ARCH_MSTAR as well as ARCH_MSTARV7, which is 32-bit only, so the
   driver can be built for the arm64 M7642 at all;
 - add the nowayout parameter the v1 driver had, since the driver declares
   WDIOF_MAGICCLOSE and a board that wants the watchdog to actually
   protect an unattended device had no way to ask for that;
 - stop the identity and the module description naming a single SoC,
   since one driver now serves two MStar parts.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/watchdog/Kconfig       |  2 +-
 drivers/watchdog/msc313e_wdt.c | 11 +++++++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 9123f72b2fae..c56bba8d8329 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1150,7 +1150,7 @@ config VISCONTI_WATCHDOG
 
 config MSC313E_WATCHDOG
 	tristate "MStar MSC313e watchdog"
-	depends on ARCH_MSTARV7 || COMPILE_TEST
+	depends on ARCH_MSTARV7 || ARCH_MSTAR || COMPILE_TEST
 	select WATCHDOG_CORE
 	help
 	  Say Y here to include support for the Watchdog timer embedded
diff --git a/drivers/watchdog/msc313e_wdt.c b/drivers/watchdog/msc313e_wdt.c
index a88825a17034..053ba896af9f 100644
--- a/drivers/watchdog/msc313e_wdt.c
+++ b/drivers/watchdog/msc313e_wdt.c
@@ -100,8 +100,13 @@ static int msc313e_wdt_settimeout(struct watchdog_device *wdev, unsigned int new
 	return 0;
 }
 
+static bool nowayout = WATCHDOG_NOWAYOUT;
+module_param(nowayout, bool, 0);
+MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (default="
+		 __MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
+
 static const struct watchdog_info msc313e_wdt_ident = {
-	.identity = "MSC313e watchdog",
+	.identity = "MStar watchdog",
 	.options = WDIOF_MAGICCLOSE | WDIOF_KEEPALIVEPING | WDIOF_SETTIMEOUT,
 };
 
@@ -115,6 +120,7 @@ static const struct watchdog_ops msc313e_wdt_ops = {
 
 static const struct of_device_id msc313e_wdt_of_match[] = {
 	{ .compatible = "mstar,msc313e-wdt", },
+	{ .compatible = "mstar,m7642-wdt", },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, msc313e_wdt_of_match);
@@ -154,6 +160,7 @@ static int msc313e_wdt_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, priv);
 
 	watchdog_init_timeout(&priv->wdev, timeout, dev);
+	watchdog_set_nowayout(&priv->wdev, nowayout);
 	watchdog_stop_on_reboot(&priv->wdev);
 	watchdog_stop_on_unregister(&priv->wdev);
 	watchdog_stop_ping_on_suspend(&priv->wdev);
@@ -221,5 +228,5 @@ static struct platform_driver msc313e_wdt_driver = {
 module_platform_driver(msc313e_wdt_driver);
 
 MODULE_AUTHOR("Daniel Palmer <daniel@thingy.jp>");
-MODULE_DESCRIPTION("Watchdog driver for MStar MSC313e");
+MODULE_DESCRIPTION("Watchdog driver for MStar SoCs");
 MODULE_LICENSE("GPL v2");

