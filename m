Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67282606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 02:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sk2nvk8I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMjuaCxQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RdpAvHA+jBADI8yAj+D/MQboP/z3ocqmSVdzbc0zHY8=; b=sk2nvk8IgOXPS8
	bYxhpl4kG6IybR55ZjxwE5OZxEq/Kks0OUUPy6+l0D9EJMoX+oH5A19emo3I9gdxXglRj51kuOUCH
	PXo8NuLX/YcBeW33WnlB7rF0S128DdiMnWV+W1b+epPfdy8OkbUM3V1H3ul6kugu/SyhIro05HnA7
	0hQr58RBZq/S4uUkV756XnNIXcht+CA9Yn6CPz+2PXh7zvw7ZvVqpBmtGJWX8rsxQ8kormqhmIJMf
	scoE3F7ADpFE1jh0WVu3dugmHmjIe5Cw5uCtVnybLNMkC6zKGypR+CMEunqIkwBNPqCie235izkMO
	LtYZ6JWLei3pxV+ld1ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdejP-0000000C6Oz-0ICL;
	Wed, 16 Dec 2026 02:27:03 +0000
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdejL-0000000C6LK-3s3X
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 02:27:01 +0000
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-4d3796f9f13so859988fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 18:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388019; x=1797992819; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdpAvHA+jBADI8yAj+D/MQboP/z3ocqmSVdzbc0zHY8=;
        b=YMjuaCxQ1YFeuiLKgvTe4nweXOVyakLfQv08gYmizoAZofV0txkYIhGPIqa4Im3BGT
         BehjP1HND9U7XqThe2LcPRZ2xqaT4Dva91V4Bl+q22H6iDadwhZGvyPqez2g4/KIP2Uh
         sI1H3gF/5Sv9v21klTX6dz7/jB99SeiU4xb1QWqT85kpTrFS+Uljp/IfjKV0Yi6fVFA9
         ot0Tg8gkhQqkvI74ie481o3jVfePJe/rogj9GRnAIKjH0PFkUHlMIXsm8bKg/h15ifRw
         Lvielwfr1+ZdqwsDLwO4vpiatEVI3PG/Y7S6ggCGSTpvfwZQkpmsDzknz8YxcCCkDQJu
         Ys2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388019; x=1797992819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdpAvHA+jBADI8yAj+D/MQboP/z3ocqmSVdzbc0zHY8=;
        b=vLzJ5Ao/Rmb0yodtd7f2kHaiCGAVhMvqCu0hluDDqKXEe3+gludtmj85hgeOmQc7RP
         CCXg85w4APqbok6sdBOFXUCBjc0s9QzDYL58Z3L/dQcs5ymgfrOoYDF2rnscU1wbIqEm
         VTSebiVUR7QSRy3wNyCLOZwelIYxYtgJOEOHl9EX73Xy8B2BcTKNC8UVWo6KNOhob7e8
         vCFnuwOEliZKlEmibfgPa5xV4YMg37hBwOtYPlqmglLoNQrPGScSOUNYvkETq7p6gnCe
         D3qjtW4KO1QB6qvuPB6cHuLXCNwhQ0WC0SnvrinZQk2/ISGNxYkxSNP2snI5rHoWSnsy
         y5Lw==
X-Forwarded-Encrypted: i=1; AL+hErF01zXS8ytQP2Yu3vkisOZ1teiTAk9+4Z6uAYqvA6SLGculjvGL+qvDQ1J+oVtyrWSmiN0E21XPPOsB106pVk7V@lists.infradead.org
X-Gm-Message-State: AB4q+uEc8DFyO0t6q4Ofas16dZkYL5wGjBygW6DYQSTxp3hwyOMTIm3j
	YHYI03NER7leqt/2efx/bx3W5cEznLZelsjMdfYDaLtXNg8XA4A+fdRJ
X-Gm-Gg: AZFdTZfJadM49eoc0pBdueKUpqKP7joDSFIJa0cOwVZHdI3SoCLcUZAFPSWk4+jPFNG
	yvs5ILJ6AS3kGUuKwii9ZpNVJtZhb6w6kWcE0uAD8RfyZmiyblQd/vspqH3qNyWi5laEErPKD2N
	29WWeZnJzFvJaycOkHcsqsz/HXwiw5ONGHRCT8fJcIENSYDgCy0t3EnOmbbgFnHcLMoo5inDvge
	ZjusKpjcKokQJqJRZzY+/+f43LIuU/v8CAt8HkTyNR1E4+X/76RAnPFMgXc0jEqSc66btnQnRwb
	9CeA1pHAHIxjxu1uDEdc+umUK0CNzh9czfUDh2m4K47F4fc4RoBjHcLW1lqKAtYbhcWGHhS6Kph
	t11Q/GTCTKIeGW00T1YmaoVleI7Xh5CDPkEJxWsUgPPdVR4PwY27GJToZhF7UQhx0sm+prrybIj
	eGmOsBcxFh36cFnQuPqrFasr5dFCxTz0EiP6pd/itXYIlNprswqOlayh7WkyH8AJv7BS+6TWFrt
	ThvPMpTgVIIllN1sRASk3L8WOOy2OlIpzcpzOBsAxpcnGoXetGRI9QzPoPeIo98wPeSWYyGylks
	pqzTrAIzlZukCz9dv6DqffFfOb20TLTsQkvisB0NMT0LLZZyNFsz3nqtgqskb4qRIGy/pbUOoto
	9ICtlrfclUfnH9ChoqxWZNacnDiBEjAutgWoxM8TM10tpJ6k+yhPzBHo7RS8aoSqXLVoTgv/Phn
	iWodf97uBmtHdsxDVTbms1rBHVWO/21kf+Ix4ltct67IEDEwNcD4nEL6cJ6fxd1ac5WoL3C8u/e
	JhBKT1w8oFxrl+Sdd9vdZK/
X-Received: by 2002:a05:6820:811:b0:71a:ee31:7b7b with SMTP id 006d021491bc7-71ff3a38e0cmr757691eaf.38.1797388018787;
        Tue, 15 Dec 2026 18:26:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:48 -0700
Subject: [PATCH v2 11/16] serial: 8250: prevent DMA callbacks from
 restarting a closing port
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-11-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_182700_144681_70450A7F 
X-CRM114-Status: GOOD (  29.58  )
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

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock before releasing the port.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Account for completed TX before checking the shutdown flag. Suspend
retains the transmit FIFO, so leaving a completed block in it would
send those bytes again on resume. A flush already sets tx_size to
zero to suppress accounting for discarded data.

Suspend keeps the TTY open but releases the RX buffer. Let a late
generic callback deliver a completed block once, without reading the
line status or restarting RX. A timeout handler can also reach the
port lock after shutdown starts. Its explicit flush pauses the DMA
transfer, so use the residue to deliver the received prefix before
terminating it.

On OMAP, set the shutdown flag and flush RX under the same port lock
used by the completion callback. Otherwise a pending callback can
start another receive between the flush and the flag update, leaving
the new block undelivered when the channel is released.

On MediaTek the RX callback checks the private shutdown state before
taking the port lock. Shutdown can win the lock after that check.
Let the callback finish copying the received bytes, but check the
common shutdown flag under the lock before queuing another transfer.

Reset the shutdown flag when requesting channels on the next open.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_dma.c  | 29 ++++++++++++++++++++---------
 drivers/tty/serial/8250/8250_mtk.c  |  3 ++-
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++++------
 drivers/tty/serial/8250/8250_port.c |  2 ++
 5 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 7c337a03ef4b..fd4d10526b54 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -52,6 +52,8 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
 struct old_serial_port {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 05f07f42140d..ad0cab1ddc36 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -31,14 +31,18 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
+	if (dma->shutting_down)
+		goto out;
+
 	ret = serial8250_tx_dma(p);
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
-static void __dma_rx_complete(struct uart_8250_port *p)
+static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tty_port = &p->port.state->port;
@@ -55,6 +59,11 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	if (dma_status == DMA_IN_PROGRESS)
 		return;
 
+	/* Only an explicit flush can consume a paused transfer at shutdown. */
+	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
+	    !(flush && dma_status == DMA_PAUSED))
+		return;
+
 	count = dma->rx_size - state.residue;
 
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
@@ -73,13 +82,10 @@ static void dma_rx_complete(void *param)
 
 	uart_port_lock_irqsave(&p->port, &flags);
 	if (dma->rx_running)
-		__dma_rx_complete(p);
+		__dma_rx_complete(p, false);
 
-	/*
-	 * Cannot be combined with the previous check because __dma_rx_complete()
-	 * changes dma->rx_running.
-	 */
-	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
+	/* Deliver a completed block on suspend, but don't rearm the UART. */
+	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
@@ -96,6 +102,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +194,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -214,7 +223,7 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 		return;
 
 	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p);
+	__dma_rx_complete(p, true);
 	dmaengine_terminate_async(dma->rxchan);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
@@ -313,6 +322,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3b6444f42221..c6809c02383d 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -129,7 +129,8 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	mtk8250_rx_dma(up);
+	if (!dma->shutting_down)
+		mtk8250_rx_dma(up);
 
 	uart_port_unlock_irqrestore(&up->port, flags);
 }
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 6280cb615b27..73c9a3a5964c 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
-		omap_8250_rx_dma_flush(up);
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -780,6 +778,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma) {
+			/* Prevent a completion from rearming RX after the flush. */
+			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
@@ -963,6 +966,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1024,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1088,14 +1096,19 @@ static void omap_8250_dma_tx_complete(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
+	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(&p->port);
+
+	if (dma->shutting_down) {
+		priv->delayed_restore = 0;
+		return;
+	}
+
 	if (priv->delayed_restore) {
 		priv->delayed_restore = 0;
 		omap8250_restore_regs(p);
 	}
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
 	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
 		int ret;
 
@@ -1122,7 +1135,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..326554739ef1 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2417,6 +2417,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}

-- 
2.53.0


