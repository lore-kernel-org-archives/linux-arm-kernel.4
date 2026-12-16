Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DFA606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a9nN4qKF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhWAT7kn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=; b=a9nN4qKFWC0QkL
	Qp/fY2WJjlxBg0+mZ1tCJHvp5hXiFclQSmd6t5U82s646mOf1X1gvWrF2r/LC/DhKC4hsb6SnR/xt
	WylpoYQyU/964klzE9STb7WXoZfJy2dsfnOJ8Uvya7/bXqWdEKltpj6pIaXDwM9pmc97VvfTEtDVe
	8NX51twyTejiL5zWR3wczYfXNCozkdhk75GTGkqxHVrP6/E4QqWRpj1kV26kzc46yRk0AfwsdVITL
	+5NIPk1wi7Hbwr0yBf5a/tJ+V9FGsgpvoODHzjdoEJNEEXGoCQbGZrq+hFTvo3FHdlfMJ1/DKfbDZ
	6o1bxPpWh1Pnhu+Cs0ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuK-0000000CdbM-48pb;
	Wed, 16 Dec 2026 05:50:32 +0000
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuA-0000000CdUp-1GZ5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:25 +0000
Received: by mail-oa1-x2f.google.com with SMTP id 586e51a60fabf-4877837890fso871318fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400221; x=1798005021; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=XhWAT7knaQ+V08LXlORN18ovxC2ZaGNzpCxEwhPn3UYJm5D5DvdbmBtVpumObjMPn1
         +GYnCmISkohOzMEgvgmugqXJTW55C8AgUR/jJNl0//Lb8vuID5p4oCrJH2qYy+1jJQwT
         WsFAGCAn9BariE9eqf1kMaiprORrBw+LLi7aE8HYqcCl0aAQi6ficnLNnPcq6s9HZo3b
         59OQ5OCgHuIvOf970FcpoY4NB9PNE+S6yvgqpgOp5V1jKxP7jIouMukl+lCvGEPkcFrU
         TxUQ5yydlp5X9Ow7axtBTbR9DJCfJWo01M8L8eesdfAiIT01k59jdCsqaxKdiweVnJ8d
         mwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400221; x=1798005021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=irwcgLOrIWHeo+eGgW5g98bNvytYjMX6ExCIqrq4WB4temxzX0WiLi56m33ojTh+uW
         tYR9xj0xqYnQl7wTM16R4j4vcEVV7ubGIiV1/1wr9TZY6slXMWWrkFwMzDcavaBm8yoI
         EMeA9+HjbHs8IdVEWqvOJfEWP47hVsBduZ9z4WdACehdWDwK92psOA92gt6QCcrhSMUo
         Fv2oaTyCwQW+euKf7xSr+cnmoKm/VUOCGUeuMbJHLadnAkZQ+Sg9FpY9TMFbMUn0Xnba
         7/V9gbw389Dy1RDiQ1KUKmd/aVP/uTlT9Gw2lf3R3TG0H3+kWEyDEa7pTThZ9MrNncNP
         I85A==
X-Forwarded-Encrypted: i=1; AL+hErHbeWVuGnKWa2m51C27n/8uWlYaxTNRSVpLuduiCf7UzTwmF2dsiyYMDHRvqWjd/7I64TzVbf1D1G2NxSFdvBXP@lists.infradead.org
X-Gm-Message-State: AB4q+uFs2a2+EGVXyEllZjYutX5MxPrw4YI0wktd+2QutkldtTFulWAu
	+0mZVD7uRXatAR5kK/U833e5GHQG0wuM4t5uzvld1fbgJfom/We8gyDq
X-Gm-Gg: AZFdTZdB5up+lyk2+TsGxGLKB3Cza/64Dgc6KpVnITdAT3KpltFVMw0t+PJD0CAsXy8
	WrkPnKUmTP7szE+RrcBoNoKjMt6+W/wPnjArbwNqhZt2JBhXlhgW0JxdlqGtrXO3REkZQEl+i3y
	v3eP8Rg+dDUVJku7S6wztzzz/O6pD3YXMiws7B7+ID3jGuN4RPhQ1PEz8Qn8IT6sNsx+HYSDM4F
	KcHMhWchK9Y4YooBT8923pFH9QwuaZe7KyMiXAPDZY6SjEOWLM2DD+5bWoAWlJmUQmo4VWncK9O
	UsYecc2yINTguB2om0ENBRRgh3HweMN53M3tOfBoH/G4R9N8STmnZM4GyQ/d4pGNFXsGVujp//W
	bSo2xjdXI+18YWV0gsX+riLwE3KhZ4seyQeFv5MJUxYuw/58nuzwqybVUisulnFBAW7vLzoLC4h
	LS4m2fNuAcPEzlDOUh6ji3T5UNTq/5Zrh9v9SgDAzSPB9pBpZ2nJaTy4oMN+3VgCPe2+/+1+6cY
	P7oSXN6DYMoniw19w3KTrfKtTjWOVLxTdxwOb2gQYjxLamEUmlcSaXLhPOvliSblMTIv0565K7O
	ygoSDZsybZt+YqI3jdgxDfA9AZBkg+GcGbWbUchWDFAm1Hu9q4zY4Gt85vkKvodP0inh2zR/sR5
	y9DkNFf6W6iY6GuN7nTUrcP8qbBailUKCORtli3J2sK5RDjjOZ78BEvR95iw7ZCkuPHNGhmiHgv
	/z4qIwp1BbpapHz5VbAhJz+C5p1WYxCSnleyaPepYmvsH1WVd6W44NlFXajXEHW8pkb65gZOeze
	9e0fcmjunFsow+qKqMPzQm8
X-Received: by 2002:a05:6870:d108:b0:4d3:7a7b:e1ea with SMTP id 586e51a60fabf-508bd494c26mr1909644fac.5.1797400221449;
        Tue, 15 Dec 2026 21:50:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:10 -0700
Subject: [PATCH v17 1/9] serial: 8250: share TX DMA completion with OMAP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-1-24b663105f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_215022_697310_CCA60A7D 
X-CRM114-Status: GOOD (  19.92  )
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
index f8378c4b5195..38cd4613752b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -381,6 +381,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 0ddcfc17b004..e3e99ea5307b 100644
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
 
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
@@ -137,7 +134,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -179,7 +176,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4fefe3e30b95..7a1cbdb58e92 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1113,30 +1113,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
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
@@ -1174,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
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
@@ -1217,7 +1193,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0


