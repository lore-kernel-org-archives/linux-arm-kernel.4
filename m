Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C8F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VaAnKmPg;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vwd6SoOb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=muKW0NqtL81JwdXtzbB4wX0tH0zC1xHnD+EA4NOpb34=; b=VaAnKmPgehtKlO6YRZ0+5CGsIy
	Wh27RyKtjIuvd5n0JPaX7b+pg/DJYYa+zoWMD9ecEJ5gNO06Iwq3jJ6ppa23CKEOpFvTjQvRLDN+p
	gNGKWRp7dz9dQ/u2ACsr5VRJUUIgT4fwPYLcvx1tBP5OLn0TM+jGDvm61ikwa6szAk3lXLGwb7jUr
	GpkeJuKMao0jg5KfChX9i5VvgGO4ygb7B8QJFTe0CFPN4TUQxZu5ZyS3GIUz/ehzf2bEHXpK9zDVG
	KEU/A0JMMFWVamcJqXtthgY1O4WmmuLxG9NkBkaDy6d3R2+cHyoARDtF05zdRSYzkNFU1j7TAvC4U
	LIRUfXgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSd-00000002mCb-1lIM;
	Sat, 12 Dec 2026 09:32:11 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSa-00000002mB9-0rQh;
	Sat, 12 Dec 2026 09:32:09 +0000
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9c273;
	Sat, 12 Dec 2026 17:32:04 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mmc: meson-mx-sdhc: disable the IRQ before disabling the clocks
Date: Sat, 12 Dec 2026 17:32:03 +0800
Message-Id: <20261212093203.2754918-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2699864ec03a1kunm2aff96c41113ae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk9IVh9PSx5PHx9OTRhNSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Vwd6SoObtOE54kGci7QHjldkTIDj5MkWCzj0Pz90w4Oj9aqOfotpwnlpZFStGCQYycptURXhDDi3vD6mlQtwmijBApYf2q756s23oCBWfVIl/DlKiDXXkn6xT7m2MjFDyYFiylVrsfpCGawq9CfZAEj2cZuMatZ6KymrI780SeM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=muKW0NqtL81JwdXtzbB4wX0tH0zC1xHnD+EA4NOpb34=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_013208_504787_A202B9EF 
X-CRM114-Status: GOOD (  18.12  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_mx_sdhc_remove() turns the controller clock off and returns before the
interrupt handler can no longer run.  The IRQ is requested with
devm_request_threaded_irq() in meson_mx_sdhc_probe(), so it is released by
devres_release_all() only after .remove() has returned.  Between
clk_disable_unprepare(host->pclk) and that later free_irq() the handler stays
installed, and nothing waits for a handler that is already running on another
CPU.  An interrupt that arrives in this window, or a handler that was already
entered, runs meson_mx_sdhc_irq(), which reads the controller registers ICTL
and ISTA with regmap_read() while the module clock is off.  The comment above
clk_prepare_enable(host->pclk) in probe says that accessing any register
requires the module clock to be enabled, so these are register accesses to a
clock-gated block.

We observed this on 7.4-rc6 in QEMU with a stub platform device that provides
a fake MMIO window, clocks and an IRQ; the driver module was unmodified.  A
kprobe on meson_mx_sdhc_irq shows the handler entering 209-214 ms after
clk_disable_unprepare(host->pclk), with the IRQ action still installed (the
devres IRQ has not been freed yet).  In that run the register read returns all
ones, the handler takes the RXFIFO_FULL/TXFIFO_EMPTY branch, and dereferences
the command pointer at meson_mx_sdhc_irq+0xc7 (cmd->error = -EIO with
cmd == NULL); the report is below.  The all-ones value is how the stub models
the gated bus - the register access that happens after the clock was disabled
is the defect this change prevents.

Stop the interrupt before the clocks are turned off: in
meson_mx_sdhc_remove(), after mmc_remove_host() has returned and before
meson_mx_sdhc_disable_clks() and clk_disable_unprepare(host->pclk),
disable the IRQ returned by platform_get_irq().  The handler stays
registered with devm_request_threaded_irq(), so devres_release_all()
still releases it after remove() returns; disable_irq() keeps
meson_mx_sdhc_irq() from being invoked while the clocks are turned off
and waits for both the hardirq and the threaded handler to finish.  The
disable is deliberately after mmc_remove_host(): that function may
issue commands and wait for their completion, which needs the
interrupt, so the IRQ has to stay enabled while the host is removed.
The clocks are still on during mmc_remove_host(), so the handler can
run safely until then.  No handler is running when the clock is
disabled and no later interrupt can enter it, and no explicit free_irq()
is needed.


Fixes: 8f4ab5abbbb6 ("mmc: meson-mx-sdhc: Use devm_mmc_alloc_host() helper")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y and CONFIG_DEBUG_OBJECTS=y. With the unmodified module
the handler was entered 209-214 ms after the module clock was disabled in 3
of 3 runs. With disable_irq() after mmc_remove_host() and before the clocks
are disabled the handler is never entered; no crash
report appears in 1 of 1 run, although the fake interrupt is still
delivered inside the same teardown window (it is discarded because the IRQ
is disabled). A reproducer is available privately on request.


[   12.189964] BUG: KASAN: null-ptr-deref in meson_mx_sdhc_irq+0xc7/0x1a0 [meson_mx_sdhc]
[   12.189989] Write of size 4 at addr 0000000000000020 by task reproducer/84
[   12.190144]  meson_mx_sdhc_irq+0xc7/0x1a0 [meson_mx_sdhc]
[   12.190238]  __handle_irq_event_percpu+0x110/0x430
[   12.190496] BUG: kernel NULL pointer dereference, address: 0000000000000020
[   12.245725] RIP: 0010:meson_mx_sdhc_irq+0xc7/0x1a0 [meson_mx_sdhc]

 drivers/mmc/host/meson-mx-sdhc-mmc.c |    5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea712..68a0cc924 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -853,9 +853,14 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 static void meson_mx_sdhc_remove(struct platform_device *pdev)
 {
 	struct meson_mx_sdhc_host *host = platform_get_drvdata(pdev);
+	int irq;
 
 	mmc_remove_host(host->mmc);
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
+
 	meson_mx_sdhc_disable_clks(host->mmc);
 
 	clk_disable_unprepare(host->pclk);
-- 
2.34.1

