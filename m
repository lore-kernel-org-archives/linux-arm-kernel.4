Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D13606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q9288rK6;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GBSK1TvG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jsEwM+E2B/zWKjlD3FajHh4ugyo8AIBeui1gKe8a0OQ=; b=q9288rK6IyOJthDjiHLCY/HeaN
	ot9PWJq3JGZxvPaqjFpr0MoZzMZ7pe2Lt89f36FxEmHvBGwAKBNG5X/9Degxh3Et5nsqVsrLSPgHX
	eSrQPSFuGzUk90xo2MAV9bWbh6Bf91WZmzOLW/dkEn2WoeaGvmvg0RDdrT1fTgUSqHlim42HIcYBw
	VpwQAaiSBfckw8GGinucbq7V/qNnl4RtobEMy9lXFLcDtbzQAlD5W4TQxnsLRiFYv7otuuSYKVEl5
	UZHGUcJtO3myYkYAtP5IIcAiiHhherZwqJuido8sFDLmRadCaKgp2oaPP3AMQT3ZYpuGgthD6tFsr
	A0Ud2Sjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5RN-0000000EUWs-150S;
	Thu, 03 Dec 2026 11:57:33 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5RJ-0000000EUSc-1G5n;
	Thu, 03 Dec 2026 11:57:32 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe4159;
	Thu, 3 Dec 2026 19:57:16 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ulfh@kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com
Cc: jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	zhoubinbin@loongson.cn,
	carlo@endlessm.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH] mmc: meson-mx-sdio: Fix potential host use-after-free during teardown
Date: Thu,  3 Dec 2026 19:57:15 +0800
Message-ID: <20261203115715.2319149-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23bc415c803a1kunmdf26fb5b5cf739
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk8eVhpLQx9JTU5KSUxNQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GBSK1TvGjFbvdGfe9CWfdbZ5STgzQG3mModOXiYJevfkPadA8UkE/KxUw5I+Ol2CBXclFS2e4Ytr/S5Dn+Y//1ggYTensuA0cbAA0Tq0b3kJXrIWjNtgtymlb3yIMZecLx52HPcqQsLW5Eal1WVCFOI/Fvkmgd7I19NH+ZR8azY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=jsEwM+E2B/zWKjlD3FajHh4ugyo8AIBeui1gKe8a0OQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035729_736971_E138BC4E 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MMC host is managed by the slot device, but its IRQ is managed by
the controller. Destroying the slot can therefore free the host while
the IRQ still uses it. Removal also reads host->cfg_div_clk afterwards.

Release the IRQ before destroying the slot on removal and probe failure.
Stop requests before draining the timer, and disable the divider clock
while the host is still alive.

Fixes: baa74c214427 ("mmc: meson-mx-sdio: Use devm_mmc_alloc_host() helper")
Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mmc/host/meson-mx-sdio.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..6969fb93d792 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -679,6 +679,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		goto error_unregister_slot_pdev;
 	}
 
+	host->irq = irq;
 	ret = devm_request_threaded_irq(host->controller_dev, irq,
 					meson_mx_mmc_irq,
 					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
@@ -690,20 +691,20 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	if (IS_ERR(core_clk)) {
 		ret = dev_err_probe(host->controller_dev, PTR_ERR(core_clk),
 				    "Failed to get and enable 'core' clock\n");
-		goto error_unregister_slot_pdev;
+		goto error_free_irq;
 	}
 
 	host->cfg_div_clk = meson_mx_mmc_register_clk(&pdev->dev, base);
 	if (IS_ERR(host->cfg_div_clk)) {
 		ret = PTR_ERR(host->cfg_div_clk);
-		goto error_unregister_slot_pdev;
+		goto error_free_irq;
 	}
 
 	ret = clk_prepare_enable(host->cfg_div_clk);
 	if (ret) {
 		dev_err_probe(host->controller_dev, ret,
 			      "Failed to enable MMC (cfg div) clock\n");
-		goto error_unregister_slot_pdev;
+		goto error_free_irq;
 	}
 
 	conf = 0;
@@ -722,7 +723,12 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	return 0;
 
 error_disable_div_clk:
+	devm_free_irq(host->controller_dev, irq, host);
+	timer_shutdown_sync(&host->cmd_timeout);
 	clk_disable_unprepare(host->cfg_div_clk);
+	goto error_unregister_slot_pdev;
+error_free_irq:
+	devm_free_irq(host->controller_dev, irq, host);
 error_unregister_slot_pdev:
 	of_platform_device_destroy(&slot_pdev->dev, NULL);
 	return ret;
@@ -733,13 +739,12 @@ static void meson_mx_mmc_remove(struct platform_device *pdev)
 	struct meson_mx_mmc_host *host = platform_get_drvdata(pdev);
 	struct device *slot_dev = mmc_dev(host->mmc);
 
-	timer_delete_sync(&host->cmd_timeout);
-
 	mmc_remove_host(host->mmc);
+	devm_free_irq(host->controller_dev, host->irq, host);
+	timer_shutdown_sync(&host->cmd_timeout);
+	clk_disable_unprepare(host->cfg_div_clk);
 
 	of_platform_device_destroy(slot_dev, NULL);
-
-	clk_disable_unprepare(host->cfg_div_clk);
 }
 
 static const struct of_device_id meson_mx_mmc_of_match[] = {

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0


