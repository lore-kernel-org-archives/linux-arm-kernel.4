Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA485606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OmYTwH/w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arxhQcfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=; b=OmYTwH/wDsYtDo
	cnYNhBa2BCY9fpgYSxmIYSt4DDy1F/Y3AAZGzCArY5arc2yXr8NDQeZGeF86XYl5HfZL3JHwVaDOX
	Kb5H/3Wqa6jiAGSgqWyVNuSwAE/JWkgPBw+mOfVo7Ehh6ckj2TWZegATJlffmhQ20Y+jfx8IOiAVH
	Gx8q75IJHKLuB6/gOliy0JjYS2qukMCLEU4dj8br7avmj86btvV3ms0LBaiptOtDO3+BRIjVmETfc
	H0liQkuzylpdU53tpmAYvM1qBsEmMgdxJmlNkLUmimE0L6pPbb1gPNrEoBD7kWld4WTEyh3rD4pmB
	Ft2Nz2K5XXBqHDXKUshg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbX-00000007GYY-090A;
	Mon, 07 Dec 2026 20:46:35 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbN-00000007GTa-1i7j
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:46:28 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-703be215729so1619903eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676384; x=1797281184; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=arxhQcfWCwAgqwQsEi+yET6/tGe6Rw6SJNtIZGBdgu+KLsabv8FL0B3orfpejyrjLO
         3C/24a9qJLpWEDJmQ/GaRlxcCi1/8472MxIXHFunvNrpi2+hXKFbnUJAcslF1sGqNvPo
         ECx+rpQBSRiSjndO4XNvosIM0b1lS9iBMHG/b7uv3ZtrBpZrLMhr3v14gy3KUzheAMMv
         Svg0SJAyAQDP3NcNklUPIuh2dy7p4tkVyD+nqjK5ntIWjwSUtLWOcDeFlRrtUYlaapcW
         ZD2f5o41AyeQ+anrvj6ezxTlJljtbI9zS3vRnUOzkk2BQmFWLCqhhIRsj2ZGfu1A0X+0
         2o+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676384; x=1797281184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=uzQ/YF94e3UHqG6WBJk5yFPIjODV6Wa+tPqXgDGgXYU7i9Y3utJdmJnTRioBd8IOcS
         XqWw6Rq+P5KvV80n9/uFS1hdj4b92ItDjSkAmP+SiRSAxXg+IhSnm3tLpFaSFr7cuows
         nLiN1vivNSPwPN3OuJfTiXFzLVlFNWzoLi06cmPPr23ioKfqv7xS+8GHpp3a32Xa4RCz
         44ovPms35z+m1IiCTLcRK6dWAXysJkhDrNxaG5r3Awj+Amlz/If97+B9fHYfWzshJZfE
         sJ5KJ2SNUWZBwiKVFGxbXJ17bFwCKVguBKtt5k/5KQXZwJ08H5BxTxbzkXBtFmLue0g9
         Yh4Q==
X-Forwarded-Encrypted: i=1; AL+hErEsqtAH6+raDAycopucKWuggbrTwAKCMtQHqSFjLK/r4R5BZZX7kRWeqf2B/xjtBS+1AN038gbEuIKlySPio1Jk@lists.infradead.org
X-Gm-Message-State: APuU4Z+Y7n5DURq2SORtyMnXhSeAAgWY7y2I14hMAXCxBjWrvgQe6RTX
	6GDKNH+j2za+8SjBrMk0qkd4+CHAPghzFli0o1SSqyCJZ8u7pEcZAkBY
X-Gm-Gg: AZFdTZfZsYLnQd/aomDtY4AKyAqJapsCvB41nixBKf7Ium1PSCZElGYzWpLmsT/soG2
	YAZVtLroujG2PrKuyTO8KJxaeG2Jxr7bX+2mx6SxdphVqFE9JqeuOsN+2uBWGf+/dbUCNjGV8PW
	fhMBQq2NDYlE8rL7ectIYBg3ZHwJ2oDrVpsQVCLd7Ggw3+E7NT/Vst95nFF+YkTl3XN7iTd7G1T
	RwRQj5gUY6PSdn1uSzaNfEqMRgAY83K50RS0XLFNFsIsjO7n5TSv1sUy1pOD+Zj/P7idKZx1QaF
	N6TYeq39Ny2VzTuYCYBbpHCI5WIfgi8pYGZvvZDKOUBKLY4kKxuCqPPhE6oVPf8Xvv7fVhsa+0b
	yx2Hzv+qfpf08QvY8J3LqM54g4htJZPZXhzGhjqzUnnYOGe34K9ya4dfiKVeYdMbNx0NCi5odCG
	giJ/ul8ZYdzOHP0cgku2BQQw3rDrhZHpRYkQMRhUu32OSGZcFRxV8zYY7ubf78H3KXnsQxFrXmJ
	sBTwx9QBl0q9zsHBRRFLevIMtYoNGU6bJbRLADAFVRetLzBUiBK1UDpLzzDeG04HZt0NfHqfShv
	SbVL1s+z1YF268zxsVaeo1JOQZfrO2b03ugqDH0DY4E1Dhrpy7IFCeKZ2yYEfa7Rw5n+0rmLyji
	CR9GrwPPmbxlzz8/85AHsN8xJlsXSCWFjRm/TjG4Bffu5yZ8NwnGHnNcVVhwGrevMySVN2S/ASN
	5E75UQ08zRu2cUJpq4y0MNoo6tgSV5g0W6sI14QrTX8U2Ml7k3AhcgRMc=
X-Received: by 2002:a05:6820:c751:b0:71b:7d6f:d400 with SMTP id 006d021491bc7-71bf2038cd2mr6061039eaf.22.1796676384293;
        Mon, 07 Dec 2026 12:46:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:12 -0700
Subject: [PATCH v15 3/8] serial: 8250_omap: serialize RX DMA completion and
 flushing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-3-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_124627_245098_04934A84 
X-CRM114-Status: GOOD (  19.61  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
busy, leave the hardware active and let autosuspend retry.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 53 +++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f89eaf9962e5..cb4b95bf7113 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -147,7 +147,6 @@ struct omap8250_priv {
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -771,8 +770,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +899,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +911,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -992,15 +994,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1009,16 +1008,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1030,8 +1026,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1044,16 +1038,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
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
@@ -1073,9 +1065,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1535,7 +1525,6 @@ static int omap8250_probe(struct platform_device *pdev)
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
 
-	spin_lock_init(&priv->rx_dma_lock);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1795,13 +1784,20 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		pm_runtime_mark_last_busy(dev);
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
@@ -1811,8 +1807,13 @@ static int omap8250_runtime_suspend(struct device *dev)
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


