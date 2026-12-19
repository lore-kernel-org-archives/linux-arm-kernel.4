Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532A8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 04:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4RcivNGb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4glz3BS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=; b=4RcivNGbflujRX
	VC97WZyxLTFcCg+8TyUyXmUEP/bSKgEDjCB85dzkFgQMwZ+SohyVcve6d/qd3U54QOVEo53lplWiP
	PTN0Cc5ASkaUQs2A/kYw+ASBq/8M7HQfeJUeYFg+q0Q8VaSBoXZoudoEAkih5EzMpoBpKjtnMrqzC
	55lpj9KtYwOxOfS6CtB2fSgfh0iTCGK+gObPgeS28SDn6h7t7RD/EnrnURg5oQts5EP3c0B0+TOam
	XxTIgxGbUNPDnY6ycjPte49l8jitjFOcehsf8jlrxkl9uKMWLBiqlF6Eq7IYokBRaW73cJE4evrtN
	ZtJo1OCECWNPIKMpTROQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemDI-000000042pD-2NiB;
	Sat, 19 Dec 2026 04:38:32 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8G-000000041Of-30lp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 04:34:04 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71c590bc244so1584160eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 20:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654800; x=1798259600; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=v4glz3BSK7Rnr01hh7udTfDJpZaG5CHHi/qprx+wpJ2MuWkjwQz3GM2SjUl2ktWJlP
         MfbXGStFfeaPd0qx9jZqdJUrf8V75BIIbeQN0ibRL8VWp0ZR4IQdAgzYW20LqAD06oXy
         29QKlLmARWxhkFeY8bQFAVi/sVr0cOOZ1ZIAMv7RBF6Ma8k3fBXhxIO0QGbMqvGzxm5T
         CWKWnlDDItu9Ov1ALfys111T4GudMlFpxvvag1SGJLAeMxRmmkKoCMMVP7RI904uHTwf
         HHgBXEnG5YIVQyab/4nlgAfTzTZ+FwFSuRdajFOIvz1J++YBP5UJUSBUBPPhdWu++2wh
         /rEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654800; x=1798259600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=wAN6qhoWCoFgLofAoV4xzQ/zi3cqeppJVuqmodQ83nuC68AeF6e6VgM/EEW3aIGTHd
         DWNtUo4qFrhX7XfTvF6i1dxogVwQbzqwTC/xTcTHV4o/HBs1VW0wVdrduPqm0HeVcEpl
         UBGUAK7RPJQxqnD7QDv5HFWkVG0eP9Mt4NSsjquB0+HCYR0nMbooC3jwEy6+j19jpQiK
         QCrM3U8wAYdUYb5UyrMovUiu5SnPG57yXOx13Qnwjez6roA0mOQPkpLFex03TSf6fkCw
         ugiHHeYFpoHuNU4FRQShbxoGfM9Xko1tC9h26yDhLuc78wocDy9GcLR8zrdRVXqGehuv
         Ba+Q==
X-Forwarded-Encrypted: i=1; AL+hErGZdLDFm6LbYc0rFvkh7x2xeqMl+wSec13ShW2O4vziB68vhGx5lt98Y5qGXYD8KVSTaM/dwGe/9pST6YXoSvmO@lists.infradead.org
X-Gm-Message-State: AB4q+uGL6m3vSsLc3w9zyu4NALKeh2SorOSexHiP3r24r3RYZlzZlDlV
	zBG5YXLXfrh3Q5QjeFFf5JiVf12P2D6Eb3Ay6VV6Rs/qdJxsTrVis1IC
X-Gm-Gg: AZFdTZe7uxiA1xjEt5/m0Z23n1Cma+G17Kds1raaydHMPsOHVuhDHVd5OzWV7vf6RJi
	UQ1FxWrFG+33wQTwi6T9SbAIaP3Tm/M66G/7yE/9tpp+23fYplOXfM9FTj70fvikup/nLFX7TdP
	1GPougSq1zN6Wptf42NQQRuI/39buNI9Zdjf+IIM7tgJmxtKMgRzCemznyFf0rf9lnn8AvIeU0Z
	53tPL/Nh+2IBw1ZwcCdTqsperdCFqKAL/XgvzzKrVlGw84HQhh1FKRve+rWVF5xoT4JNaLdpmbj
	BziubjrtJ+qHnc4Ye9mq8fw8LYGZVr7NgOlT34ebWOTYqtxjxN7CBOAVxF138TREkY1ChVQU96S
	agcvNm32rJuDzy/CmfQb0uq2PFaqyha0hb/NmJz1nuEQQHjJonGzPpDrw+gmvqdwNruYKn8pykg
	2b0OgAWZrEwdOre1Z+aPnq9t1+jcOPR88Y8BKiih0mRiPSeCIdPUHkdUbO7eniQ1cwnYEYsbjJw
	a7g+J1Kdzu2HX8KD+cS5eTHtVeqmOfFGxhqVd998Ks+hXrCEbiIj5gmucIpEUJ5jsRFeyRmnK5G
	Se7uSH7GEa8848GH3jctAHv9NkN9GcV37dyLZpEtupvu2scSc5LlvKSx2Quo51Y/YKckP4b+Zy8
	QntcXgF0cDVnks9GsgE4b0dlh7GeuaUCFPo/igNVYc8KFNW8pgJtiwDjIff5tkNT9zD1wxvmB1r
	CP3b0EvGzAw2F5b4uGJsJKJIl6+kjZ0DjXDBAytQ/190BofLY/yVcpxg5OacuKZBN01qmnp7zjd
	i4h
X-Received: by 2002:a05:6820:f012:b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-72eca93e403mr295037eaf.45.1797654799680;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:57 -0700
Subject: [PATCH v18 07/15] serial: 8250: share TX DMA completion with OMAP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-7-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_203330_201956_CAE97900 
X-CRM114-Status: GOOD (  19.95  )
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

The generic and OMAP callbacks now use the same restart helper. They
differ only in whether to request a final transmit interrupt when the
channel stays idle. Share a callback in 8250_base so both paths account
for a flushed FIFO in the same place.

Keep the existing interrupt policy: request the final interrupt for the
generic TX implementation and let the OMAP implementation decide when
it needs one.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_dma.c  | 17 +++++++----------
 drivers/tty/serial/8250/8250_omap.c | 30 +++---------------------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 2620f3408955..24e901a9a6e7 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -407,6 +407,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index accdd112bc19..f7117d89206f 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,20 +11,19 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->tx_terminating)
-		goto out;
+		return;
 
 	dma->tx_running = 0;
 
@@ -33,11 +32,9 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
-
-out:
-	uart_port_unlock_irqrestore(&p->port, flags);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -158,7 +155,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -201,7 +198,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 45ab1ea5f505..3039773b1b30 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1122,30 +1122,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 	}
 }
 
-static void omap_8250_dma_tx_complete(void *param)
-{
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	if (dma->tx_terminating)
-		return;
-
-	dma->tx_running = 0;
-
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
-	serial8250_tx_dma_restart(p, false);
-}
-
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1183,11 +1159,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from serial8250_tx_dma_callback()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * serial8250_tx_dma_callback(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1226,7 +1202,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0


