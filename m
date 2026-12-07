Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6572606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BysxeKu4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrpYUZE7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=; b=BysxeKu4J+Md+4
	LYz6EBCRJJb83zozCdPFoeAyhK3Wr0Iy7xoPzMSdPfwF5gaHum3zycY/8tm4GUjwo8TwYxyFs1yIw
	WQFqh6bI3DjT27Buusat317NAo4kNdHDZyZRY2+bMG8He0WSBs/hYPBeDi3sDWRbxjnAC9M+EEBR7
	vGEwt07ZgG/dTBiar4cMcd5wyyCPKkNwRFL/577egH6eVykUTv8NLOq9ES00PhgxGXk6Zxhs5K7hV
	HfJS9ub0Xz9oBk9/UP/5BGKeq1DIkSloBJhBni+e1vYOcwYPLU2M/7uIYXl22mh5Yw6yc2fqBufh2
	GF+WxGoDMqwDa4A1OJdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbp-00000007Gtt-2v2o;
	Mon, 07 Dec 2026 20:46:53 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbU-00000007GWx-3RF5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:46:34 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-86288992de5so178635a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676391; x=1797281191; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=UrpYUZE7ppiQh83Jw/TXTpbWTfmsYyfiiCHzwpsehk8LaMlUnslPKPv9MXwRG/r16H
         aFVwZtDutfAp4OsyDN+k4z/6BUIVQP92G0m6iIRz/jtt7u/+ogjzVjee90ebr9Ymanox
         0JD2N/UTbVDG8IZR6KrZpZxmZmflvAW9sfe/kfhicLTo9byWacVQ1O5rWEbvhvmYWw6z
         EDZtqCj8c9j4are8dB4JVhmS3onem5oIEW24h5YsA7pDQyY/nQgWYuAVFkPPZDvs0TV+
         QPUQiQ6u5m0pnEgDhZa4wvK43uM7wGiofYSZBtxsJcDlkuCFXZMr/zpZ32ihIklPjnxl
         nrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676391; x=1797281191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=y6b7Pqf0KQSXSVUa4oibaF2AnmKpCC6tvP9EUPtCeWlQQ8DmoCkFMLg5FP7r4cMi6L
         M7gVLG1wdwgfyYQ1okviEk8yb3R61h32ShG2VfjUtu0byepJgu27JhT7SKnFK0zHX0vo
         +JVOsSl8zfoBxI27kesutXdCYHvVsvTxboMfdQAGP8eWBEyLQ+4tvKSsinuXtBX25Eqq
         2BGGEalnOyDeJJaKc+mDrtCOCQ9ffpZ3ebY8i8BFLqyCcHmZDvnhjK46vVn7D6pIsuXT
         hXoQcSHkfyD5nAbUwTZeEX+zh2jteKS5THDDtJr3AFjkt4xsbytSjSGrlgJWiYLQ2g/e
         nKqw==
X-Forwarded-Encrypted: i=1; AL+hErHCIaaNVR+Y3q48LGDoVoFbdvPn6WL/lwFA3RhEzf1kAbl0Zz8z7xpc4B/WlhhN1L3KNzdu2BBO5MXYEnt8cTjL@lists.infradead.org
X-Gm-Message-State: APuU4Z/NNcwQqWtYxtSARvijItNTlb/b2uBaATpZ7VqJ8kG6EAaPLwPx
	BfGX2GdPAqFENmY1Z4nggRT88j7gOg2nE9XKpQDjtAVPQTdHGhjl+G/Z
X-Gm-Gg: AZFdTZcdxOdDwxETOWr1XsIoXw5GtLqQza8Ozqyfk3jiNBdWEIhVEiXDgm7pNs7Xubh
	2YGYbTYM9L4EEPlnO5PdrLJjwmZVjXYNBMszkN7CNifCezJ4xJLEzrdaZuR2C1GMidmsn8BGT9l
	VakXiCwhfSZVEsRC3AL7CgHZa0dBRPw21RfekkQd24y1OkOz0KTcGeb7uUmfGZ0gtS/5wskVEvx
	RXxBmFTn/TPiM0CAd4MyW/1ew16UL9kblug5iB5zFtKYiEkOGyblh6aCt9LzDVku6Cj/5zOgOdP
	41kxmuj+Kc0NT0i4QI4tAfyVIV1Q9lhIrbCJX+HXCrEor4aKaggAdLa6JFzcLAEM0skKaINcwCC
	oBkGo43oJ5vuUAXFlbmaFBiTo3AVnJbGDb1AJcLPN4GQr9nCEEba6t5um85O95+d4rncWbC5cgO
	IGS1pjt1arnNXYL+1vTBrRtN2vWRrKmo/WzCdBxoTcN4u4a+IJXr3k2h6YWeRE1SfOrrT3FtiD5
	k5N/UM+i5NfvjrPdopxk8CLf/Y8LyOa8K4ZU2n4Ws/i/LHy5h7OUuhBw2T3Bucilac0gZDNM5oD
	XCsrHL8TfCseUqOEKCdVR62tvQ5qLwnaVvTeLLhOAd8VzNssgclY6WvHCrL0ymqOkjW0U4ENJ7q
	a0ahaJgXXmkCpevUmv/xF+yjgO91EiwL+uj1Pql6Z9coh408djglyWoRL/b8l6llrMh29lGU0Wz
	lBp3KvsY5eAzB6GaP14Vo8lfcgWzsg704V6pbc2WZ6W9JCC7bIPM5pgQ==
X-Received: by 2002:a05:6830:44a0:b0:862:a9cc:75cb with SMTP id 46e09a7af769-8642a2f19f1mr576180a34.34.1796676391551;
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:17 -0700
Subject: [PATCH v15 8/8] serial: 8250: retain DMA resources when
 termination fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-8-89aa2d4c614c@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_124632_889046_B4E9179A 
X-CRM114-Status: GOOD (  19.82  )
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
index 768193845734..fad00d510652 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -577,6 +577,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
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
@@ -586,9 +631,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -600,7 +645,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0


