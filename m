Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330DB606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQkbJaLL;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SzEEBrC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ttfeuRUXT1SGo2ezO9Z+4lm5Vpb69FqizA1HKMs02qI=; b=oQkbJaLLBsV6+5c0ouGKdJysQ8
	1+ZBRAqSw5Puu61Sm9//BWJx0JSLCwv+6lJCCaY3c5B0GzU0uMZdZIkurBCpSMW6lD19TYpnhZ71D
	lBaPGzhJOsArW3pWUja6Ak5zUsNOA4VUY2NyjSTVOhbImiGUJmAOLuZkW6byFGlfKGNl0fc4jRSFm
	CibFarRWPGPeNG5nuis8fFer0+njCr0oZk5Ftod0VG4igbh4X1TY/CEXDZAjdHkcnKQ24oxJOhHUl
	XPLquktfcT5v12LbMupnlTKffm6lRNiUJjMRTsDlvmdUB9qzuC99cDQm5IiitsKP8lcLPmp8Y7c5j
	JXbG/AOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Qp-00000006gYh-2pdc;
	Mon, 14 Dec 2026 08:29:15 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Qj-00000006gTA-3o3s
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:29:11 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d383f94;
	Mon, 14 Dec 2026 16:29:06 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Lukasz Luba <lukasz.luba@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] memory: exynos5422-dmc: set up devfreq before requesting IRQs
Date: Mon, 14 Dec 2026 16:29:06 +0800
Message-ID: <20261214082906.2496971-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273ab77a103a1kunm92d7e29719022c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTUIfVk0YGBlKS0MZThpDSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SzEEBrC0fAzqVIV8DejznhriUpm6N3B2/FQ91Hvs/DsmX+Ja09tCpYGnBaQ030bklaOW7W8wrkm+8/bJGzVoVHgP3CPca98QpAfL5S/jPCrONGlV3E1F/VjPuIhZFyGcWFQnwzqmKMgjdkdO+8/dsXyDHPKglk/gSKOvS1O1xNE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ttfeuRUXT1SGo2ezO9Z+4lm5Vpb69FqizA1HKMs02qI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002910_148744_5DF91470 
X-CRM114-Status: GOOD (  12.87  )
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

In the interrupt mode enabled by the irqmode module parameter,
exynos5_dmc_probe() registers dmc_irq_thread() with
devm_request_threaded_irq() before devm_devfreq_add_device() assigns
dmc->df, and probe neither masks DREX_INTENC_PPC nor clears
DREX_FLAG_PPC first.  A DREX interrupt left pending by the bootloader
or a kexec boot wakes the thread, which takes &dmc->df->lock on a
NULL pointer and crashes.

Register the IRQs after the devfreq device has been set up.

Fixes: bbf918863e18 ("memory: samsung: exynos5422-dmc: Add support for interrupt from performance counters")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on x86_64 (v7.3 tree with PM_DEVFREQ enabled, gcc 11.4)
in default and W=1 configurations; the patched object builds without
warnings, and the patch applies cleanly to v7.4-rc6 (292ac9b693fa).
Runtime testing on Exynos5422 hardware was not possible.  checkpatch
--strict is clean.

 drivers/memory/samsung/exynos5422-dmc.c | 34 +++++++++++++------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/memory/samsung/exynos5422-dmc.c b/drivers/memory/samsung/exynos5422-dmc.c
index 788d49c688b1..4f6b74aa9636 100644
--- a/drivers/memory/samsung/exynos5422-dmc.c
+++ b/drivers/memory/samsung/exynos5422-dmc.c
@@ -1471,22 +1471,6 @@ static int exynos5_dmc_probe(struct platform_device *pdev)
 	irq[0] = platform_get_irq_byname(pdev, "drex_0");
 	irq[1] = platform_get_irq_byname(pdev, "drex_1");
 	if (irq[0] > 0 && irq[1] > 0 && irqmode) {
-		ret = devm_request_threaded_irq(dev, irq[0], NULL,
-						dmc_irq_thread, IRQF_ONESHOT,
-						dev_name(dev), dmc);
-		if (ret) {
-			dev_err(dev, "couldn't grab IRQ\n");
-			goto remove_clocks;
-		}
-
-		ret = devm_request_threaded_irq(dev, irq[1], NULL,
-						dmc_irq_thread, IRQF_ONESHOT,
-						dev_name(dev), dmc);
-		if (ret) {
-			dev_err(dev, "couldn't grab IRQ\n");
-			goto remove_clocks;
-		}
-
 		/*
 		 * Setup default thresholds for the devfreq governor.
 		 * The values are chosen based on experiments.
@@ -1523,6 +1507,24 @@ static int exynos5_dmc_probe(struct platform_device *pdev)
 		goto err_devfreq_add;
 	}
 
+	if (dmc->in_irq_mode) {
+		ret = devm_request_threaded_irq(dev, irq[0], NULL,
+						dmc_irq_thread, IRQF_ONESHOT,
+						dev_name(dev), dmc);
+		if (ret) {
+			dev_err(dev, "couldn't grab IRQ\n");
+			goto err_devfreq_add;
+		}
+
+		ret = devm_request_threaded_irq(dev, irq[1], NULL,
+						dmc_irq_thread, IRQF_ONESHOT,
+						dev_name(dev), dmc);
+		if (ret) {
+			dev_err(dev, "couldn't grab IRQ\n");
+			goto err_devfreq_add;
+		}
+	}
+
 	if (dmc->in_irq_mode)
 		exynos5_dmc_start_perf_events(dmc, PERF_COUNTER_START_VALUE);
 
-- 
2.43.0


