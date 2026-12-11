Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hexRYJyA;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cw4DIGES
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DeKceXHvrGSxbr2wRMcrTherJEazyJWz+jwDs9T5+Ec=; b=hexRYJyArUjCVAYYfZkjRQBKOI
	qj82mAqHrT/EbPe5is45TiRAQxVhekL6uOyLzCoFcSmaOEorMdDfBDIBiwn26weC7NHO/y7riYwG4
	8uxx1zOOPgEzA+ZCLiAWTzh+7VA0kfwi6P44M8IC1ZQ3H/jftr5WcNOhl+F1PIrncJuO49DJtU1Cw
	wiEHTNgsLvRPpH1wkO2bEgreP6wVKaeYsoIFqu+RHE8ElA9yfuARg6AdxlygZcTl2SSnCWuZglJP9
	NfVfNOsp/0oj4f/ugxAhq6cl/xeU5tpnt/hKAsKhlXV6Y9jBFTydM1NJMN+TlmjRAzUKWh84eCjo0
	mhZja5/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc20S-000000013NI-2ROJ;
	Fri, 11 Dec 2026 14:53:56 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc20P-000000013Lr-0f4p
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:53:55 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709e95942;
	Fri, 11 Dec 2026 22:53:45 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	michal.simek@amd.com,
	linux-serial@vger.kernel.org
Cc: kees+treewide@kernel.org,
	andriy.shevchenko@linux.intel.com,
	soren.brinkmann@xilinx.com,
	jakub.turek@elsta.tech,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] serial: xilinx_uartps: register clk notifier after port setup
Date: Fri, 11 Dec 2026 22:53:42 +0800
Message-ID: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa265988c0703a1kunm3cb1f7b0e2b12
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUtDVktKHRgfHktKQ0tMHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=cw4DIGESMhJC2zn4vB3qRdiGgwuO3S0FkWQ5oJDQSqGxn6pEP7X1f5Y6y8PfWo341Yahd71MHGfy6qHfx66/khVUxIZ9lf7y/Yyuq6F3ZoGdzU0CsVk/IMhHQujsuGPHxLrmXAS0zRXDiswPNKztc2Dw+BuQh+VkfkumiVl6DjQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=DeKceXHvrGSxbr2wRMcrTherJEazyJWz+jwDs9T5+Ec=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_065353_916932_1AB5BEA7 
X-CRM114-Status: GOOD (  17.01  )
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

cdns_uart_probe() publishes the clock rate-change callback before the
port pointer it uses exists: clk_notifier_register() is called at
drivers/tty/serial/xilinx_uartps.c:1754, while
	cdns_uart_data->port = port;
only happens at :1784 (master 07aa4b02beee).  The callback resolves the
driver data with to_cdns_uart(nb) and dereferences the port at once, so
a rate change on uartclk delivered in that window runs with
cdns_uart->port == NULL.

cdns_uart_clk_notifier_cb() reads port->suspended before it handles the
event; that load faults as a NULL pointer dereference at offset 0x1c4
(offsetof(struct uart_port, suspended)) and kills the task running the
notifier chain.

Observed on a v7.4-rc6 test kernel with KASAN, with the driver bound to a
stub clock whose rate is changed in that window:

 BUG: KASAN: null-ptr-deref in cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
 Read of size 1 at addr 00000000000001c4 by task repro/83
 CPU: 1 UID: 0 PID: 83 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
 Call Trace:
  <TASK>
  cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
  notifier_call_chain+0x5d/0x1e0
  __clk_notify+0xe4/0x140
  clk_propagate_rate_change+0xf9/0x110
  clk_set_rate+0x48/0xa0
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000001c4
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Move the clk_notifier_register() call after uart_add_one_port() has
succeeded, so the callback cannot run before cdns_uart->port is set.
The registration only warns and continues on failure, so no later
failure path needs to unregister; the err_out_clk_notifier label and
its clk_notifier_unregister() are removed, and the two failure exits
that previously jumped there now go straight to err_out_clk_disable.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.4-rc6 kernel with KASAN and lockdep
(CONFIG_COMMON_CLK=y), with the xilinx_uartps module built from the
unmodified source bound to a stub clock and platform device from a
test module; a kretprobe test module holds the probe thread after
clk_notifier_register() and the stub module's thread calls
clk_set_rate() on the stub clock inside that window: the NULL
dereference in cdns_uart_clk_notifier_cb() reproduced in 3/3 runs;
with this patch applied, no NULL dereference in 1/1 run (that run
still hits a separate bug introduced by the same commit, a division
by zero in cdns_uart_calc_baud_divs() with cdns_uart->baud == 0,
left for a separate fix).  checkpatch --strict: no errors or
warnings, one CHECK on the alignment of the moved block, left
unchanged.  The patch applies to master 07aa4b02beee.

A reproducer is available privately on request.

 drivers/tty/serial/xilinx_uartps.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..02fcce551f72 100644
--- a/drivers/tty/serial/xilinx_uartps.c
+++ b/drivers/tty/serial/xilinx_uartps.c
@@ -1748,13 +1748,6 @@ static int cdns_uart_probe(struct platform_device *pdev)
 		goto err_out_clk_disable;
 	}
 
-#ifdef CONFIG_COMMON_CLK
-	cdns_uart_data->clk_rate_change_nb.notifier_call =
-			cdns_uart_clk_notifier_cb;
-	if (clk_notifier_register(cdns_uart_data->uartclk,
-				&cdns_uart_data->clk_rate_change_nb))
-		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
-#endif
 
 	/* At this point, we've got an empty uart_port struct, initialize it */
 	spin_lock_init(&port->lock);
@@ -1786,14 +1779,14 @@ static int cdns_uart_probe(struct platform_device *pdev)
 
 	rc = uart_get_rs485_mode(port);
 	if (rc)
-		goto err_out_clk_notifier;
+		goto err_out_clk_disable;
 
 	cdns_uart_data->gpiod_rts = devm_gpiod_get_optional(&pdev->dev, "rts",
 							    GPIOD_OUT_LOW);
 	if (IS_ERR(cdns_uart_data->gpiod_rts)) {
 		rc = PTR_ERR(cdns_uart_data->gpiod_rts);
 		dev_err(port->dev, "xuartps: devm_gpiod_get_optional failed\n");
-		goto err_out_clk_notifier;
+		goto err_out_clk_disable;
 	}
 
 	pm_runtime_use_autosuspend(&pdev->dev);
@@ -1824,6 +1817,14 @@ static int cdns_uart_probe(struct platform_device *pdev)
 		goto err_out_pm_disable;
 	}
 
+#ifdef CONFIG_COMMON_CLK
+	cdns_uart_data->clk_rate_change_nb.notifier_call =
+			cdns_uart_clk_notifier_cb;
+	if (clk_notifier_register(cdns_uart_data->uartclk,
+				&cdns_uart_data->clk_rate_change_nb))
+		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
+#endif
+
 #ifdef CONFIG_SERIAL_XILINX_PS_UART_CONSOLE
 	/* This is not port which is used for console that's why clean it up */
 	if (console_port == port &&
@@ -1844,11 +1845,6 @@ err_out_pm_disable:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
-err_out_clk_notifier:
-#ifdef CONFIG_COMMON_CLK
-	clk_notifier_unregister(cdns_uart_data->uartclk,
-			&cdns_uart_data->clk_rate_change_nb);
-#endif
 err_out_clk_disable:
 	clk_disable_unprepare(cdns_uart_data->uartclk);
 err_out_clk_dis_pclk:
-- 
2.43.0


