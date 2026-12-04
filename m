Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B35606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=od9pOmi0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=do9KN8An
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=; b=od9pOmi00pJ6H0
	M/URDnhXjjGxvkFFhe0YY1zw0HMP6hqfNf2pxWbS3kk/FGdHAkM5jRY73m4IWKox4aO3zQdEyTQ/j
	Cox72yTwjONKd49weW24q6Fc0bQEvxpi6NeUPGXnVLicVB4L1/5CGI619Mj/CZbv8MgHY0YdjsbZW
	mKRI/2VJPDJQokXyFefHzLsLOFnMnuppBc4M9fSaPlAv16dNiHjnHWbUgkJ5pnak/6/SPZgmKJUwM
	aElJRetOPb2sUtWhsMONlKcivwbSTLNZCtZAv0ZAZavb3pPe9U2/Lq9GlBLj/LqAtGrUOm4R+s3IA
	RUQuJe5zhud0dHp4slgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8Z-0000000HSO2-1oAi;
	Fri, 04 Dec 2026 10:03:31 +0000
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ8Q-0000000HSLM-2btj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:03:25 +0000
Received: by mail-oi1-x232.google.com with SMTP id 5614622812f47-4c5d8c7f326so341077b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378601; x=1796983401; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=do9KN8AnmSQ7zYuDyy3PREc7hcqnEMhcXzBPCnI6eWE2ukFz3dMG7Iue+3Xl6oofB/
         BHXJQGuQRBKrxOHrgJ/OEiwe2BwcswgZ64JKfBzsuY0levCTByk1b8VlmxvuwSMKnReX
         z48YqzHrVNagDk1L68Cb7p1+S49ZYJtdTfG2CpYcepBMvohNRa4aQTG7j3Yw63H9nKeA
         a/uGXwMRHUkH52z1Hhnj1PN0K/5kqgj7PKXUnEppcyoy6b03PWkTx+I69u86WfSHrbIV
         83GBNfxY4+jcT7PpF4i/scsUifG+mBztpIrCIR8ww9kp0ojfvisTrtcJXI5uG3E7MB8s
         uGfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378601; x=1796983401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=oGAR3jRQwnvvQWgZJQnz6fkwIy+Agl0/9vrbxcDxSVBVaKohtK9I62IK5DuX6tZgK9
         2AqTeY6AkEY/hq7+QOmzeH3Bbs80GwXhto8bs+KqzF4LFTjUIFVcgkOLln7LA0f6ocgE
         r/OPxfwLARDxUn54xWNxUfkrcOOuQicNd0yNv6/j7+myLghxZgEQx5dYpHMR+/v1PcbN
         iiTiPMK0E4m7dpwhLrSRKk2L2atNykcAVB1P44iNaxAqDgrwwbLkts5TbNhJUEWYObII
         Aiu11g4YPkoPkY0EDfbzasmW2LZqd0r3FT9kroA8Yg6Np+dbnutAz2DZQZrQpMKO05Ky
         iJ3Q==
X-Forwarded-Encrypted: i=1; AL+hErGTHSQkPX+zG9ljMYnr2SvboaZKB+BA4XOni+i5oXwwLuDJosLZhMqyujdkLfHpqZ/R28ZFd/18ZV84D0Q4194s@lists.infradead.org
X-Gm-Message-State: APuU4Z+zPR6VQDksg+5cYs+mh+rgatDj+5gWS3wU1mujdtbdP5CFYdDh
	9ZH49RmHYhIqwoMBr+13yoB670+BGBTrYPcQdyOhpYGEQRW2UONdo5Te
X-Gm-Gg: AZFdTZd83rmjFts0uHD8hmPDn2nNYYqdzkoCY9h1PyYoZoihx8Zw9D/o6PvutjGbYNq
	pFKhaDZNwjoE22FPDG/gJqV99vysUzQ3pepl6RvXMigYfErZVAwZykW6QINvwZaH4PPWcqJ6BoV
	z97d1Fi15nXS+41UjuE3gWCrl2PD23yQpYARi9fbQVsiqL6Mfu1h4XwqesqNyh7+QPuvH8QikLi
	2qz9wp71dGRE3HHhA2pzHDT7e2nB9ft1UsvnFssT3wDGdNlTLLl90HuI7OQnFKk0SOP9DKzvQZ+
	33b+NCfzpbOwwflXRs6tqTMI69aTOaZy4ZBRm97ur3ln7icUyqhco9tU8TRzJgpxYNupOpAi7YF
	40vcVCiBUnEvcR9LkzpZQQ3SNgzebNkAVKEZBnRTCrWaV3D4ZDrKP9emOvSVFL+fCZysz2j6PjH
	57+7m8ACw2UU1QuwPTbvs5KvkrnTf06Lalsg9ro3kw261DCgt35Xvvugeujq+nnF4pnB0OqETBG
	6ENvf+oMTY5ahd5QOsym+n39tywyJqrMxNIvSpHtMl4XgZa/YegbM8ZXttvZ/HspAVmTElwIvr2
	oPFOw1rz4f7WhdNzKxDSrJ9DXAXiuvUQhf8bJhxobLzhU8QN3k9ZUdp301B/v4cbstDQTG0rSyu
	EZwuANiMZs0WO/ClRi9nBmbciSsg5Au3YVk03DQCMhPiQadifDZ9Qg6LTJsSKEKOi6qV6Rv8/l/
	OgsEKe8gmqESUROXgmTNi0E9ic95n0N3XBsdTdHHsH+C2UsOTA19SH1+g=
X-Received: by 2002:a05:6808:c168:b0:567:f784:f939 with SMTP id 5614622812f47-57f2080c652mr1167827b6e.51.1796378601345;
        Fri, 04 Dec 2026 02:03:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:10 -0700
Subject: [PATCH v14 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-1-b691fec8097d@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_020322_697799_43D626FF 
X-CRM114-Status: GOOD (  12.79  )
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

Separate the port-locked completion processing from the DMA callback
wrapper. Keep the shutdown check and locking in the callback, and retain
the existing FIFO accounting, delayed register restore and THRI handling
in the helper.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4f672b037102..d18dca27a4c2 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,18 +1080,13 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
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
-
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
@@ -1123,6 +1118,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_dma_tx_complete(void *param)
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

-- 
2.53.0


