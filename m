Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BED606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w1gekNMk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZlmAl/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gBMXDtqQDko9H2UBoZT+gP5gIw/QauFHe0ABU1xPpGc=; b=w1gekNMkc7Ewm3
	+1juYJXV3GjwGlkkNa4phYQki0etmjStaaUXpvRRnLE051PdL/AKfVu1MMdWgAsSScbWNH2drKBtr
	fKLnvXAlYcZ7K3Nhbw3rt7uuki8t70eKUtOzJNe4PeSFeNZYgMPq4ZZQQJ5yRsQULwGtvJEOSa2fu
	x+CeBnhh+aafjaZCJfYJucydyCa3+/LKO8v9ZFV6spYB9QKunGnCuNAaPb+jeBYi+BbnyDaVnBQrd
	NH8WxU9W8LUxTj10vlyn+DcVqNUY68NIExpq53xVj5R3V6q8GcTUXZd3H7H8sZD4hDxBl8R5KMixN
	ByIcz7D095rpJRHiWvSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG7A-000000004Rd-38No;
	Thu, 17 Dec 2026 18:22:04 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG72-000000004Lj-07cT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:21:57 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-716b58a4365so613683eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531715; x=1798136515; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBMXDtqQDko9H2UBoZT+gP5gIw/QauFHe0ABU1xPpGc=;
        b=rTZlmAl/RJVZBZ0yruHwbbrcjZBKmnCwYRanTh2rMbzB4Yv9NLux+7vBDeL3Z87JKz
         W350i3enBVjK0YI+rDyRA4qu80ZeX9MOL0ldHc+aO5Irg7iLPGQrz7ZYTUtYKLSWv7Qp
         J0f8DRd0qTSc6oThj/jKGPblNetydwnfs/DVOsO9z0v0C0jPkx8Qy+ORJwtlkv75S7OY
         awR0LcDcqCEYcYQYSXmffWFRi4CNeWrKHe1uyqSWcjTftv0/IPpP0Eu0Xt2UxJIoLv/w
         HstEwnLZRrFIFWmDN8mTdBfR+bceKW980rONJ1KuQMDIQVz1HQUCUxYtu8nEiH1aFtrG
         DWYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531715; x=1798136515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBMXDtqQDko9H2UBoZT+gP5gIw/QauFHe0ABU1xPpGc=;
        b=PtlCC5pNx1KR0E/YX9OPLv3gSIPjBQyvYyw0kieYkhvJK0SQj8NFujZvclnyQVuv6A
         vVgFJp9/dOt5k/wroA1PDRT0Dk/w//AKtB065Nt8uVkgID4x08HupAcYKMxSkfhH4EnC
         VORJ/p5AmAE0SM0/p6BkbhZGIjvuFQXiAagfFTFIbR27Q2lTDVYFRt0Tb8vYYltOJkP+
         YpOVZgH1EtZBSmiGTOsaEG9CWVgD2HAgrxbWkpz6Gd7ydfrAPuQ9Oa63QK3nWZKuoW0t
         ipkKr8nW0G9ibDbtw+i+6qpx7N3TFZkYUDlF10y+zqsT3EliSGNvXpanm/5yLKBMM/8L
         c0Bg==
X-Forwarded-Encrypted: i=1; AL+hErE18WRGkMqwzONwkT1qQndAFYtAwsJ5ZC15ghVDgVNZ3KtIT0/smiYPp4HdkjoZvhpr5rsWe/iUX6Rka65tIehu@lists.infradead.org
X-Gm-Message-State: AB4q+uG0RHs51NXjeLgRkkGKKrXiT2Ix9k+8+TzBJ8cK3Zt8akrEjXCB
	KCAMjlucT8D2yXemV0ZgkFxUKAynerr6XONO6yGxg8jqdoAhCvjbOdAuzE2fknxOZ1w=
X-Gm-Gg: AZFdTZdJzzl1zuAMN+MONEbFLyJmfYsNcVmD+KlPzuyt/nTMVczFnfdZOy+HnhYKumJ
	D0VirzuQpUuANb5dke0l6zzLRuOQo96+cApAGKEjUajl/zPcaXsI4HxjSDve4L0WiewfqMHCLz8
	JOI/HoL6OlfWl46zvrkuxRgtg/2OItmY+NSHX/vk1/3UiidZbXjlI9IoEu8Sd4yIp+TdvGsalgJ
	gv/skrGrcgylftL/oAlPCpUo2es3WQyehGSg6HkJCanNbBQAiDIkgMJOVikiTHB25/EnS/DL2+5
	E2maFFODvaQJ/IdhEIVB7IEiwypM0r6mehsnvZCdJNEYRVMrTogjwASdcVQd2pCiPHVincJDX/k
	23FlHpxjuvVlIfZXe4pL83hvpIaxrKd2FuzG5X21lfLlcyVfXIUiBebIrSYIWZPXd8aR4NOPCmx
	CGPYt/BgNoYyoExvP4ADmQXB3gE+5pIYnS++CFwQUnYQcnMGLEUYwxrtH7qeNhg7PRSlTdtZyv4
	4IUNRrFXDkrSAOSnrZ1KysUe4PmnSB5gaU3Rk9E/39Ps3Lu5ozoegTRdHzd7ChfoGHQELi+/hy2
	uza0Qxykbg8xWyFJnPQQCNuD/szazlKb4ckYx4B1zNyMRV+MNIuL57+hFoZv4wS9jYmQwJKsfGi
	uqh/FJqQ51CUGrP1bRP60AYZDlxEjYio/L40dyiSf20ZkErpIwS6deKltPbguP5DxRB2YDqE909
	FFL2j6r+v6lUyWDvTVy22zto7RgitaIY41mzh3Yde9M4gBgR9lqJMXdb0xZ230YwkVOeMg+DnF1
	UaH0vSrznJKWOkxKkiT+GEP9g==
X-Received: by 2002:a05:6820:1891:b0:71a:d99b:e879 with SMTP id 006d021491bc7-725db9c5533mr1980083eaf.29.1797531714789;
        Thu, 17 Dec 2026 10:21:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm8250627fac.0.2026.12.17.10.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:21:42 -0700
Subject: [PATCH v3 2/4] serial: 8250: keep RS-485 direction through TX DMA
 completion and flush
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-submit-serial-8250-fixes-v1-v3-2-a80192238cd4@gmail.com>
References: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
In-Reply-To: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Tony Lindgren <tony@atomide.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_102156_125720_03EB45DC 
X-CRM114-Status: GOOD (  28.87  )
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

A flow stop can switch an RS-485 port to receive while DMA can still
refill the UART. Conversely, flushing the transmit queue can leave
the port in transmit mode indefinitely if cancellation suppresses
the callback that requests the final TX interrupt. On DesignWare
ports, a termios change after a flush can accept a new baud rate
without programming its divisor if TX DMA could not be paused.

Wait for DMA to finish before checking the transmitter and starting
the post-send delay. Do not extend an existing delay on repeated
stops. After an asynchronous flush, synchronize the cancelled transfer
in a worker outside the port lock. Block new DMA until then and drain
the worker before releasing the channel.

Pause TX DMA before cancelling it when supported. On DesignWare ports,
this keeps DMA off THR while DLAB selects the divisor registers. If
pausing fails, wait for the flush worker to synchronize the channel
before applying a termios change. Recheck under the port lock before
programming the divisor so a concurrent flush cannot reopen the race.

Route restarts through the port's start_tx() callback so new data
respects the current RS-485 direction and pre-send delay. If there is
nothing to send, arrange a final TX interrupt to finish the transfer.
Apply the TXEN workaround when enabling that interrupt, including
after a flush or a delayed start that has nothing left to send.

On OMAP, request that interrupt for software RS-485 even without
runtime PM. Keep servicing it while the shift register drains. Apply
deferred register changes without dropping RTS back to its idle level
and wait for running IRQ handlers before releasing DMA.

Fixes: a26503092c75 ("serial: 8250_dma: terminate correct DMA in tx_dma_flush()")
Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: John Keeping <jkeeping@inmusicbrands.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 49 ++++++++++++++++++++++--
 drivers/tty/serial/8250/8250_dma.c  | 62 ++++++++++++++++++++++++------
 drivers/tty/serial/8250/8250_dw.c   |  5 +++
 drivers/tty/serial/8250/8250_omap.c | 76 ++++++++++++++++++-------------------
 drivers/tty/serial/8250/8250_port.c | 35 +++++++++++------
 5 files changed, 162 insertions(+), 65 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index b866ecef3988..97e25a219541 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -18,6 +18,7 @@ struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
+	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
 	/* Filter function */
@@ -48,10 +49,15 @@ struct uart_8250_dma {
 	size_t			rx_size;
 	size_t			tx_size;
 
+	struct uart_8250_port	*port;
+	struct work_struct	tx_flush_work;
+
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
+	bool			tx_terminating;
+	bool			tx_paused_for_flush;
 	bool			shutting_down;
 };
 
@@ -202,16 +208,19 @@ static inline void serial_dl_write(struct uart_8250_port *up, u32 value)
 	up->dl_write(up, value);
 }
 
-static inline bool serial8250_set_THRI(struct uart_8250_port *up)
+static inline void serial8250_set_THRI(struct uart_8250_port *up)
 {
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&up->port.lock);
 
 	if (up->ier & UART_IER_THRI)
-		return false;
+		return;
 	up->ier |= UART_IER_THRI;
 	serial_out(up, UART_IER, up->ier);
-	return true;
+
+	/* Some UARTs miss the interrupt if THRE is already asserted. */
+	if ((up->bugs & UART_BUG_TXEN) && (serial_lsr_in(up) & UART_LSR_THRE))
+		serial8250_tx_chars(up);
 }
 
 static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
@@ -394,7 +403,39 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	return dma && dma->tx_running;
+	return dma && (dma->tx_running || dma->tx_terminating);
+}
+
+/* Called with the port locked after DMA completion or cancellation. */
+static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
+					     bool force_thri)
+{
+	struct uart_8250_em485 *em485 = p->em485;
+	struct uart_port *port = &p->port;
+
+	if (p->dma->shutting_down)
+		return;
+
+	/* Apply deferred register changes even if TX stays idle. */
+	if (p->dma->finish_tx_dma)
+		p->dma->finish_tx_dma(p);
+
+	/*
+	 * RS-485 may have been reconfigured since the previous transfer.
+	 * Leave a pending start to the timer, otherwise use the current
+	 * direction and pre-send delay for any new data.
+	 */
+	if (em485 && em485->active_timer == &em485->start_tx_timer)
+		return;
+
+	if (port->x_char || (!uart_tx_stopped(port) &&
+			     !kfifo_is_empty(&port->state->port.xmit_fifo))) {
+		port->ops->start_tx(port);
+		return;
+	}
+
+	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
+		serial8250_set_THRI(p);
 }
 
 static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index cefc1a0fa93f..b007860205eb 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -17,13 +17,15 @@ static void __dma_tx_complete(void *param)
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
-	int		ret;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	uart_port_lock_irqsave(&p->port, &flags);
 
+	if (dma->tx_terminating)
+		goto out;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -31,12 +33,7 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down)
-		goto out;
-
-	ret = serial8250_tx_dma(p);
-	if (ret || !dma->tx_running)
-		serial8250_set_THRI(p);
+	serial8250_tx_dma_restart(p, true);
 
 out:
 	uart_port_unlock_irqrestore(&p->port, flags);
@@ -102,7 +99,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
-	if (dma->shutting_down)
+	if (dma->shutting_down || dma->tx_terminating)
 		return 0;
 
 	if (dma->tx_running) {
@@ -116,10 +113,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		uart_xchar_out(up, UART_TX);
 	}
 
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
-		/* We have been called from __dma_tx_complete() */
-		return 0;
-	}
+	/* A delayed start can expire after TX is stopped or emptied. */
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo))
+		return p->em485 ? -EBUSY : 0;
 
 	/* The RZ/N1 UART signals the end of one DMA block at a time. */
 	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
@@ -158,9 +154,25 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+static void serial8250_tx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, tx_flush_work);
+	struct uart_8250_port *p = dma->port;
+
+	dmaengine_synchronize(dma->txchan);
+
+	guard(serial8250_rpm)(p);
+	guard(uart_port_lock_irqsave)(&p->port);
+	dma->tx_terminating = false;
+	dma->tx_paused_for_flush = false;
+	serial8250_tx_dma_restart(p, true);
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	bool paused;
+	int ret;
 
 	if (!dma->tx_running)
 		return;
@@ -175,6 +187,28 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
+	if (p->em485 && !dma->shutting_down) {
+		/* A paused channel cannot write THR while DLAB selects DLL. */
+		paused = !dmaengine_pause(dma->txchan);
+
+		/*
+		 * Cancellation can suppress the callback that requests the
+		 * final TX interrupt. Don't change direction or submit more
+		 * data until DMA can no longer refill the FIFO.
+		 */
+		ret = dmaengine_terminate_async(dma->txchan);
+		if (ret) {
+			if (paused)
+				dmaengine_resume(dma->txchan);
+			return;
+		}
+		dma->tx_running = 0;
+		dma->tx_paused_for_flush = paused;
+		dma->tx_terminating = true;
+		schedule_work(&dma->tx_flush_work);
+		return;
+	}
+
 	dmaengine_terminate_async(dma->txchan);
 
 	/*
@@ -322,6 +356,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
+	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 	scoped_guard(uart_port_lock_irqsave, &p->port)
 		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
@@ -342,6 +378,8 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	flush_work(&dma->tx_flush_work);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e4c46d976d7c..5ac86912f5ea 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -145,6 +145,11 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	lockdep_assert_held_once(&p->lock);
 
+	/* An unpaused cancelled transfer can still write to THR. */
+	if (up->dma && up->dma->tx_terminating &&
+	    !up->dma->tx_paused_for_flush)
+		return -EBUSY;
+
 	if (d->uart_16550_compatible)
 		return 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b9321cc3af61..bf9582468654 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -297,13 +297,14 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	struct omap8250_priv *priv = port->private_data;
-	struct uart_8250_dma	*dma = up->dma;
+	unsigned int mctrl = port->mctrl;
+	bool transmitting = up->em485 && !up->em485->tx_stopped;
 	u8 mcr = serial8250_in_MCR(up);
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (dma && dma->tx_running) {
+	if (serial8250_tx_dma_running(up)) {
 		/*
 		 * TCSANOW requests the change to occur immediately however if
 		 * we have a TX-DMA operation in progress then it has been
@@ -352,11 +353,18 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 
 	omap8250_update_mdr1(up, priv);
 
-	__omap8250_set_mctrl(port, port->mctrl);
+	/* A deferred restore can precede the final RS-485 stop. */
+	if (transmitting) {
+		if (port->rs485.flags & SER_RS485_RTS_ON_SEND)
+			mctrl |= TIOCM_RTS;
+		else
+			mctrl &= ~TIOCM_RTS;
+	}
+	__omap8250_set_mctrl(port, mctrl);
 
 	serial_out(up, UART_OMAP_MDR3, priv->mdr3);
 
-	if (port->rs485.flags & SER_RS485_ENABLED &&
+	if (!transmitting && (port->rs485.flags & SER_RS485_ENABLED) &&
 	    port->rs485_config == serial8250_em485_config)
 		serial8250_em485_stop_tx(up, true);
 }
@@ -781,13 +789,14 @@ static void omap_8250_shutdown(struct uart_port *port)
 		if (up->dma) {
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
+			priv->delayed_restore = 0;
 			omap_8250_rx_dma_flush(up);
 		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	disable_irq(port->irq);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1079,19 +1088,30 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
+static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
+{
+	struct omap8250_priv *priv = p->port.private_data;
+
+	if (priv->delayed_restore) {
+		priv->delayed_restore = 0;
+		omap8250_restore_regs(p);
+	}
+}
+
 static void omap_8250_dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	bool			en_thri = false;
-	struct omap8250_priv	*priv = p->port.private_data;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
+	if (dma->tx_terminating)
+		return;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1099,30 +1119,7 @@ static void omap_8250_dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down) {
-		priv->delayed_restore = 0;
-		return;
-	}
-
-	if (priv->delayed_restore) {
-		priv->delayed_restore = 0;
-		omap8250_restore_regs(p);
-	}
-
-	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
-		int ret;
-
-		ret = omap_8250_tx_dma(p);
-		if (ret)
-			en_thri = true;
-	} else if (p->capabilities & UART_CAP_RPM) {
-		en_thri = true;
-	}
-
-	if (en_thri) {
-		dma->tx_err = 1;
-		serial8250_set_THRI(p);
-	}
+	serial8250_tx_dma_restart(p, false);
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p)
@@ -1135,16 +1132,17 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->shutting_down || dma->tx_running)
+	if (dma->shutting_down || serial8250_tx_dma_running(p))
 		return 0;
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
+	omap_8250_finish_tx_dma(p);
+
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 		/*
-		 * Even if no data, we need to return an error for the two cases
-		 * below so serial8250_tx_chars() is invoked and properly clears
-		 * THRI and/or runtime suspend.
+		 * Let serial8250_tx_chars() finish a PIO retry, switch
+		 * RS-485 direction or release the TX runtime PM reference.
 		 */
-		if (dma->tx_err || p->capabilities & UART_CAP_RPM) {
+		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM)) {
 			ret = -EBUSY;
 			goto err;
 		}
@@ -1326,7 +1324,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	/* RS-485 can leave THRI enabled until the shifter is empty. */
+	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
@@ -1570,6 +1569,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
 			dma_params = pdata->dma_params;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index a07d2b87bc0c..bebba84e724c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1387,10 +1387,17 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
-	if (em485) {
-		u16 lsr = serial_lsr_in(p);
+	/* A repeated stop must not start or extend a post-send delay. */
+	if (em485 && !em485->tx_stopped &&
+	    em485->active_timer != &em485->stop_tx_timer) {
 		u64 stop_delay = 0;
+		u16 lsr;
+
+		/* DMA can still refill an empty transmitter. */
+		if (serial8250_tx_dma_running(p))
+			return;
 
+		lsr = serial_lsr_in(p);
 		if (!(lsr & UART_LSR_THRE))
 			return;
 		/*
@@ -1444,14 +1451,7 @@ static inline void __start_tx(struct uart_port *port)
 	if (up->dma && !up->dma->tx_dma(up))
 		return;
 
-	if (serial8250_set_THRI(up)) {
-		if (up->bugs & UART_BUG_TXEN) {
-			u16 lsr = serial_lsr_in(up);
-
-			if (lsr & UART_LSR_THRE)
-				serial8250_tx_chars(up);
-		}
-	}
+	serial8250_set_THRI(up);
 
 	/*
 	 * Re-enable the transmitter if we disabled it.
@@ -2826,7 +2826,9 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 		          const struct ktermios *old)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_dma *dma;
 	unsigned int baud, quot, frac = 0;
+	unsigned long flags;
 	u8 lcr;
 
 	serial8250_set_mini(port, termios);
@@ -2840,7 +2842,17 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(serial8250_rpm, up) {
-		guard(uart_port_lock_irqsave)(port);
+		for (;;) {
+			uart_port_lock_irqsave(port, &flags);
+			dma = up->dma;
+			if (!dma || !dma->tx_terminating ||
+			    dma->tx_paused_for_flush)
+				break;
+			uart_port_unlock_irqrestore(port, flags);
+
+			/* A cancelled, unpaused transfer can still write to THR. */
+			flush_work(&dma->tx_flush_work);
+		}
 
 		up->lcr = lcr;
 		serial8250_set_trigger_for_slow_speed(port, termios, baud);
@@ -2858,6 +2870,7 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 			port->mctrl |= TIOCM_RTS;
 		}
 		serial8250_set_mctrl(port, port->mctrl);
+		uart_port_unlock_irqrestore(port, flags);
 	}
 
 	/* Don't rewrite B0 */

-- 
2.53.0


