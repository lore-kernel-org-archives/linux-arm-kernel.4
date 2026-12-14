Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA840606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlYImig/;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HBmX13iZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xYYlrre/OOZRoj21hN9McnfZGx+LuoX9/DvfwqtbcCo=; b=SlYImig/3BkgEo
	fvBb/yvgU6B7gUUUdzS++etp2QI6fPDNnmR9JcLXkxx0WLS3jb30bpeYtasWpIQmcDh6Z5qUGZbUZ
	AzvmfknIhwC8D4U6uuUMftxhEexI9e13jfKtyfBCilB+rX5QuFeKySbflebv83DU5LarKDbS9woQM
	G2VeqzAnrfLnC4ybcau1qjVqkKMAxMnXmp3R7S2/eDXerNfx2Z39iQm48bKneeoSCsH2qwGI58Pn7
	mM+5jg/TMeBvqmR8hjy711tArto6eyhhh01wISJ/u1nTejae8RJpOWzH21wXnpogrermdC20w9s+q
	fuMuboTGeioPOTpuiF3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDNR-00000008xSv-2cng;
	Mon, 14 Dec 2026 21:14:33 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDNP-00000008xS9-1I91
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:14:32 +0000
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id B492B4C5E4F565;
	Mon, 14 Dec 2026 22:13:13 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v2 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
Date: Mon, 14 Dec 2026 22:11:59 +0100
Message-ID: <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797282794; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=xYYlrre/OOZRoj21hN9McnfZGx+LuoX9/DvfwqtbcCo=; 
	b=HBmX13iZCm/UrREuDYzNR79uIMtGvYy8xc+r1ipGBP3oT2MgboXPJ3J9zh+mSLG6IKFX/ihuGpyv
	J8G7fWBBhiTzz+3mi7rDkMfFygUenlDbHbAIRJT/4aQf8jhImbs/olqZOyR5j3ulharNrt9YbbNq+o
	CapjfNK3So79bu66BjnZ7xzUvYxohE0wXe1lpvx3nh9uU/DbvXs2s+k15FauNrB7uBC9jCPZSDfPD/
	2A0wjWCZbj0sAd+d3YDm+oyd9Afbv8Piw2HTUokMIlc0HbtTqvchwZEInZ4nuC9RRFNMCcuHhDxYbO
	qiUq5V/674HrN5ayhb8FaoyoqzVObIIg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_131431_516019_D4E8530B 
X-CRM114-Status: GOOD (  15.96  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Exynos7885 has two watchdogs, WDT_CLUSTER0 at 0x10050000 and
WDT_CLUSTER1 at 0x10060000. Both are controlled through the same PMU
registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET 0x40c,
RST_STAT 0x404), with bit 23 for cluster 0 and bit 24 for cluster 1.
Select the variant with samsung,cluster-index, as on Exynos850.

Samsung’s vendor kernel for the Galaxy Tab A 10.1 (2019) uses only the
cluster 1 watchdog, through its "samsung,exynos8-wdt" variant (mask and
reset status bit 24), and that kernel’s log on the SM-T510 shows it:

    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  ffffffff, MASK_WDT_RESET reg val: ffffffff
    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  feffffff, MASK_WDT_RESET reg val: feffffff
    s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set false done, mask = 0

The cluster 0 watchdog runs from reset (WTCON 0x8021) with its reset
masked by bit 23; clearing that bit and letting it expire resets the
SoC with RST_STAT 0x00800000.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
both watchdogs enabled and `s3c2410_wdt.tmr_atboot=1
s3c2410_wdt.tmr_margin=60`: both probe,

    s3c2410-wdt 10050000.watchdog: watchdog active, reset enabled, irq disabled
    s3c2410-wdt 10060000.watchdog: watchdog active, reset enabled, irq disabled

and DISABLE_WDT and MASK_WDT_RESET then read 0xfe7fffff. Closing one
of them without the magic character, while the other is still petted,
resets the SoC 60 s later; in the next boot, RST_STAT reads 0x00800000
for cluster 0 and 0x01000000 for cluster 1, against 0x20000000 after a
software reset.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Changes in v2:
    - Add the cluster 0 variant (PMU bit 23), selected with
      samsung,cluster-index (Sashiko).
    - Test both watchdogs on the SM-T510.
    
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the probe of the cluster 0 watchdog, the change, the commit message, the schema checks and the test runs on the SM-T510.

 drivers/watchdog/s3c2410_wdt.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index ab04ae9374d25..d40f27159c131 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -259,6 +259,26 @@ static const struct s3c2410_wdt_variant drv_data_exynos7 = {
 		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
 };
 
+static const struct s3c2410_wdt_variant drv_data_exynos7885_cl0 = {
+	.disable_reg = EXYNOS5_WDT_DISABLE_REG_OFFSET,
+	.mask_reset_reg = EXYNOS5_WDT_MASK_RESET_REG_OFFSET,
+	.mask_bit = 23,
+	.rst_stat_reg = EXYNOS5_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 23,
+	.quirks = QUIRK_HAS_WTCLRINT_REG | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
+};
+
+static const struct s3c2410_wdt_variant drv_data_exynos7885_cl1 = {
+	.disable_reg = EXYNOS5_WDT_DISABLE_REG_OFFSET,
+	.mask_reset_reg = EXYNOS5_WDT_MASK_RESET_REG_OFFSET,
+	.mask_bit = 24,
+	.rst_stat_reg = EXYNOS5_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 24,
+	.quirks = QUIRK_HAS_WTCLRINT_REG | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynos850_cl0 = {
 	.mask_reset_reg = EXYNOS850_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -420,6 +440,8 @@ static const struct of_device_id s3c2410_wdt_match[] = {
 	  .data = &drv_data_exynos5515 },
 	{ .compatible = "samsung,exynos7-wdt",
 	  .data = &drv_data_exynos7 },
+	{ .compatible = "samsung,exynos7885-wdt",
+	  .data = &drv_data_exynos7885_cl0 },
 	{ .compatible = "samsung,exynos850-wdt",
 	  .data = &drv_data_exynos850_cl0 },
 	{ .compatible = "samsung,exynos8855-wdt",
@@ -745,7 +767,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 	}
 
 	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
-	if (variant == &drv_data_exynos850_cl0 ||
+	if (variant == &drv_data_exynos7885_cl0 ||
+	    variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_exynos8855_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
@@ -763,7 +786,9 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 		case 0:
 			break;
 		case 1:
-			if (variant == &drv_data_exynos850_cl0)
+			if (variant == &drv_data_exynos7885_cl0)
+				variant = &drv_data_exynos7885_cl1;
+			else if (variant == &drv_data_exynos850_cl0)
 				variant = &drv_data_exynos850_cl1;
 			else if (variant == &drv_data_exynos8855_cl0)
 				variant = &drv_data_exynos8855_cl1;
-- 
2.54.0


