Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABC9606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VOXUiDhD;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=eIa3SdRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rK8tGr7AzJYaFxuW5YxrS1hkWRNSWX+wGTJdp0qs1Kk=; b=VOXUiDhDOv7w9R
	oC7XzBELLlZVvQCuQjfRO/BVdG+sJ79sI1h0DxULZ8jEyYorLjDgqCGSyo1lb9Ue08qYQJ5VRmHJY
	dSJs1OeJby4QRUDm7FZmyzoqyPecLOFBd8yS+URveEG0f0tMGIhSfQzUgZEKz6HLK+0l2Moi/ekAE
	x6i7TnYR9KLYvDrWFVtLXahDD/uzlVXXnJL9nODg7KQwtLDF9uLOkby3D39HrrgRiK64xNFxQ6YY1
	KiKmy6EOzlJVJBtG+kjhIUAxvbxqhLS9PSE9uj7Kz/opHuD9tvJsD20Dkn0MQKRbX8sFmI/+p67bc
	XkwJaGiVZYeAX3palmEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXSf-000000016ST-1Jcv;
	Fri, 04 Dec 2026 17:52:45 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXQe-000000016Lq-2kqy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:52:41 +0000
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 307B34C5B82709;
	Fri, 04 Dec 2026 18:48:39 +0100 (CET)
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
Subject: [PATCH 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
Date: Fri,  4 Dec 2026 18:48:11 +0100
Message-ID: <20261204174814.453359-3-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406520; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=rK8tGr7AzJYaFxuW5YxrS1hkWRNSWX+wGTJdp0qs1Kk=; 
	b=eIa3SdReL5RomhBQ0RK/ANqYgzdTwvbTsamO+u+MxPG6NFirsUvqOaOd0Oui1QXVbh/HFC9p7Dr+
	d3yqK0nrYU/sdAWw2CV0vk3b/HkyjQqR9f6MqbKfHCUek829e9dXFRfx250D8xX7x+JGeDDbbHfoQB
	k41CcWp/iYh+fng0z/l42ZN+3VQVsb0zI32Jj92NxFO5y2wZN+BjugoFRlgS6KVhoQQt7GWJ03ZqK5
	ISApaenMs3q3NOlV+2v2Khk+NaDEi9lRB0X3765if4XeMAFykExILz7K+gGNl5TXZ4McC0rGtc31y0
	9nOKQWAw4smsZxyRmylYTdCFpGhcOLHQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095040_875311_99558920 
X-CRM114-Status: GOOD (  13.80  )
X-Spam-Note: SpamAssassin invocation failed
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The watchdog at 0x10060000 on the Exynos7885 is controlled through the
same PMU registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET
0x40c, RST_STAT 0x404), but with bit 24 instead of 23. The values come
from Samsung’s vendor kernel for the Galaxy Tab A 10.1 (2019), which
uses its "samsung,exynos8-wdt" variant for this SoC (mask and reset
status bit 24), and from that kernel’s log on the SM-T510:

    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  ffffffff, MASK_WDT_RESET reg val: ffffffff
    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  feffffff, MASK_WDT_RESET reg val: feffffff
    s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set false done, mask = 0

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
`s3c2410_wdt.tmr_atboot=1 s3c2410_wdt.tmr_margin=60`: the driver
probes, both PMU registers then read 0xfeffffff (bit 24 clear), and the
timer is petted through /dev/watchdog:

    s3c2410-wdt 10060000.watchdog: starting watchdog timer
    s3c2410-wdt 10060000.watchdog: watchdog active, reset enabled, irq disabled

After closing /dev/watchdog without the magic character ("watchdog did
not stop!"), the SoC resets 60 s later. In the next boot, RST_STAT reads
0x01000000 (bit 24), against 0x20000000 after a software reset.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.

 drivers/watchdog/s3c2410_wdt.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index ab04ae9374d25..67d4e55093b9b 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -259,6 +259,16 @@ static const struct s3c2410_wdt_variant drv_data_exynos7 = {
 		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
 };
 
+static const struct s3c2410_wdt_variant drv_data_exynos7885 = {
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
@@ -420,6 +430,8 @@ static const struct of_device_id s3c2410_wdt_match[] = {
 	  .data = &drv_data_exynos5515 },
 	{ .compatible = "samsung,exynos7-wdt",
 	  .data = &drv_data_exynos7 },
+	{ .compatible = "samsung,exynos7885-wdt",
+	  .data = &drv_data_exynos7885 },
 	{ .compatible = "samsung,exynos850-wdt",
 	  .data = &drv_data_exynos850_cl0 },
 	{ .compatible = "samsung,exynos8855-wdt",
-- 
2.54.0


