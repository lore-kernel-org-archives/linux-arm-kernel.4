Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888DB606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xO0wpsf3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyETNLRE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=; b=xO0wpsf3r81bHO
	iMezI/DPEvGIHoxMPgqSo4U/8kOo4jQAspNQaFcIBcXYn458pVBkjinENW9mJMUXxhJHGUGllAB8T
	26cgoVuIKTYApLUKkyHPsKxSoUhNh2o9VZvfJhnd3/SaDXVi9bPweq6w62xnXi6erahLsdtRmWfOe
	xGgpUhw1bKdyn0oLK/U4X+Kl083vk7za4ImHzdRzyRbDnPJmcn+tXq8N9DoIWez18AS5uYPWhRECm
	eVDRmz4V/9lqqetHZ4NRW8Jv+cEgh9ip4bTOW99YkAPJmz8rzTsxiCm0JsJpnSzvNtqK1QT5BPI/W
	bLJEiGB0IXtAlq2ASeQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbP-00000007GUJ-3erM;
	Mon, 07 Dec 2026 20:46:28 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafbK-00000007GT5-2BBH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:46:23 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-86408192288so201850a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676381; x=1797281181; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=gyETNLREhQ1Oxr9e7WS1Qp7rrd0YeSONeHHCA34r/YubO1/T24AHaAvkRlNHh2TRCM
         GMHj3GxOPWPAoF87qyA2JrhObZpjfgRewFdXQVKNGsPgYVwey2LC7KJvEnfLHyD+OKws
         vgULfd2TIyYVj7oUP/NKEyRZ64LmIVHJmolESDTKhO5cwQJPVn11xxzZ8Dg1V1YnVdEv
         uKTu6W/uAWy5xeCsSJHyi09rsO3vZnXCGarC71oecNtXckz9PyRRbBWLGoZ1Gef/BiCZ
         USq7lLxR2F1saapBJoB+YS5riDD9gWlbU5LBMJtu3ZnoupY2IfpVDHOM01jRtMydtYt4
         gLuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676381; x=1797281181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=XmoVr8OF593k/dA6UtRaEElXk1I/mB/Ew+EY02ykU/eAY88RT5rSZZiZuMVir1E/Vf
         TZnIrN1JhcO557lRAu+eVw/VB6B8uzZQzLcZqit2P/tPi7wKn6rKhe5XGCWML8KG4cUX
         Q+qxzUVFdag0z0k1TDNIFvioMZ2AasyzAPa/2SSAuFcQkiKznkwVckBU1eDhuIgqST5f
         xZV/Jh+znpc6RX2VYVefUF1CdjNBj0I8u5Dk4Al1rUSLuPrxL0irSssXnt8IXBbYN8u1
         bDkeEZH4AEIe6qX1tt0anNlpTuBn9BTFmGsWqXo3dYHOwRv+16lGwrq+m8ZxvKyl0F9P
         1FvA==
X-Forwarded-Encrypted: i=1; AL+hErF4e3Lt6JsbdvPs16I8vT943DBALFXkr6sVnZ3W6Gae2vsEwG3Hjs9gWcDWyN16ScJcyDE38uvAlEnmsxQxmZrb@lists.infradead.org
X-Gm-Message-State: APuU4Z8RO40d05fIOFgjHHtq2BucWonT+iCkXuP1YvYeP0zXHyVWdTxJ
	0+XVOeZXRba3hmBo4PtVF9aZEF2c3XF4xaLTRDfgPfvEties6MU0ZiUR
X-Gm-Gg: AZFdTZdMviUF2S9M6OBV23eueWwp5aq+YPzufF/pv7OSJM+HNUsQlUgvWXAaqTvKqux
	S2vhlnMnfXzvVYnJx1LxLlE4JmvmOJtrdArpAlB8Bzd8dPSVkZrOWI/DWEmjDhgbluyUMqYI/l9
	X/hnzdMXX7bAOweqyXvxg8GzrDxoKny8Hix1CB8PDH9v4UGoPhxPrNiLmIwu02Y7NzWl/xzNzA7
	XR1hY88PAlBhh8HZ104dBYyjF20GKZgVdmbYBsjd3AyP+snhvI7FdYVrkvVPl+6bYdfoCQAzoO8
	QL5/cvIAgLo6zhi9c6mrDCNhEeIWe0MSD8/MHKgRJRk6Or5BtnKKXT5aM1Okn3rXzHfSpvhcU+w
	GaeN2NS9criI9KiL4iFfB/H4fYsGBaGgZBYS+2dmUz+dNDTDKf0OBWC6iKq8bGbismLlkP5YyZ+
	6F7klIuuNzp7hLldUYy7E/x+CuGfP+FBwtxcWcITs0fdjlwhiDaVDIurbfp/b++Uvlv0dFlizUU
	cd4pbzxYo7dLHtVp6SJo5X0p6whjzYJOw2pEeyo7Fox6eg7LCP3FdCszsO5XYFwRKybDJ3J/zb6
	I01uYL6FsNiwtj7TGLIhlRi2pfmIKdJLFZlkDG8hJ4uh+WTcXCe3hPW4QkjnMTjnHQjKz1Zy85b
	mB8qpN5BOyXeorHQPScnKAH3KiFXrDLiTtCOUEeU10P/qZ0n9xYAORAIFodawi5Oa7u4WHytx8i
	rQBGfdIPnlFDfKNcvx9Ka/4sLvf4I8lgv9uDLRQqACY5d9KwHRIz9kh04=
X-Received: by 2002:a05:6830:4ac9:b0:862:c9e8:5781 with SMTP id 46e09a7af769-8642a1eb6famr654113a34.1.1796676381407;
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:10 -0700
Subject: [PATCH v15 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-1-89aa2d4c614c@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_124622_572243_01EA2598 
X-CRM114-Status: GOOD (  18.06  )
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


