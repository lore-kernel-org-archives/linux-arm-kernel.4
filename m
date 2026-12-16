Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A39A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zblhsxcQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7Y+Hu2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=; b=zblhsxcQ7a1GRB
	A4RGcXql7qOgN9PCcWp+hMjcHvyKVru96V4FQdTkxbOIUoAhZNZk2JcD5QYaWtnI13fIOvllKIJZP
	kXK6SW23kQSRP++ELSyqQxKFaugx7tlv0w8TwRHP/P9gjE07HXXY45o/gKUDqmnBrYnsdmJORtFV0
	SEniV6H53MQRXn+kzU8UV7Dag3MocCUdVDSjWFrsrttoq1AvviDB0jo1dvWDz5d6Vx/n0Yr874mAA
	lyAmU+uK9PioD3WgVN4gB2a6QQlRlHPLHgxH6E+CWwyQbRlr94Os010FBzQrHC/WWD1LfzVvR2VM5
	hoEdUsSYYh4uKzi7LP6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhvA-0000000CeFP-3tW1;
	Wed, 16 Dec 2026 05:51:25 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuN-0000000CddL-49rw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:38 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-483d290f398so795654fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400235; x=1798005035; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=Q7Y+Hu2HtKO9wEoluyYKjSwww1hQSX4j2Q9proVUB1X9xD8JT4XvtuOOOtZLyweiqm
         qTo0MQnmSRD3tQH67vXPyVERCL3r+FU2D3rl8t6FL5OmSTPSY1ENPnA+qLGf1SAJXum8
         ++NryJKmNN2xaV42ShfVNfRZwqYfLl2cdH7oqQG0kM3xRjraPb2MwuBs5V4VirIrNt9/
         wFozHF2sP8Bxq+q3sKH453UUQ2HvXieZd1WPxe2jqDOB+/LFRdvNMcPRLV+iNyudVsMe
         gDYfVGZ4ZXt6bEjEOVt8YQzsaU15ODnvnqeuY70pdHqRt5Vo+zI4Ho5u9igQK/nR7ipn
         WpcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400235; x=1798005035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=u/0dUSprbHBd7PprfoyIIsHIg8DqZVN4YaLoAPbhdJjb8rHkNcxsnq9Ocom9jfqsxf
         7jj3ajOGq5SuD4qF81e/d3KFNIOFNgzwFYAgZLlyBHM6b2Lk3hanwBDnY+FXZAkpRmNK
         s/XgHIGnKR8CH3ES3RKi2bmGnAKOFAQwAmWWY7TgAt0vCPBWn0OnxsN9xIKpncy97MET
         U5h3WppBdzV5XB7z2HAb5vBLv82SuLjNRI4mszUsinvVYRccJP1q4AivgylL+6hafZPM
         WQwuLg6vqCqLc8RExvVRbVz0+sHf77A9KlIh/5szvD0dKfS//NKHuhzw/g6Ka/kd+JVp
         959w==
X-Forwarded-Encrypted: i=1; AL+hErHzVeI2M8Iotr4R3u7xdGLmPobXVB+0sqzf2KrddfaVO8pYnZbaIUPeTVeJdQMw2/qs0FXEuNvWdFyP3ZtVIpOd@lists.infradead.org
X-Gm-Message-State: AB4q+uGP1HZn9vvNIbyDEC5qAyZz1zpu6r4NSHWvzY4fjkHtnK4vHlkA
	nbV7k4qLtd7Uz2UH4EfvNVEv1eBCLR5sSpkR2FgHa9h0W9I9m3YDSs/y
X-Gm-Gg: AZFdTZeyggcQIeVX/EWvEHTnk2Sj8a5OMQ8JE9FqDmHat6up1IEJmFQdIxJ15PJW2BJ
	aiFlBUbVCdoca1++sHzJknjRwdBMPC91kb4iNlIJgReM6EHubsnm9yI/UMcG94a3pyIiiRpk4LY
	BPhBVY03GlORYnz9EnK1HB6GN0VYH9ds2lLYxMaWxQ7L6YcLGvv0424wh1O5U8dQTxYT9nMLVA/
	YR7ZZHbg9kTwclZ5rjin4yjMJFwegYIeIWODOGS8k5IKQ3JNSdyr5B9oSoCvWoluagadkWhNJqa
	vl/rveIBc6MUHxdBi0poxhNx/aoBYGw9y9bSk7jQ/MQBT3zcr+3kIgeWRktrIginlf67kk4lKEx
	Uzmeb1zuuFNStlpBPB2wTkFUOaNYf9kM1XvSsIdm6B/TFXyTulZD/rtNkyeuyzARvRXkGeZL8LC
	BUchuzoiF6LVOZp7suCLq8D9vjcZxizR6E0JqWAD/hUexyD3Sk3WlZwOhhLCY64Zn9iBfxxuyv4
	+TNszUc9iPuds1Itgwasc4zxQmoZ/7COBByFc5Mg+BZZiSJt8uENfkIhVlbOGrgnX3Ky8bitWLi
	UPaJ9MiPHkFyxOHvpRRk1UPmckBK0Vt4jSxkQ4QgJxiKVSsmnpYvhmjsr1HjwfTVEy6L5wXNS3I
	9vYEBF1gN3NHnkXbcY47zTJANkylBAeSlvNaS+hPUb0XvBGkJCYbcd+z2Tygzj249V8fvybqLez
	JQYtXJx5Fzxs7RZCxaefNdk9ED+weuT8m032zCK8wzQdPPXw29Hj7MexvsClxPuySHuQErqZV+x
	z4=
X-Received: by 2002:a05:6870:3189:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-508c5483cd8mr1950330fac.24.1797400234703;
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:17 -0700
Subject: [PATCH v17 8/9] serial: 8250: centralize RX DMA callback entry in
 8250_base
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-8-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215036_095460_ADB66CF4 
X-CRM114-Status: GOOD (  21.39  )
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

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the
same module as the channel lifetime management. Keep the generic RX
callback separate so descriptors submitted by the generic receive path
still use its own accounting. Serialize the MediaTek RX shutdown flag
with the callback under the port lock.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 20 +++++++++-----------
 drivers/tty/serial/8250/8250_omap.c | 11 ++++-------
 4 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 47c5fd704af4..d3700b8cfd2f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -23,6 +23,8 @@ struct uart_8250_dma {
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -416,6 +418,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d53ee4d525d4..c9b2bbeae2d7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -127,6 +127,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (!dma->shutting_down)
+		dma->rx_complete(p);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index c6809c02383d..1fe0644aff14 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -91,22 +91,20 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
 	int copied, total, cnt;
 	unsigned char *ptr;
-	unsigned long flags;
+
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
-	uart_port_lock_irqsave(&up->port, &flags);
-
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
 	cnt = total;
@@ -129,10 +127,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	if (!dma->shutting_down)
-		mtk8250_rx_dma(up);
-
-	uart_port_unlock_irqrestore(&up->port, flags);
+	mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
@@ -148,7 +143,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		return;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -217,8 +212,10 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irqsave)(port);
 		data->rx_status = DMA_RX_SHUTDOWN;
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -508,6 +505,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8b8ec7d4f06..208284ba01fd 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -992,17 +992,13 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void __dma_rx_complete(void *param)
+static void omap_8250_rx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port *p = param;
 	struct omap8250_priv *priv = p->port.private_data;
 	struct uart_8250_dma *dma = p->dma;
 	struct dma_tx_state     state;
 
-	/* Synchronize UART_IER access against the console. */
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1081,7 +1077,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -1563,6 +1559,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->tx_dma = omap_8250_tx_dma;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0


