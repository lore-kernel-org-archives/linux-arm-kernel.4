Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41548606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=str5nL3o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNJ3s8mB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P55AsUWEjufmSrzBBmUWKe6kiMNN5DC2FtT3JTlpV6E=; b=str5nL3o5MoZ3m
	yR4vPuJhyd5WYLcR6q8jHcq3bRJ02/OcQcM2tqjLtsSsacrccq1peTjW2jsRLwyz8hIVcc0dsoVPm
	skxPZSpE4MRa8ZfYi+ejMHomzYDzSDrhFge9CcZU32VLrGS+RFxvtT8qa8f6HiCbxIV/XeRzuYIy8
	7HRLBfWRkpJzb5TSFpMyE46ZhwggddT/k/ZjGsWvz7pFRZrAWryiK5QIUjPjcth8KH7Zi7I2XaPLe
	5pJgEBSQjb8JV+ufUMMClfMK8ViunVb8V1Dh69XQ3F0uN0i2PAeuIkJ1/ElJDgguRDvEcFzbjW8w5
	JDgDg0cPmD1rgPlKiZBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblog-0000000GiB4-1EM0;
	Thu, 10 Dec 2026 21:36:42 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblob-0000000Gi8T-2my7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:36:38 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-71bf012f440so237944eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938597; x=1797543397; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P55AsUWEjufmSrzBBmUWKe6kiMNN5DC2FtT3JTlpV6E=;
        b=KNJ3s8mBa0Rhq1vEnKvJInPNVpJ7vOHjepwtdKI3eUa+pMKSu2GXpOWH4nEMUhcEmB
         cUhLhsB5WGxt2q5cOXxXHSzcaPJxef29jWsG2k1izw6yDeOn864LZteWFwpimSVhuzP4
         m4qd+2LXcdEJgJZQH8mtNU1Oa+DHadsqhQ6X2k9Ff49I9IDkLTd22Fosnnw/89hLYFnd
         CgTknv9N3p5o1n1sPIn3T02yhqMz1XWbRUcnXRjyOD+RsVoLn/1cJmz7PVLA0lu/b8uQ
         dAalAm6/1q7fmMgw4rFrcmfHErLEy2y3xjr1ixOr0aMD12j23zSHbD0QjDwuNvcivTeA
         IgIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938597; x=1797543397;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P55AsUWEjufmSrzBBmUWKe6kiMNN5DC2FtT3JTlpV6E=;
        b=rElulyanpc6RwEz5dSIBkFkraUTk8kT5uZxZfHP4ADHtibd41PhVy6lAWX/QdvowcD
         hTYbkNqZixo+lvD5eYXVqKH4cv2h106sqGn8BBxRB06OYapiipSA8ubdBtVgIo1CHM7R
         0I/nEZDQYH+1r1+EU5H/nRdFEsUNtx2uFJ/V0NOmap1IycD5oM8IkofxO6Tn9yIkgR+3
         z+CkESshlsIZuYwlutjgW062mzONTzBNOArSjvid1WWeSiId59Zjxg4Ah7hgQ/ufzX2q
         lTgr6H2u95pNIHtQnz9xda9WGJeglwEZY7kO/j4hmndxxBJ/ind1WesCTqWXsaMT7In5
         DPyg==
X-Forwarded-Encrypted: i=1; AL+hErHiGpecgmuAfhwBXm1MdPiJPRS8xLhWmZdmNTor3mnEc7omjaOOb57Q6X4jNWQtE5WwZSuyzwWgaluXOqJf2Ee1@lists.infradead.org
X-Gm-Message-State: APuU4Z/6N1pRilwnQYRHlbXqal2HLUegQ0jOsZq55C2gwgEPyKb2f8LF
	pmJpvPgCYvg3ZRhr4PjpJpoAOeGiK/PRyheLqmeBWJjiTkPsx0wxayqi
X-Gm-Gg: AZFdTZf/Ago1V/Ad3kjnp4SXrOxkselBhTFnf/5ANq8UDjLGHXH8EIjUAifVMi3vK2F
	+n1m/l5rx6IAI4XiegQ3iiVJpY1b0yiUYQGZepTNnlZr5Yo2lfGo/Jrs8jzSBZp+i7tkVqItqvD
	4MPsF+Ss6UQ2sMzgPkizZIYCGEftVj3lWD0tdqqP6Fg72oDxX096ofiHVao7K1f5l1Iq2DInPLv
	8utwaECh6DPIr2CbuyyWf8yaoKElBTPSO9tRbGWwNgxL2p55AzbRSQ8C3lJuwuwkiV9Ns2vnweg
	Qg20jcvIu3nymZHoOfgqDVoAPmXoVNxiVl53hDWwtVxW1rvJ1U9L1RU0eBX04fCnIJmzUQN9aDn
	v+sMrR6pM7YoyWcYgl24GAitNVm16LtjAdZdT7s/vJqAsSfviPsTVnqbvxUhDFyIPybdQhFfcet
	MT+RfIycjhABXUZAlkSAsbrRew8ePQS9QLLNR4SHUgJtWsUuInRXF5xzeI+5BjAWNCdLj/b3E7t
	Vc6ENI2H0UdJS1c5hBKmUDxJU+2L1OwqA/R/7FhRVNBEK6JAWQWJq74Nk68+tR6BZZkF/lI6vuU
	3hInatdfXc3vEFj1BeZq8tyy+3Ow94lDMMoTFd3aSmtUkwvF+2jwKWIaDmiTKKfBTr0ONIUdGjE
	ei8PeXH1eSNRhZmFJimusBGXpf+U0c9VWYckV/FbT8F5XkUsJJeiakMwf5grXH6OoD/yzCU2skm
	9foTqZrpDgffTWnKALBde7xoKzUnmPfdFdnEZTyAeqyLCWvrxlC+QfQuImr37xAC65Ahkr3YSPs
	Tpk
X-Received: by 2002:a05:6820:184c:b0:702:31a1:9049 with SMTP id 006d021491bc7-71c4cf4b865mr260478eaf.36.1796938596856;
        Thu, 10 Dec 2026 13:36:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:26 -0700
Subject: [PATCH v16 3/8] serial: 8250_omap: serialize RX DMA completion and
 flushing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-3-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_133637_727138_3AC18277 
X-CRM114-Status: GOOD (  20.55  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When shutdown or runtime suspend flushes RX concurrently with the DMA
callback, both can account the same transfer and insert its bytes into
the flip buffer. The callback holds the port lock, while the flush paths
relied on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and queue a delayed autosuspend attempt.
With a zero delay, returning -EBUSY alone does not schedule a retry.
Disable the retry work and drain it before unregistering the port.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 68 ++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 27 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f89eaf9962e5..8f328246fac3 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -146,8 +146,8 @@ struct omap8250_priv {
 	u32 calc_latency;
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
+	struct delayed_work suspend_retry_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -622,6 +622,14 @@ static void omap8250_uart_qos_work(struct work_struct *work)
 	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
 }
 
+static void omap8250_retry_autosuspend(struct work_struct *work)
+{
+	struct omap8250_priv *priv;
+
+	priv = container_of(to_delayed_work(work), struct omap8250_priv, suspend_retry_work);
+	pm_runtime_autosuspend(priv->uport->port.dev);
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
@@ -771,8 +779,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +908,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +920,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -992,15 +1003,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1009,16 +1017,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
@@ -1030,8 +1035,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1044,16 +1047,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	desc->callback = __dma_rx_complete;
@@ -1073,9 +1074,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1534,8 +1533,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1626,6 +1624,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
 	flush_work(&priv->qos_work);
@@ -1640,6 +1639,7 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct uart_8250_port *up;
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1795,13 +1795,22 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
+		if (pm_runtime_enabled(dev))
+			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work, 1);
+		return -EBUSY;
+	}
 
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
-
 		ret = omap8250_soft_reset(dev);
 		if (ret)
-			return ret;
+			goto out_unlock;
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1811,8 +1820,13 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (flush_rx)
 		omap_8250_rx_dma_flush(up);
+out_unlock:
+	if (flush_rx)
+		uart_port_unlock_irqrestore(&up->port, flags);
+	if (ret)
+		return ret;
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0


