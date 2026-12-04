Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1354606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQr7G8wP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiBrdwit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=; b=vQr7G8wPUo/daa
	Lifkt6uGaPkxDrpMy5316BO+88uxwoPJeXpa4UAhvmfU5911pVYPjgjE4Pl18BTZKCZeqbvstsUH+
	Zbxjaccpf/sygvYUMusVCihszjQuVQG7XBHVYGoU8vt2JUSuvoAJP17cmf1mvheh9g0R0YaSlVgEf
	bgu5QOufQAtimrOIDrLLxcCgDGu0sapfoQzBaRc2HVJixeUx/Sqazblq+1uTnpxZcoIuh/oTNp3Ed
	5pza6ZZSRmHj4as76JZ1FYQc/5rZSzyNOFKex+7ka/i6waoQPpU1KGY5a94/By/nm05qjDhKgoLiz
	hvOElvBqsJRoI/UfWQxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8d-0000000HSRd-4ARB;
	Fri, 04 Dec 2026 10:03:35 +0000
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8U-0000000HSMM-2ium
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:03:32 +0000
Received: by mail-oi1-x231.google.com with SMTP id 5614622812f47-57e49de1d8bso412261b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378605; x=1796983405; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=EiBrdwitOIb/JEWGP5i8cyrQeF9wbysj7Jhp3+wlO4SdM0sbXrOFHLuVEqiTJEz7pd
         +vV3/O5YMF7xnOlPT9OMvV4yVq2fxPqQXdGcdn8WED8WMAwhopJcOY99+xb6xPID4Xf1
         FN3uaO3GmWApQw1DNRDzh8y+Fzxw9pa8g9BcCk00Jm+IPD0L0svPQQ9MOHMSMRf8eD/w
         +Zv9uOP1hFOFb5flSHaHyrL5JyupsBLPLYjS9AJrSPV3wO2ymPyrlKZTb2NJ1VxVFCm1
         NaNwgbnFXPCsRHb+eM82LJRjl7SO9jpEjKWsX/DaiV+MTgkCxM7malEBrcXh+34ja3cG
         Wqag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378605; x=1796983405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=Xh3WfnPklvCxVlT21WgXUDs2hvNMIrhCRm4b0lrOTwWiaS8XH4SoLTdqYXuuvOaiFe
         jaEAwqPkgf1mhg3X71VGoUnCZASbz4hqNkfANJ8+AaAC8CmnvC0ZD0uCF5n89RxTNB+P
         2ev5PlrDSMA2YTWoEyZUDAW3AWamqIb4zpfaLchkgdXH8ypo6E/MPhMbV3GvCe+1x6kE
         NpN7d9eCIFsakRa1B0jh1b+GbPll+2GmloZZ6cvInVK0ceSuPd06xCmwTa1e1Tm7HQWz
         0zqudIIWySzuM8SI0/zk6Z+u3mHoDrTvl7eH3TnJrJkP5RLLPKBIU9R1V3pGlho4hkje
         1aTw==
X-Forwarded-Encrypted: i=1; AL+hErGBgZpLhQdtsLIitVmnPa+4/u81Xy3opJYr51j0LUKtwtXn/qIZtuLmlu2aN0vMNBUE9hDdNYLXfZw7EE8nXC2d@lists.infradead.org
X-Gm-Message-State: APuU4Z/FLC+8rOLBy6PgPwN5GjuW91M4vQJIMkJYC694SIdJAC/gCQiI
	HBzfUimst1r+AlVz5nLmutPT+452yi6iq4KvygDU5JsgKWhXiX8G2b2P
X-Gm-Gg: AZFdTZeRLg6NCzYoB7Fze297xenC06fUYOHjZ2Pz+6wCmigSV/52q4GQy0U6hhCuovt
	nlEP2n8W6kUJOvDWrSNc9+9ncpcGIgqOMgLIcuM/LOYvdvvUjYPRtzLX4qZKw7i1l80JHTpOB1+
	dOQt7j/sYvb25BEmuIyKl5r13clzF2zh/qIpNarCwMWNYxLU+czONismC73KZTnkLjIPppZLC+X
	rr7Nrn7/z9v4CpJa9ffJO3FsbJqU5tL6zCfn47N6yy7OrEsOBlNGndglGus42GfJdjdVgEMpgt+
	lnUpepMrh2abUb1o7orsIVKCqwh4ISkpOaitLinxDGPCKzw5zyN0+o9NaULpTOvLUh+tdr20v0m
	I/qZ4c2zNO7waxWONEi6KDgCB5o0sYSLBuAl5uHL99uJJ4kwyTMuIQ7snK484+PzawRBGyEdoLq
	r6fUO6riRfR2NhQkjAJ2glJvpJnnfRaMWnD8mfwMQahykQ4Q7dL/+ZFxb745s/OOmt8zhPI2AF4
	vLPfvWwe3j40vNUB9FC0/B6RD2AIUVrU1I+fedBzGmBSvWkRMi4hMPajXWjL1mmGj/Z49icJE1D
	Y7/G/amaOwp7FagPH8yH4yDqi4xPmXy4CkaJjT4Mww4TdIjh+uBauNPSrTdxCQu8U2dzAiUfyi+
	UU4zkF3Rxh8PrnWkasJWtmaVf2ZY9y98j71Ag5RSsMjxikY4YJJx9xU/yoD4CiREj+Kk4oZD/aZ
	hpmQ9bdbx/BZqjq/pnmDW95lUF7UpDbCZoSPqbSL0QaU4zT53JU5Ob1qU=
X-Received: by 2002:a05:6808:4481:b0:572:8f69:6b0b with SMTP id 5614622812f47-57f206020a4mr1321728b6e.25.1796378605313;
        Fri, 04 Dec 2026 02:03:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:12 -0700
Subject: [PATCH v14 3/8] serial: 8250_omap: serialize RX DMA completion and
 flushing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-3-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_020328_782122_A17B8282 
X-CRM114-Status: GOOD (  13.71  )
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

Moving RX DMA locking out of __dma_rx_do_complete() left the DMA
completion callback calling it without rx_dma_lock. Shutdown and runtime
suspend flush RX under rx_dma_lock but without the port lock, allowing
these paths to overlap the callback's buffer accounting and flip-buffer
insertion. RX submission and UART interrupt handling also require the
port lock.

Take rx_dma_lock inside the port lock in the completion callback. Hold
the port lock around the shutdown and runtime-suspend flushes, matching
the existing interrupt-path lock order. Assert both locks in the common
completion helper and the port lock at the flush entry point.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index d18dca27a4c2..5e8a5aafdb6d 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +900,7 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
+/* Context: port lock and priv->rx_dma_lock held. */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +913,9 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+	lockdep_assert_held_once(&priv->rx_dma_lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -977,7 +982,8 @@ static void __dma_rx_complete(void *param)
 	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
 		return;
 
-	__dma_rx_do_complete(p);
+	scoped_guard(spinlock, &priv->rx_dma_lock)
+		__dma_rx_do_complete(p);
 	if (priv->throttled)
 		return;
 
@@ -995,6 +1001,8 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	unsigned long		flags;
 	int ret;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	spin_lock_irqsave(&priv->rx_dma_lock, flags);
 
 	if (!dma->rx_running) {
@@ -1811,8 +1819,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (up && up->dma && up->dma->rxchan) {
+		guard(uart_port_lock_irqsave)(&up->port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0


