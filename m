Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D627606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W+qw1k+M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akWrj9jP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=; b=W+qw1k+MdP2HUB
	CkCbvN28Z6puvOPpRLOH+s7vMXgiPyIjWDygpNdT7gIe8EXRVJhKHNrDgiqEzCf06cTI1/d407lt8
	6O6uKnXHoU9cgOP7vIaKiTvQjZ/FkIBodrBEcpqn8B5B7vSW4sneM/Xflp1TwJKI28tqolgKaz2Gy
	PCAn5okq3ek1KmVd0o23FGhksoW9ALUG/1Ed5/FdemeEwfHYKXnJBFxLN3J8uSu07j6rfDIDM3HUc
	jO0UZzUHjtRekuVtgUkf6fdi3NAi1cX+5hKLWVc9kiAanNQeWKvmm2JEf7dRz3wMx6RMo8c64cOir
	1MgctKZ9WMDX4kHeBPkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblog-0000000GiBl-2pym;
	Thu, 10 Dec 2026 21:36:42 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblod-0000000Gi9Q-2Rq5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:36:40 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-71bb0f27587so209578eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938598; x=1797543398; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=akWrj9jPb2DhYzVh1i3WFu8nNGi3C1IgS2fhE8cMW9HuKRrw5cue170EGF6baJFkFR
         cr5+dM7VDYBhYzOHY89m/pLvWIkjXV/BchSjjEqo8rXxTOx+ICj4dTh5uL0ZzL1O8Gbq
         JRvj8JPfKyuXzKXN4SBNpGcEMjWPd3L2wrbREMObCon2tIeurqn4ry76TwwNlx2HdRwS
         TG1Xlevw8M44/B31PDgLbTuhWVxkjW1GtCUXyNI5ahqRymob7ROGXSH+6bTQQUnGPR6H
         fAjiObUkt9XUDjgNIkyfGcVdEFY00zJVEw4mi9slVBaKukLblkquvf9FitWUgF2GjhWA
         pyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938598; x=1797543398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=APqp7P9GHm9W0Q21kRf2THqO9e1s/zI3W7Hy/thArlMwYh2nUOt6EB6b+toKl94EGW
         j/sK3WQ0/IIDKpFvO44B2lVIiUOOB5B8rnQs+Rv64oH6d3EJmDckZwc+WE3+orALC52N
         l/TVLP7rWXVa4VOJHdXtq7BVJjHyEDq+CKANqoz3TQhhNas7N2s2gjz35P3jagHLGQoE
         +ibfyFIwapdNkvV1r/jtfDqt1KQh5m0m9qAKPlQDf3iWdBNUV4n/ygf/5397jzQDertG
         revoJNtSUlDfvtNpdUlE9vE7J6bM9DSqnFZbSM7qpgXb5BzCqFnBcfEizsUqEx+Bom6e
         kcBg==
X-Forwarded-Encrypted: i=1; AL+hErFmNncOU5Ea5KaL/cSjijsC4VNpDH9zo4ZjdC67RSDMLSNs+LsXfCEOvV04mtzYm2JImj3VjAYAgCAEMx/UczT/@lists.infradead.org
X-Gm-Message-State: APuU4Z/m4C09VpRjxJFAREvK1SCn82QACuOPfEYrxsWJHytyQo/vguuo
	i5bLb0+K/NEPCCMJekyRC1EGOw+xU63s7vXpZ2pLs9q17eIji95Twh6W
X-Gm-Gg: AZFdTZfWD6tqqNmQheCZnF851lyWQiahjDyPH/b+q0tVdqSfB15xmo/an5eFI8mVAZA
	rSTQPIE8NDufolDnK2NTiBCDrgf78slIKnntKyJuF93DeetpDo81TF1XO9ic1dtWDwx2NuZbe0v
	ItqrTFophv0PjAeikRnZCZtmysb0V3cQSdMs9/RcKgRYGAnsoqFLeoF/Fr4JtG9k8XXfKGlwI/C
	pTFcvsfs1paPifEV/CIv4Ut3xGyiW4kbOE4llNCtVt6roaE/hg1p6bE21eAw4DVM9PuUpGx25A/
	fKDMpu75CyJGZi65siUlAbxfFDQ5PkZytmUYJp2HtfyGAahOM57f+1Tp28S/QyX9EvKkmH06meS
	UnAeWkGwsSYO+G/NpQiyYn0ELICP2n6bLgMJoIoqm05uFJ0WvHUOI5rPBrjJiOT+K7LawuxkC++
	I/6uWthi5eKBePzAMWanwL4r2EpZAqQFfD9M6wDeFnYKlbKWqz5Vu3PkgJSspg5550Sldq8DS/c
	H7w1qkkNb4/tpVtsgNLy/I87OByH++tTZxENYW2a0PH1t1ixxtNiTgaPfa06xV4vrto1cmEsYKu
	NyKOPpXu0723aTJPEvJj6x3oxxnuH3ZlSxmZX68bxSd7oCrRMxoDXy1Ef5S+LAFdkXsuHXWguuo
	HCqtzp46lRRV1xvhYmcozkgDHb0nMrSq3CN1dYhFg3GISi+gbc4DYaDz/PU/UDfaCzOC117fXgJ
	rtQay3x/JAch1jk8tdH/bMChPJGCyyh2XwEkIDVKSPUdpZ8YkK7j5Ufx19QkAbSgtX0OtHY5a46
	ekQ
X-Received: by 2002:a05:6820:4de4:b0:71a:cf71:ead2 with SMTP id 006d021491bc7-71c4cf2ae98mr281118eaf.42.1796938598427;
        Thu, 10 Dec 2026 13:36:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:27 -0700
Subject: [PATCH v16 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-4-1c9fbfa68c5e@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_133639_647054_19A64A20 
X-CRM114-Status: GOOD (  14.81  )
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
index 8f328246fac3..a05b5f6fae4f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -779,24 +779,24 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1323,6 +1323,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


