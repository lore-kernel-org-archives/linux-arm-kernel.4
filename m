Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B84606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2+Oj4t+E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNLpLMyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=; b=2+Oj4t+EwqXW//
	tOC4FHuJWkxe4f+1slLun6fYP8yhPH2AU4ncvs/kSQo0FEz6tvWGod75h2mheiv2T5c2cvN/MtAY+
	i6vIuS4hiksku3w1em9yyfkM0zJN8Jy31ITTmj5T/aNMZ5Hs+NrojdhAHM0dr5swC93KvLYaqkBe/
	1ofRyh5JrEShZsiEZ9UF/yJu7Ozjx3Zfqs3tnEm1h8B1nILPAzbaFJxahxm3s6GIbIJ2t93JL0ZsD
	SxZ3rtXPSAU9KlhFfn8s2+Zn2Pjjc9K2y4FcXnQO/Bpz+cSdBVOZGSKkTgk5PCpA0HAJ4+vFpsARD
	sbKBMz/eU+NPMgciJ5kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblov-0000000GiNS-1Ghz;
	Thu, 10 Dec 2026 21:36:57 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbloj-0000000GiEK-1eYf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:36:46 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-6e560e00a86so49375eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938604; x=1797543404; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=QNLpLMyQiz0+pXIf8EXPnFT6DX8DDEytbcqT02kU9lSzCh4Iof+Z2FDSSf2BhGEi4U
         c6I7A2ULl9y0XvPkGPQZqanD7zFDSGydeAd9dF7JsorGZHcqmN5QrtMCf2tp0fxjKTAt
         VEQEE8bnjFdHtjKoa+5XW9M53AuctYqGl/pNM5Sp7cmTSioAxHMy5gzR11NYzWyOPQ9e
         inPymCOCKytZgaadcbzyPP6urCeYJkicqD9WZMA8JVzx4owo6mFRF+DJixCYzikMkVY/
         gG4OjDD8UAwxqrYCoquxUZqDCTZ/4vyRDhSikSknBFyhHQZ9uE1prGIIMjneAhzhXSjY
         l2dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938604; x=1797543404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=r+29foBYIDw/nJX++bDkb8b0faOo0zXZLPdLOj/beoWvziRWpCoCBlKHbRPyNqruqw
         BfEDLPm7SI/QhlHw0kl/DcXQeWvpcLcS0mIE9qt5iN5y+cS4j/gIr88ARVuajy0fMyu0
         4jLYUdY6NBEZp8PNRqTcqc5w4kSncEPrxr+7v+0DdldGNskvIZ9ATw0ghCyN9QnOeUjD
         y5+cvZyPV3ZVfUgIgqH5LjNbBrX2g4yWyuk7XE9DQLYvjAapSg3wNAsB8IiYtcaTfaZe
         O6pM+A+6OmaaKUm24XHhvlZnKrTV2xmyuKNrkbm+4vA2mWcQh/Z608XSvb4jGrqHOviC
         hRUg==
X-Forwarded-Encrypted: i=1; AL+hErE0rur2vhwij/xDjv4YA+F3IRlR3zbVEOoENMH46vpSsEyVvlPmYoG1/SX+sfSiqkJUEaKb86u7ECbPuhlaDY3F@lists.infradead.org
X-Gm-Message-State: APuU4Z/WFcKe1K1pBqBwb/v72Jd7vlbTcvM908lZrPBuEneeaqEZEiGz
	7mYOMCc5UaSaGc3ydJGVHehB9xii8MVzoGeuyYnurM0HJeKttM3zWPkP
X-Gm-Gg: AZFdTZcFOxwhuLxjd5yVaysSv3vntieXtAPhtIb/BRSmNB95mye5wUmG5fx0+BAVfDZ
	4YuOg+krwVrtFC+vlN+g1RHvGFvfaWiWk7tJoi1L68uk8pI45T3zNkZ3ZKGq2f9H208XbXucYs2
	H0+NVWBv249GIeYbp1fvKgd+DQnMpC+NH1TAGT+l5qQRPCu+tcLK1WevYD1J7uKushhLNkuS0uY
	0pVPULshRWyBO9nlK3Qs3FS90JMv4+/sHBw5NuXgg2FhYGbQFLUHTsZv68mlknirTJjWUvwhz5x
	bbwSf9VJGaayYTePZcyia5sFCm1k9k1N3Iz3dks2zXjb7/tqFItpxw4sL99AoYU79tm3iVUZJgN
	iJ55MVPqHNRpCjK6APSuRqYjXOk7yhMpJqGEUI80chmKjaW5RAoL2GWJiDX9vvolfygGmsrM922
	ngyETvUqnhBWzLj5dT4fNBCjWe/RICqn1XZbT6Axs7Ts6qTAHR4mk/HehCYE2A5Wt9UKjk7wOqa
	vs6H6RTG6cWpz3hqBDfZL6RETAJu09VC1dbNPvr9VXC0dmQeVq+3Hl08qCUHI1M1gIm64r7uO66
	QxRotf0y/Q1SQ+iDEXzPGUTwk4plO71zwddry42rPGNz8LJ+NWfCslv8jyjs7y7Edx6nnfTA9Ya
	mUoGIWOjhyPo/VHamA+tZb9Xjisj07Pc4Ks/tkyD4hty7GsrUZ2v2prRlGVpycp4Pp332bsrteZ
	R+TSa2KMERNE33Gum5Xd2MQAVlPm0rRL5OOZNdX0RgYaDCPatDbl5uV1f0dFGBiGPp6YCb+g34C
	Poo
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr297355eaf.50.1796938604425;
        Thu, 10 Dec 2026 13:36:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:31 -0700
Subject: [PATCH v16 8/8] serial: 8250: retain DMA resources when
 termination fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-8-1c9fbfa68c5e@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_133645_472827_6680C468 
X-CRM114-Status: GOOD (  19.80  )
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

A channel that never stops can block close, hangup or system suspend. If
this happens during unregister, the caller also holds the serial port
registration mutex, so unrelated UART registrations can block. Returning
after a timeout would let the caller free the TX FIFO, power down the UART
or reuse the port before DMA and its callbacks are finished.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 768193845734..bad7a0a3e5c7 100644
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
+	 * close can free the TX FIFO and removal can release port-private data.
+	 * Retry outside the port lock. A permanent failure can block system
+	 * suspend or, during unregister, other serial port registrations.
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


