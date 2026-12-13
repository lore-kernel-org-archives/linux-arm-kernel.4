Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB542606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 08:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJmFrE7c;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NTeghKcg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yN+26uDX+CxtEPOfEqq+NG7ifeJKmLcOMrPDa5sQJKc=; b=mJmFrE7c6B22rCIPPRnKCXRpdy
	NtgsanOb9a1IkmGYVMJMZWy8tjFHNOGlLLafRhzJAsrCAJoqGWDPkjvAxW3ekK9x+Yc+fDPYVZjv9
	Bw7VfiLyS7lkYqr7igFezK5Z7noMtwvjAUJaIf3r3OKcgEjT8sEYJN5PoElMWXxNJAgHJixGKfsas
	3zIdte/mgFAVB2jgSc4aDiR4MeK8EBtwPHudlx84btInFtYLjcDABs4daRBW2tMLg6q3i8LHBRtXM
	QihnMdcV8WtYIfkCdtY8lxmA97bSHQSkaJncxV4/Hd5GItH3aQlllFRxiXdkhyKDbiJfRklGy432c
	RtIAHz4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcepj-00000004846-1O3r;
	Sun, 13 Dec 2026 08:21:27 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcepd-0000000483l-3G7V
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 08:21:25 +0000
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b84214d;
	Sun, 13 Dec 2026 16:21:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:17 +0800
Subject: [PATCH v2] serial: xilinx_uartps: register clk notifier after port
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAHxVHmsC/zXMQQqDMBCF4avIrJvgJBpbV71HcaFmrEMhSmJEE
 e/eVOjyfzy+AwJ5pgB1doCnlQNPLoW6ZdCPrXuTYJsaVK4MKlSiQ7yLVQkskTqqyD5sDuk9exp
 4u6RXk3rksEx+v+AVf+vfQCxKXWiJRlcGjUCxx9YNcWN6hiXK+RMl2Sh7B815nl/7uv5lowAAA
 A==
To: gregkh@linuxfoundation.org, jirislaby@kernel.org, michal.simek@amd.com, 
 linux-serial@vger.kernel.org
Cc: kees+treewide@kernel.org, andriy.shevchenko@linux.intel.com, 
 soren.brinkmann@xilinx.com, jakub.turek@elsta.tech, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7defb603a1kunm7d519f5314afba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHh1LVk5JTxhPSkJNSRhLSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NTeghKcgSM95vnljtT5KG8nF5isGfq6f95epdWIQve2B9FQYwEl2VtakIn4U3/NQF4TfkpdY/o1+ZNDF0YIY53IvN1rI2VI68OsKT5mfd9WKWugBrbr08zK3q1DqvX6tdAROuCyUm9SBQA0T06M6AtXXCEJhFUZuppt/6XfdNnc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yN+26uDX+CxtEPOfEqq+NG7ifeJKmLcOMrPDa5sQJKc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_002122_822301_FE72EEF7 
X-CRM114-Status: GOOD (  10.93  )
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

clk_notifier_register() can run the rate-change callback before
cdns_uart->port is assigned, so a clock change in that window
dereferences NULL in cdns_uart_clk_notifier_cb().  Register the notifier
after the port is set up.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Register the clock notifier only after the uart_port is set up.
---
 drivers/tty/serial/xilinx_uartps.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..420d784edb58 100644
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
+				  &cdns_uart_data->clk_rate_change_nb))
+		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
+#endif
+
 #ifdef CONFIG_SERIAL_XILINX_PS_UART_CONSOLE
 	/* This is not port which is used for console that's why clean it up */
 	if (console_port == port &&
@@ -1844,11 +1845,6 @@ static int cdns_uart_probe(struct platform_device *pdev)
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

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b118-v2-151ebe7ed9d0

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>


