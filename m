Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F703606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pQV3907x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiLwgICw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=; b=pQV3907xFywPE1
	LM7UJbE+x8qbwaXdDDXhxX82sJ0e/nl/2XVBNeStLOsxnjDQpbdbVEBwaHBbrRZ2YaH7Gl95Tey57
	pS5xXzK0x9yEW3IicvB/y6fChssbQCOnlM9uSEw3UNWX6mNQIPP0cJ2mR3wTwgRShA8YirwFW/mzg
	fC8fLLS2OqIYbikbcyiEwEZZUp0id7+DduYk3GMo/pOowhXcKz0VZy4zPsPcIAteURWXyx05RVtQf
	7PcR541Ija/sSNT6rua7l/s3kOqlXwZaen7RjcY+7/pCUOek+j3L0ZcT5DFNlcxtyBvRQ9gY7Bl9l
	f7e3+blCW+a9Sib2NjCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblog-0000000GiAu-0o66;
	Thu, 10 Dec 2026 21:36:42 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbloZ-0000000Gi7V-1Ew2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:36:36 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-71c3e90bf4cso234630eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938594; x=1797543394; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=xiLwgICw7lPIyv6zl/n1r8ItaM3N8MhsHtjSxxSL5/WG7lcvNmGp5WtNk9fVM7xWpv
         vIeqg1YK1JcBX/XlNPpQj0UOHoNKF69AwZuanOplHfmZ+ArJ09eJTzLfCH8yEoMe5Jc4
         fLUuZ8Z62l9ZLarugPoYFMCEwUTbxrDVO89jTZvl35jTfJPNA+Hei+I6H3h0PbqMg+J4
         MyiNFyPtNqIskOJvjnyOJAmaSrvggK/r/nmaGjC1RJHJt4SlceVh7tgjDHoCeNAtmtFO
         P70DW8B/Ox3JnPYTOQaWuFxXpzfrvN+z1bbJve+1pT2AIz/hP903JPJEtzUK9ryipSFe
         qXiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938594; x=1797543394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=k6HLWNEgJvqt1bSK1v9vs1fouskj3OFszeWuH1j7kcAXtmR3LRzeCcrkmja+rVnKs3
         BZtxX3FSZ4TBo/dapND6hCsQ/ob5E+TYH34Jto05hCioejB2XJd4/5SDY37axSaCbvq+
         sO+F1EsglrdEUFnYEK+ScSFBo0lUetSmFO76rQ2svoICoxGCZ1qoC/exQCc3ZCpPuVQD
         rB5dzqaMbYN3PKiaIeVxT6gGfpfxxs+GkySuVX//66+mhVG1tt9syJ6f39lOEPJzxhme
         aY04BxgkeeZlj8vi5oWknoEDixuN+gQEYQg1zUG2jxS6j6Hk08JbCmhV5XnvgPMWqmyM
         apMw==
X-Forwarded-Encrypted: i=1; AL+hErFF7BZcoDC7hXUC3/6NMze3FhNfGYqiRSzUQrIOpZ995MX4NtZBmTJX53nNmH3A2rIDrLHaYDgfl1KhYpvKftIn@lists.infradead.org
X-Gm-Message-State: APuU4Z+TR/4u7hXPS7Z+La+WWQdHIRjsFdubk7CgvY6yMcXkcJ3Eh/dM
	C89Ihm/rBCL1bX/98LU0omRKRmt/4Sr6+abSnlo9OTUqN9Eljz40QLVu
X-Gm-Gg: AZFdTZdM+W60fbdpbI9OP+zbFRcBw89BnmlCPBcILzFff/WdGYk6P2Tawz0/h2FDxFy
	kIYmCk2yaCOHGdWOxTRcYLLDfcyU3cUpEOI1Y6Ct331y08N7D0d2o8g4Xow9WG2Cr/pBs5YNfuE
	beYPmGOsetbYskN7JwJL69fCyp2Uy83ukyAKF51b0Jq51wF5agUxOA8+3zWm50UzJLiF0eli8YL
	UX7NjfdWCK6Yvb4i3ZkPQDAOVL/KnDK03RNmsk4upDtniZb6e+yvn6OAt6RYENpyxQPAZGPYP2c
	plvQM0qnFfJQcWwMIcBXCluVD9RHewt5Vbx/7VrJQ4y34Y3SKCADp5jOublu8FcX8ESh8yISfse
	ugkPxfhNF2rnHnoLJwcXs6OYgzKu2xG8xSlDMr/XxMWtHPTJCMM+pjesFi230gPRQWr4D1HBEjI
	wB3O7ycIww4Do3lHmTKpG9G4YVlnxpMWkjaglVmdb5aVn34dVRxLEnMAryfCkchAacMkk/EDUSO
	NPNo4DhtPkHaSklfz3mS2QvRyQ+x+nOWRTkJ28TCe+GlMxE0lCMVIaAVJxQHU2QJccNdaPT5dbN
	o+VU+qSeaKAjNo1iSAz1ZG/Npt0+9NhLS6G3Ka56xTcRamcRTLm9zaWVXNT423DgkjBl1zpqGuk
	BixrF0ZK2DNX3Gsdi/hOvdBsLfXtij7YvGs3RRpL0dpY2ZjdzIBVXlsWtfvH2d7ubzuMWALGMGQ
	kNOro71ihzapKw8cgskplpdwKwIf/ZUFhxsQBJP8ud+rjq1D1Qo+yOd6W1yxTIlDCSd49cT/79H
	4GHuS2A5uGPNvRazLEIqcLAgQ==
X-Received: by 2002:a05:6820:290a:b0:71a:ed81:a2e4 with SMTP id 006d021491bc7-71c4cd5986fmr355956eaf.12.1796938594127;
        Thu, 10 Dec 2026 13:36:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:24 -0700
Subject: [PATCH v16 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-1-1c9fbfa68c5e@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_133635_352038_912707C2 
X-CRM114-Status: GOOD (  17.84  )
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

TX cancellation will need to finish a flushed transfer from process
context with the port lock already held. Calling the DMA callback
there would acquire the same lock a second time.

Move FIFO accounting, delayed register restore and THRI handling to a
typed helper and assert that the caller holds the port lock. Keep the
lock acquisition and shutdown check in the DMA callback.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4484bc25df66..f89eaf9962e5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,17 +1080,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -1123,6 +1120,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_tx_dma_complete_cb(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1159,11 +1168,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from omap_8250_tx_dma_complete()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * omap_8250_tx_dma_complete(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1202,7 +1211,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	desc->callback = omap_8250_dma_tx_complete;
+	desc->callback = omap_8250_tx_dma_complete_cb;
 	desc->callback_param = p;
 
 	dma->tx_cookie = dmaengine_submit(desc);

-- 
2.53.0


