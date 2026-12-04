Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCE4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jz6wRauF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIxTQmI/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=; b=jz6wRauFWAToyW
	xyW1NCFH2zNuqQU91xFfU1xN0DhNmTW5wEDzPHg3MEbXYXd2oVCcAf0BApazaSxr4nNKa58wI2PWf
	nlZqMk0EIU/GkVdBss5nMhlmLbS9+Xs/jGmem8U335uxOGOu5mmanRCqRYy1nm8OtC9pF6S2ZCVKu
	xdNqitqpjWOXFr5JQUSHUlZuWPA/PT656b/W706dAs/OFuAtrZ5bMLLlM55ckSIZTzJLuSU3choGd
	+hY2ouKisjWuZZuNdkhHCBOKZsb6kn5UFU2hdzR1PrtOEAX4Gztepdpkq0BBkanOh6JeEDXawRaLc
	sA5I89L11jM8NA63sR6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8e-0000000HSRu-0ZaR;
	Fri, 04 Dec 2026 10:03:36 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8W-0000000HSMZ-2DZM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:03:32 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-53ec92375d2so247240b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378607; x=1796983407; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=wIxTQmI/uN7RL7ZLHjLvMWF6iFqRwCArPP+Kc+GWQaLmOC8vAKqhC+H2kP1BsRR6ol
         AYeifRMzbQE+wGFSBy5sdNo+wzq0nBL5pUtgUYFevQkkiysOwGGK65GLU8sl2DxhXN2K
         nZlGH6OFPWyvCFn0niTiQZc3Z9z18tDcCnE6OUqR0r1pc33vLypzUE6HcLqmmhCuv7fd
         eFMCJn9XIEjsCAVvMenv4Enox1WMGCoOu2dWurGASFEq+gqkFr9+kfmn79fRsuwV2Bc/
         BISRgjl1ys6CVOET86GtwNcsFcPVe4HSvQvg1S70qRUOkttmucmkrphNqbfTxZsrckse
         GNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378607; x=1796983407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=VDul16rit7M6TrvZ/lki1A9hPlbjo9NXkcW5fFZnu6uyxBL7IKM4F2JC5vH2A3D3hV
         wlMKTmR2C29UncQKxUHI3zzQVDUztgz2WnEV4/6/5I9MYF6pvymdfHmTd/ntm7wxeelh
         QOtv74GFnsj8iWN9a9OkeR3ntegvMAhuNZcIlhLfJoeDN/UqO44xgibYjTueLGi0RccI
         X3atqHEcMZ99ZaFNxsO6OIygvTSExCezlZvvZzTQJ6m0XmyJPVEBxuzYizAl9CAwghzv
         6xTJE1NMrHg5k1H1IW9is2rEWHrTxMxvv388MO6OygooUrxxkF8jJJleYy1+WSiDa68c
         yazg==
X-Forwarded-Encrypted: i=1; AL+hErHPrkx2G0oxteZjehW5ivIVTgRltl8V0ouukkou5d9dhhuFvvsnvghpGiF5nVvV7vDLKNqQ7u75vw+UeCng4ydG@lists.infradead.org
X-Gm-Message-State: APuU4Z9CjOXcEvWKie2kBMYVN1ALMsEIR0EFX/+inTiUuH2NlNtN7IGJ
	pDvIClrvfcqHf0dgun19Lp+YTCuV542+QaCYGJkXQ7tEbvoZtnxqtMem
X-Gm-Gg: AZFdTZdD6MiK44O6sHVe6/Cump0oH8ZTefOM3/fI9E2HtI5r76QJM4DaYwrIOVZ8eRd
	2zAWuIrIaKAAuzN8RiSeF7+lSutPvKLUBo5nH5oLmPTAqba0Vxh43EP4tKzHXekwL7SwAZZY6U8
	ATJFke9RjpgSjJlihymo3jUHOTiH52GfdHCLI9IYE/ME7IQ3hQR8QYqvPDwWiVTsM0JmMeoZa7n
	+LtQf8Nh0AyNcdyIZD7CZ0PdeN8XRzJrj2QWC98ugLxGzbWzIvu6hhzJwvs244LvpjB/J28lpxX
	zmZVPP3BxGscjUbthUdXt5CeE8P9IYqRKj4GaS8uRKT+kwQegxtlAj6Xz1JuFPgMfS90fS5Qn3s
	zAZYAiXQsWfoqfKzQClHJmSbcl/62ttLIZXvNAnSjRa9UieM0bQ0q5m5r4CXZJ38ac1f6LQJMeB
	9bp6rbhYf1y7omDah7Q52UNJfJVhJQrlAqKhMsAboenGn6DMzCm/nW3IjIokqVt6RJVn6GeXESt
	KxsWkQ3/ksk/uwJaKeH2LZlitt7q7sY2Jeay3jXvYEgHwkWK7oRcAsZEdGqn00ZRQ2MV8rlODyY
	EOAowwkN6wdXeot0dMYRh3wKIT4mYoMMDJcGYe7NB/5s91MpKpgI/wtHuvp0u8NpmjoOzsmMD3i
	vrK5MVL5sDeonCi00V07qvc4uH/vaRlIinAFuW0R84y6VuhsATFdS5w6tEkGzwOHU5BDCOaOHZ/
	jtVwEsc8Dp+Tat0OxgQF25rLzWjvw9u2m4BqQY1S2TbU8/zzp4nhlMVKs3
X-Received: by 2002:a05:6808:4fe4:b0:573:2541:17fe with SMTP id 5614622812f47-57f20706156mr1530057b6e.25.1796378607229;
        Fri, 04 Dec 2026 02:03:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:13 -0700
Subject: [PATCH v14 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-4-b691fec8097d@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_020328_784388_02CE891A 
X-CRM114-Status: GOOD (  15.10  )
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
index 5e8a5aafdb6d..12a68f295b51 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,24 +771,24 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1330,6 +1330,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


