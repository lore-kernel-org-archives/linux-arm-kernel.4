Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E352F606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3WerMKSw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P77e/hal
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ymUNPb0VcNHlezv/JeJIL+MbBXXI7y3tVehxCow9vBA=; b=3WerMKSw5mmQx5
	hCtINvQhdzyMQk05b+uzFzZTAXPUzFY5nI1szupqZLE2lr7obkvP5qNgFnCcqJ5Cu9dUpyq4B6alW
	bBr6YQpQNmnhIhL7yDfSOx6dqv1lIFadptmQfJ5q7Ua5S2ebnfW/seD4KUIX0V8gmvigVui143IhB
	kpycBeQr35w73JyE13Iq4sgRDfDu1IZ6a+OPTckPLvyzSA5mWMwbdBjbmjz6gOYHPf19hx77Q9Rht
	6Zre6Jepzi6IIbdG7vcT0Znzif3Uo4GJMez4A63AtxBnyFCrks7VG5YvVJ1rjqOqkPpHDz91FFxZV
	gSVCRGTatRo5oflLfq8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCp-0000000CAb6-1h7m;
	Wed, 23 Dec 2026 03:39:59 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5P-0000000C6Gs-1m2T
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:21 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-86579a5c818so959019a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996738; x=1798601538; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymUNPb0VcNHlezv/JeJIL+MbBXXI7y3tVehxCow9vBA=;
        b=P77e/halkxOSPNaJWs6nYGEESSiE6phtXBN5aOxZd3Fum01le5V5vzm35lC0vEto9X
         trtw+JZBdZRAPzsIK2drY6mZkPcV7KWMhqKTnJeRtIyx5Yqb2eCOZJEqqWGa2/6LJ2B9
         pCdp2g7DqeNSq5bkrz43mY2/3VBDaRkjZhnFsIijK+c2EfB5UVISINsLBj0+XJ/mZSgW
         W28yD1EX+4XlPoZxHEOuQ0qDeny54n1KCo1UF7UwgVL52HsFr7vOfl/dMQYcAyBR2ieU
         cMBAD6m8J3C6ZKY62/L5FDpc8a746Px0yRS0ascvZfQPlW3EvnNBk6glwE5xtSKEbYsB
         9mtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996738; x=1798601538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ymUNPb0VcNHlezv/JeJIL+MbBXXI7y3tVehxCow9vBA=;
        b=M37Fnf2tEkit27IR9ZdBATGXGYUhc35YvmqS3J740ank56+KJ7WtkMWHb6rBOaO7EG
         TKMcJMyoYW6kI61DWDFrVZWNPNox3hzFZs1hrbM2VIr3v1rwwmOl9xc3jlOaypqdjkom
         +cXmnRg4HDR5arWMSiaDYALiBf+iR1LFq+gyvbyU468RYwXhHvr41L8gmdI8QOtQWK+/
         N7i/ogUa5rop5p62Bm9eENZf57NDG+YldKLKuM/YZEmc6WoVXni8FKtuZLmHi2iABN/Q
         EDXfFFbH67ZnJdgtadw50o1PVThu4B8ZISr9SbRS363uLT+oaMwP1KQnTbbzfjWWJM+r
         XZEw==
X-Forwarded-Encrypted: i=1; AL+hErFs0bwahLV7tAG/9PmZ/MIySDQ6MJ2PSfGyxqXoq8w6SRN5k2kjV872Y2+PHAzqdnSde7UduP+HdQ/eA6xVlp6T@lists.infradead.org
X-Gm-Message-State: AB4q+uHe4caPqmxu4YFE9fPmyIgLh7tKjOn+fInaBYjXGUuLBOWNuGjb
	xlms5bhiiWQzezvpvFaSlZXBons5D8If1MX5e3e2dG0qxXtEXP31T6T89F1n7fo7Iaw=
X-Gm-Gg: AZFdTZeRTGdwwJd+MRLGTsCcCsnmaPnDULydAh/9IHGwvGSH9iphHIoWMRybMsohAsG
	h0TNtIhOeM/ZIVvl4gTqT2N8+zPPBd1gyuDlUAP3K8x5ZTE7hh/0kfPHIzlDXgOc6YNrAnf7W9r
	CeszbKMGtcSDwlIHnJMtXc0ZKbdQIvfJRWR47g2lOtsR+pHIqqcC+jD2Qb77MiWwgBtk6Ly3Bin
	Z1lopeorTwRA3BCWbg0pGYR0frzxFGwGAE2u8pDZ+PYC2svA1xt0fqk5WTbhDQnNDVm8c5QlZb/
	7bsuVn542BqSEhJCdaN+LcKKiIzzLONxXTBZmGnmFYNXLU7XKCYuDb0Tvsv0xnaQLZ7nAelSByZ
	Txq6ZA94yN1UzyDkYRNagt5t3qPVAfBW6Nv6RwPy7DgiucGE7D+eL/wOMLMYN4bMiWps4tAxZb9
	InEbSFh/qBaPqYENYnT/tUUDts0U2ohB14grFZCDGcyyfErerHSAH2BUN0bzmHSdMiD5N+PscZ3
	zjzN/Yeg6M2marG1mVDC3mI6GcJFeLIYr5MzOpML/JpAnxNI9C9B3HXG4aSPLZJ5b9mdDHPo5sp
	hxUHTAdd2kiCOgwAYeDDOd2wcClJqMzT2oE18272rofcPza7idQCWGCFpJFFRbfpY2TJxouuEtP
	frdiveSU3hDLszyIRk5VOnqD7plyW+ISVKGA6a8Ni0I2yLtbC4CIEXF3usBafKQtr8hU/qsEZwD
	5LhdYRymSJaP6mHZ3Ffi7KphgvRj/5p3OYU2ikkNyHmCJNivj2WioOqI9ZQpq6D+sPJkSmccbvK
	+Hz/bf6c64WWloMJNFlwIF+
X-Received: by 2002:a05:6830:4ac2:b0:863:43a6:244c with SMTP id 46e09a7af769-86683febc53mr3150251a34.6.1797996738166;
        Tue, 22 Dec 2026 19:32:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:49 -0700
Subject: [PATCH v19 07/26] serial: atmel: serialize modem status and bound
 interrupt work
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-7-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193219_528236_56233F26 
X-CRM114-Status: GOOD (  26.29  )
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

When CTS changes during a write or termios update, calling
uart_handle_cts_change() without the port lock can restart TX using
stale flow-control state. In addition, unbounded PIO loops in the
Atmel interrupt handler can hold the port lock under sustained traffic.

Serialize modem status sampling and updates with the port lock across
interrupts and suspend. Drain the full cyclic DMA snapshot, bound RX
and TX PIO work per interrupt while keeping TXRDY enabled when the TX
budget runs out, and drop the lock to run each prepared SysRq.

Fixes: 9205218e491d ("tty/serial: atmel: re-integrate status check in irq handler")
Cc: Richard Genoud <richard.genoud@bootlin.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/atmel_serial.c | 94 +++++++++++++++++++--------------------
 1 file changed, 47 insertions(+), 47 deletions(-)

diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel_serial.c
index 3888e59cfda9..e90a23991e8f 100644
--- a/drivers/tty/serial/atmel_serial.c
+++ b/drivers/tty/serial/atmel_serial.c
@@ -37,6 +37,7 @@
 #include <asm/ioctls.h>
 
 #define PDC_BUFFER_SIZE		512
+#define ATMEL_PIO_BUDGET	256
 /* Revisit: We should calculate this based on the actual port settings */
 #define PDC_RX_TIMEOUT		(3 * 10)		/* 3 bytes */
 
@@ -162,7 +163,6 @@ struct atmel_uart_port {
 	bool			suspended;
 	unsigned int		pending;
 	unsigned int		pending_status;
-	spinlock_t		lock_suspended;
 
 	bool			hd_start_rx;	/* can start RX during half-duplex operation */
 
@@ -782,10 +782,11 @@ static void atmel_pdc_rxerr(struct uart_port *port, unsigned int status)
 static void atmel_rx_chars(struct uart_port *port)
 {
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
+	unsigned int budget = ATMEL_PIO_BUDGET;
 	unsigned int status, ch;
 
 	status = atmel_uart_readl(port, ATMEL_US_CSR);
-	while (status & ATMEL_US_RXRDY) {
+	while ((status & ATMEL_US_RXRDY) && budget--) {
 		ch = atmel_uart_read_char(port);
 
 		/*
@@ -836,10 +837,10 @@ static void atmel_tx_chars(struct uart_port *port)
 	bool pending;
 	u8 ch;
 
-	pending = uart_port_tx(port, ch,
+	pending = uart_port_tx_limited(port, ch, ATMEL_PIO_BUDGET,
 		atmel_uart_readl(port, ATMEL_US_CSR) & ATMEL_US_TXRDY,
-		atmel_uart_write_char(port, ch));
-	if (pending) {
+		atmel_uart_write_char(port, ch), ({}));
+	if (pending && !uart_tx_stopped(port)) {
 		/* we still have characters to transmit, so we should continue
 		 * transmitting them when TX is ready, regardless of
 		 * mode or duplexity
@@ -849,7 +850,7 @@ static void atmel_tx_chars(struct uart_port *port)
 		/* Enable interrupts */
 		atmel_uart_writel(port, ATMEL_US_IER,
 				  atmel_port->tx_done_mask);
-	} else {
+	} else if (!pending) {
 		if (atmel_uart_is_half_duplex(port))
 			atmel_port->tx_done_mask &= ~ATMEL_US_TXRDY;
 	}
@@ -1120,10 +1121,6 @@ static void atmel_rx_from_dma(struct uart_port *port)
 		return;
 	}
 
-	/* CPU claims ownership of RX DMA buffer */
-	dma_sync_single_for_cpu(port->dev, atmel_port->rx_phys,
-				ATMEL_SERIAL_RX_SIZE, DMA_FROM_DEVICE);
-
 	/*
 	 * ring->head points to the end of data already written by the DMA.
 	 * ring->tail points to the beginning of data to be read by the
@@ -1133,6 +1130,13 @@ static void atmel_rx_from_dma(struct uart_port *port)
 	 */
 	ring->head = ATMEL_SERIAL_RX_SIZE - state.residue;
 	BUG_ON(ring->head > ATMEL_SERIAL_RX_SIZE);
+	if (ring->head == ring->tail)
+		goto rearm;
+
+	/* CPU claims ownership of RX DMA buffer only when data is available. */
+	dma_sync_single_for_cpu(port->dev, atmel_port->rx_phys,
+				ATMEL_SERIAL_RX_SIZE, DMA_FROM_DEVICE);
+
 	/*
 	 * At this point ring->head may point to the first byte right after the
 	 * last byte of the dma buffer:
@@ -1145,23 +1149,16 @@ static void atmel_rx_from_dma(struct uart_port *port)
 	 * where head is lower than tail. In such a case, we first read from
 	 * tail to the end of the buffer then reset tail.
 	 */
-	if (ring->head < ring->tail) {
-		count = ATMEL_SERIAL_RX_SIZE - ring->tail;
-
-		tty_insert_flip_string(tport, ring->buf + ring->tail, count);
-		ring->tail = 0;
-		port->icount.rx += count;
-	}
-
-	/* Finally we read data from tail to head */
-	if (ring->tail < ring->head) {
-		count = ring->head - ring->tail;
-
+	while (ring->head != ring->tail) {
+		count = ring->head < ring->tail ? ATMEL_SERIAL_RX_SIZE : ring->head;
+		count -= ring->tail;
 		tty_insert_flip_string(tport, ring->buf + ring->tail, count);
-		/* Wrap ring->head if needed */
-		if (ring->head >= ATMEL_SERIAL_RX_SIZE)
-			ring->head = 0;
-		ring->tail = ring->head;
+		ring->tail += count;
+		if (ring->tail == ATMEL_SERIAL_RX_SIZE) {
+			ring->tail = 0;
+			if (ring->head == ATMEL_SERIAL_RX_SIZE)
+				ring->head = 0;
+		}
 		port->icount.rx += count;
 	}
 
@@ -1171,6 +1168,7 @@ static void atmel_rx_from_dma(struct uart_port *port)
 
 	tty_flip_buffer_push(tport);
 
+rearm:
 	atmel_uart_writel(port, ATMEL_US_IER, ATMEL_US_TIMEOUT);
 }
 
@@ -1396,8 +1394,8 @@ static irqreturn_t atmel_interrupt(int irq, void *dev_id)
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
 	unsigned int status, pending, mask, pass_counter = 0;
 
-	spin_lock(&atmel_port->lock_suspended);
-
+	/* Reading CSR clears modem change bits, so sample only under the lock. */
+	guard(uart_port_lock)(port);
 	do {
 		status = atmel_uart_readl(port, ATMEL_US_CSR);
 		mask = atmel_uart_readl(port, ATMEL_US_IMR);
@@ -1410,16 +1408,17 @@ static irqreturn_t atmel_interrupt(int irq, void *dev_id)
 			atmel_port->pending_status = status;
 			atmel_uart_writel(port, ATMEL_US_IDR, mask);
 			pm_system_wakeup();
-			break;
+			return IRQ_HANDLED;
 		}
 
 		atmel_handle_receive(port, pending);
 		atmel_handle_status(port, pending, status);
 		atmel_handle_transmit(port, pending);
+		/* RXRDY is level triggered. Leave any further bytes for the next IRQ. */
+		if (pending & ATMEL_US_RXRDY)
+			return IRQ_HANDLED;
 	} while (pass_counter++ < ATMEL_ISR_PASS_LIMIT);
 
-	spin_unlock(&atmel_port->lock_suspended);
-
 	return pass_counter ? IRQ_HANDLED : IRQ_NONE;
 }
 
@@ -1505,10 +1504,11 @@ static void atmel_rx_from_ring(struct uart_port *port)
 {
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
 	struct circ_buf *ring = &atmel_port->rx_ring;
+	unsigned int budget = ATMEL_PIO_BUDGET;
 	unsigned int status;
 	u8 flg;
 
-	while (ring->head != ring->tail) {
+	while (budget-- && ring->head != ring->tail) {
 		struct atmel_uart_char c;
 
 		/* Make sure c is loaded after head. */
@@ -1553,14 +1553,16 @@ static void atmel_rx_from_ring(struct uart_port *port)
 				flg = TTY_FRAME;
 		}
 
-
-		if (uart_handle_sysrq_char(port, c.ch))
-			continue;
+		/* Unlock and dispatch before preparing another command. */
+		if (uart_prepare_sysrq_char(port, c.ch))
+			break;
 
 		uart_insert_char(port, status, ATMEL_US_OVRE, c.ch, flg);
 	}
 
 	tty_flip_buffer_push(&port->state->port);
+	if (ring->head != ring->tail)
+		atmel_tasklet_schedule(atmel_port, &atmel_port->tasklet_rx);
 }
 
 static void atmel_release_rx_pdc(struct uart_port *port)
@@ -1585,6 +1587,7 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 	struct tty_port *tport = &port->state->port;
 	struct atmel_dma_buffer *pdc;
 	int rx_idx = atmel_port->pdc_rx_idx;
+	unsigned int budget = ARRAY_SIZE(atmel_port->pdc_rx);
 	unsigned int head;
 	unsigned int tail;
 	unsigned int count;
@@ -1643,10 +1646,12 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 			rx_idx = !rx_idx;
 			atmel_port->pdc_rx_idx = rx_idx;
 		}
-	} while (head >= pdc->dma_size);
+	} while (head >= pdc->dma_size && --budget);
 
 	tty_flip_buffer_push(tport);
 
+	if (!budget)
+		atmel_tasklet_schedule(atmel_port, &atmel_port->tasklet_rx);
 	atmel_uart_writel(port, ATMEL_US_IER,
 			  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT);
 }
@@ -1700,10 +1705,8 @@ static void atmel_tasklet_rx_func(struct tasklet_struct *t)
 							  tasklet_rx);
 	struct uart_port *port = &atmel_port->uart;
 
-	/* The interrupt handler does not take the lock */
-	uart_port_lock(port);
+	guard(uart_port_lock_check_sysrq_irqsave)(port);
 	atmel_port->schedule_rx(port);
-	uart_port_unlock(port);
 }
 
 static void atmel_tasklet_tx_func(struct tasklet_struct *t)
@@ -1712,10 +1715,8 @@ static void atmel_tasklet_tx_func(struct tasklet_struct *t)
 							  tasklet_tx);
 	struct uart_port *port = &atmel_port->uart;
 
-	/* The interrupt handler does not take the lock */
-	uart_port_lock(port);
+	guard(uart_port_lock_irqsave)(port);
 	atmel_port->schedule_tx(port);
-	uart_port_unlock(port);
 }
 
 static void atmel_init_property(struct atmel_uart_port *atmel_port,
@@ -2750,9 +2751,9 @@ static int atmel_serial_suspend(struct device *dev)
 	if (atmel_serial_clk_will_stop()) {
 		unsigned long flags;
 
-		spin_lock_irqsave(&atmel_port->lock_suspended, flags);
+		uart_port_lock_irqsave(port, &flags);
 		atmel_port->suspended = true;
-		spin_unlock_irqrestore(&atmel_port->lock_suspended, flags);
+		uart_port_unlock_irqrestore(port, flags);
 		device_set_wakeup_enable(dev, 0);
 	}
 
@@ -2786,7 +2787,7 @@ static int atmel_serial_resume(struct device *dev)
 		atmel_start_rx(port);
 	}
 
-	spin_lock_irqsave(&atmel_port->lock_suspended, flags);
+	uart_port_lock_irqsave(port, &flags);
 	if (atmel_port->pending) {
 		atmel_handle_receive(port, atmel_port->pending);
 		atmel_handle_status(port, atmel_port->pending,
@@ -2795,7 +2796,7 @@ static int atmel_serial_resume(struct device *dev)
 		atmel_port->pending = 0;
 	}
 	atmel_port->suspended = false;
-	spin_unlock_irqrestore(&atmel_port->lock_suspended, flags);
+	uart_port_unlock_irqrestore(port, flags);
 
 	uart_resume_port(&atmel_uart, port);
 	device_set_wakeup_enable(dev, atmel_port->may_wakeup);
@@ -2888,7 +2889,6 @@ static int atmel_serial_probe(struct platform_device *pdev)
 	atmel_serial_probe_fifos(atmel_port, pdev);
 
 	atomic_set(&atmel_port->tasklet_shutdown, 0);
-	spin_lock_init(&atmel_port->lock_suspended);
 
 	atmel_port->clk = devm_clk_get(&pdev->dev, "usart");
 	if (IS_ERR(atmel_port->clk)) {

-- 
2.53.0


