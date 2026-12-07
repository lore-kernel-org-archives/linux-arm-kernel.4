Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D5E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wU+il/I8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4rpE1rm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=; b=wU+il/I8f53Sez
	S292dU/AEiyKdZNl6d87vTdMMooEG3oxclm+43MidOSknWZUTwBrT0bd/T6XulktuN05Fh+CiUKqp
	Ai3C02P6zODodoznHI5QQ3lJMBsHC9diPloR+S38j3QfdnBIKENz56nAZ9obu3lrIkkad6X0HqeJw
	DeKs0BiTvYUAoW95AsGSkBz1UHmFEGb7Y/IDyd3UfqaUJIB+dYsKr+EtFzo+WNRvlLUFnmNW7/m7Q
	O+GZBmdZets8N16ujA6Ec5Cq1DUEbSRn+uWr+14meDtHNdM5JZkmHAPIuLLwQoDC3uXfCYI9BgPmg
	TfUJTy5bL+hFNV1a309w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbX-00000007GYi-0c7d;
	Mon, 07 Dec 2026 20:46:35 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbP-00000007GTb-0AGe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:46:29 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8479f46ecd8so1615223a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676386; x=1797281186; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=g4rpE1rmrCu6Kl9fSAbwyUTDwMyCB/EwFko4RTIeKthczzJjjuA4TrOq3miZX/Kc7C
         EvALjogA0Lke8wbg+4eCOxx9goadiTIR3qAV1IG1l5ZxewO6LCvqkBD4zmNMBi6Y5Xj0
         THxRhmNigmBzV4wxsGpPx5T+7i2fnVAy/GboegFCWRWW0ZJ1p0zyAspxYGY8gCfEs3Fs
         B4nFuiHhJvEEo6jpeFqP67gafYVeYl0DyWmJQSsPt3qDkKK9igf5huvinjysOZJOnmzR
         R78jmI7cOfml5VHhYhCzv5tBkX8ESwrfrYdsoNwj7ZaJ3E/GSH7YKpbzwpNYoFjZdL8E
         2uSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676386; x=1797281186;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=BFX2h417QUCPeAV1LG6zA/VEuG9Kl4frJvXaDf8PF8TUhr/X5IJRR+NT1ej4r/14Wv
         ZMQYQT820Nj5AxMkEX9BFVmCuwf8246elmr+8RBCRV87Kp5fd3v+BFYPgSMx7eDquOg9
         eKI9948cmzajvPOP5Fl7c/0JAf2Z5vIGHBNwdgdLhLNtGyxBw5OEF0xjmZq//6J2Nxlp
         1fBDJQMc7W2i3ewlUzwmRbHtRkgesA5ztLql2bvbLlBnPsH5QKTLziPyszYVJlFr3+w/
         1o0a2hesucNUvoSoLb1hL94zWvC5tmR8BY6ZONr8n7wCXZcKDmVvhsQ0l0xJHrUd0xLR
         OM8A==
X-Forwarded-Encrypted: i=1; AL+hErHI7NF8wgLJwwW9DXL0rDhwKa0UmCTDURH63INoXG/biOUqN1z5sI1MF+v4Nfw9YsGnX87YGTsbqy/hyq0VAcNK@lists.infradead.org
X-Gm-Message-State: APuU4Z9a2sGdvedQ1c8FjcS5uJeSKCN7ug5R+gl1Zy5tRmP3U6x43U3v
	rtFgcXh1MylZH8DrwI0eCAuflI7aQg7i4Q25apEWzuafJIqgwMgqyH3g
X-Gm-Gg: AZFdTZeTXIVQueUITWfZcj25D/xWAWoH1+8pyVKL7QwBl20O7kBAg7/76lNYYj4zKYw
	lpIImdhuw51XPKlS1MvHhYAAYb75/Termca7Y/ZfbrUbqmGVWSS7Ow7c27aECJu/BrDuNii+xpv
	99xZZstCyUfo/UnuUh8rN/VVV8/CzRW0iI1lR/lBTIsSejPKflrhHlIK/wyjDuzzOZQmpV0TGEw
	OJJEazkxKhdN+nmu7qikpYc6hEvD0TJjG1BjqhFnIxz9Xhh0DWLfyF9C72gzqyaNd2y8MnL3WcX
	SFRR6jtg3duJG17iJzS8zxwzxYDYL+Fde9X8pZse8N8C5i9khuPW7lxuFSVYtax1QT/U9L+Khou
	XXAfIzTs4gEtJJruzl4WiUTcAVVRGhrC7IcVjxrcz8t7He/QXCA3+fNT+H2kY/fMyKEdIyBsL2t
	kbG5KmXWfm43pxh2Vsxw9ThYwNvwh8xzG8vSnWLSFARehZc+UgxLBDuj1jUlpyIX7sFp+F3mXn6
	dbBEoTE0WY38PLKjs4eW7RmKLRTkl2VY5zvnS3M0uvmFzr0ldzkSwaUpcksk3PMDacZACQlRwtb
	fJgsGEpJKZeEHOgJX4JVbywOiONaWXVPUekCY0ZyZb5GeFYDuxEeIknm6zs33tPbSqvwAiezc61
	HLVOA6kxG1/e7ajea4P/v6qLdH8iEIs+Zgd+Qi90puTDP6AO3zj6ccDnr5olsTeTzZXsTTF8jrv
	ffv4RJabWYhP03yuAVFjJKd21xFStzfUHHwhdi/80qHgPDFZz86UWxVQ==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr13494726a34.4.1796676385877;
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:13 -0700
Subject: [PATCH v15 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-4-89aa2d4c614c@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_124627_265417_AD8BB063 
X-CRM114-Status: GOOD (  15.03  )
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

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index cb4b95bf7113..66f277eeb438 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -770,24 +770,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1314,6 +1314,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0


