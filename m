Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C11F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZxkbGhC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvKfJLUj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=; b=WZxkbGhCWY4yVI
	d8cueZI/5nMjfGWouw5D6m5cJpZZzb2PfJeOIxBJ7DkkNA9dhWKLSfe7U5vXKMvRfbF2xuGcMxiRI
	OlHx7phXCp920R0V4f3C5f/RyW3OAi2HciCtR+te5OGQbr1DyvKlIYHWm4uSuzJ/J4fM+whKychAL
	V6hkFfRyb7qpQS1cjsCpuYcFdDmFsuEw2Bbb9kumcK5SZs1i6LnCaPAOnwnqUnK3ACReu27Lmp3QN
	WAjWYQlfC1C6Fv1NGJrVijxdKFxfwXOQDs/Y8Kccv6QN8kjyP8U8MKlBpyLdJAmIEXHsplH7L4zRo
	xhMuJxGuAvuJbOMt5oJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8p-0000000HScE-1wsI;
	Fri, 04 Dec 2026 10:03:47 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8e-0000000HSRW-0uTb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:03:38 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-57728d87699so322525b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378615; x=1796983415; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=ZvKfJLUjgOW7F4qUfIdE9RmEvWM2sxv1sWSf4DAwBKWNm/xO7grcFUGdw4n7j6+/ay
         iAd6HpR0D4LEvWEDzQ2shjNEM0Ub/FwKkLmq75+jJSXFnW3pZOw8CbLZcscyXPbnrNdv
         BrPVxYtZ+ATCl3nygqopNIKhNI1uZr+Q8ahmIJ3YL0R/qlgHBQdFzp2iMQ4gCxhPh0VP
         LceQ6q5+PNcinKHTnOYEmGadgIkDDmLhRe/BUCKlrT6K+VUAZMCtOLtEhB17YqEYPGOK
         YVQrFFgV9lOBkU7lBA8jaUk2blf+n6cWuXcaznacr2GGwoS44C1EK7vo1jtLoR7LAvaU
         XiuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378615; x=1796983415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=NwufzuDSkp81CxqUda43n99zLeLhZX7Oz84dDJWNE9n6YIh3EtZY+uxFrk3Nu7LWrp
         fu4u5+La5/f1BuTtdBpjsFGHyfwcPZddGmLsioGybciBRSspvHe7HaFsGnqfQaV3zcrz
         CwY45idfKGfVqO1YKa16hSqpfR2I2CDiBseUfXJHgJ8+LXvi++rPwJYcMayqnZyGXzqF
         U1d2ci+yIA/ZwJTAG3++TAjhG9YeYzuKPtR6iedrd80nQE/qhgmvMX0xQnP6if4bpyQf
         QAvIHNglLqEYzQDMm/mdwVGwaszLQ87S4jzHraPTOTpeSHKTRisS2GGZLqzjd+To0sO8
         erTw==
X-Forwarded-Encrypted: i=1; AL+hErH69fnFUthhJ1UJrAiPuB6CJz3BjH+l38e1JKkYaYpPvTS2veN3iRkW5KGbzcv4nP+KAz44851W3BFY/DPXmbht@lists.infradead.org
X-Gm-Message-State: APuU4Z/XZvvVBRaQ9OnuQ8HSWH6jEecNY9qRYODJeaI4qmlAV5/0qt5P
	PuR7vQC0evlYKKXb5Nl9tSu5bx7MC8rgW6vUaqkoNJ7Kjv+XVFlff8P5
X-Gm-Gg: AZFdTZfPDyWbMoa26jP2DfFa+DRoAjQIb45jJcf7CFsYiR90aTbzQC5EzhVK//NpCWM
	iO8hAyVMXGKw4RJPffsrtaqJOghBJogV/8CJtjPeK1IiP2ho/R2I3s8s8QxxJ2buErzwZi4EMZA
	2Vj9kmyeKlfMcLtvV0ohi3aubz8Ss6+xkiuZIREBoR3PGIXDsZKL6k7TFe3B21PHMCc0d/6Vpo1
	xoEl2p5qi7v6//5oAgxhRHTCGKziGlIDnCTuAUWqlhm40+DPE+Eplf/SHXzGU6ndt+WqmNGOe7e
	SkV4Sm7YMtynyd2a7uAh2iGVmxwfDJoLajq0DDwgZXVKGCnGHN5kx/LgVu7QgobfzaO1SB4rbqh
	P+JFfeiT3KIlUT6tynECx7eO3JlRVwd6lhOXZHR+liS8ae15Ni8gLBYj7J6vUbFRJ0vHqFReIDq
	3Ep3MIG1jLLJmpnLcHNijA9drBjW9pUm9VJt3N5yCueQbIguHa4vhHIx+ffMEiFl7SLY5adVf1t
	S0yQwchzRk6myytueQAVKIb1O+mx3AFQv5h3aFsCnzcyVQ9ylOUs2rkffNeVDZGOp5VUQMSVjpA
	pgaqgXZ68hfNTG7SXoXNtBvTyK1Kqou6lpFu4YqF0DG4SURZarImBXXzZo5QcFO6SK/q2ETnF3f
	/WbzcmBmYjxy3/IYXpZAP5kMmjX0hP399eBRo0xETghQFoA51DDJfG2Am6YwNVs/ssTeBsAiyje
	BuZLUDH5+Be5L3Ayjsv93W+wjsaJrVh+ZaOsF9WSLKTTVJJjwyKBFmym0=
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr1303912b6e.30.1796378615302;
        Fri, 04 Dec 2026 02:03:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:17 -0700
Subject: [PATCH v14 8/8] serial: 8250: retain DMA resources when
 termination fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-8-b691fec8097d@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_020336_360980_23309F9F 
X-CRM114-Status: GOOD (  19.90  )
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

serial8250_release_dma() ignores the return from dmaengine_terminate_sync()
before freeing the coherent RX buffer, unmapping the TX FIFO and releasing
the channels. If the provider fails to stop a channel, the DMAengine
wrapper returns the error without synchronizing its callbacks. Hardware
or a detached callback can then access the released storage and state.

Checking the error and returning early would not preserve their lifetime:
serial core frees the TX FIFO after the driver's shutdown callback returns,
and port removal can then release the callback context as well.

Require successful synchronous termination of both channels before
releasing any DMA resources. Retry failed channels after a sleep outside
the port lock, leaving channels that have already stopped and drained
alone. Keep the shutdown gate and storage reservation in place throughout
the retries.

Start retries with a 1 ms sleep and double it up to one second. This
makes short-lived failures responsive while bounding sustained retry
activity; neither delay is a hardware timeout. Report the initial failure
and ongoing failures with the elapsed time and current RX/TX error codes.
Track the five-second progress-report interval separately for each
teardown, so failures on different ports are reported independently.
Report recovery once both channels have stopped and drained.

A permanently failed DMA engine blocks close or removal. This deliberately
retains the buffers, mappings, channels and callback context until the
provider can establish that they are no longer in use.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1d7c3c5b7564..0719fd4c3129 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -578,6 +578,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static void serial8250_terminate_dma(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = 0, last_report = 0;
+	bool first = true;
+	int rx_ret = 0, tx_ret = 0;
+
+	/*
+	 * Shutdown cannot return while DMA owns storage or callback state:
+	 * serial core frees the TX FIFO afterwards, and removal frees the port.
+	 * Retain both channels and retry outside the port lock. A permanently
+	 * failed DMA engine therefore prevents teardown from completing.
+	 */
+	do {
+		if (first || rx_ret)
+			rx_ret = dmaengine_terminate_sync(dma->rxchan);
+		if (first || tx_ret)
+			tx_ret = dmaengine_terminate_sync(dma->txchan);
+		if (rx_ret || tx_ret) {
+			ktime_t now = ktime_get();
+
+			if (first) {
+				start = now;
+				last_report = now;
+				first = false;
+				dev_err(p->port.dev,
+					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
+					rx_ret, tx_ret);
+			} else if (ktime_ms_delta(now, last_report) >= 5 * MSEC_PER_SEC) {
+				dev_err(p->port.dev,
+					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
+					ktime_ms_delta(now, start), rx_ret, tx_ret);
+				last_report = now;
+			}
+			fsleep(delay_us);
+			/* Retry promptly at first, then limit sustained retry activity. */
+			delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+		}
+	} while (rx_ret || tx_ret);
+	if (!first)
+		dev_info(p->port.dev, "DMA termination recovered after %lld ms\n",
+			 ktime_ms_delta(ktime_get(), start));
+}
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -587,9 +632,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -601,7 +646,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0


