Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D31A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zk1mz6Uy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9YDWJrL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=; b=Zk1mz6Uy5bNkfF
	zbkZfz5uCSHgPNJyVp1jRkeodK6Nqfqn3WuizwXSKRblqhhNm/y0RqvGdpMyxipUV6f3lZAS+2xXH
	cgcBqp6KMNnJOUiq6IimhSNBzG7+svk2q1rQEeLTXIeHNodZ5BjiPAl78QM2Zv4AtLon+owVLPKpg
	toIux7c9I1WPfhiibXU/xavKhy/cUiGIbmgh6A0THXOv9K9xCKZh9FkrxhJT4TpfGzTGmPa9LEUxg
	vj/cqhoOQ6KX9iyHBsz35PkfZm5F5xyRJYoSkBwFhO4MI4dBUi2+TjalBIBZNY/Ar5QrkOY1ItDlX
	XHtDnDh/FyAyuNV1c8/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhl-0000000CGEJ-140k;
	Wed, 16 Dec 2026 03:29:25 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhY-0000000CG2C-2XyJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:13 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-864b9111becso857190a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391751; x=1797996551; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=z9YDWJrLoGBO8v5Wz+TvEL1YkS8/3jUDERB+6jUoqU6owRG1nMxH/FxV7Rj55CHMwr
         vo5anv0kvwVtuxQJOIv6TC5klWIEGq2fZbi8D7/YXn6NpaPsnw+wmJNcbZ3S1A2DsXsN
         FTcsCMUrbm16B9yeq/oESNjhcRSpDJ3cd2F7jLDIyIOPtVYuTHw7R7gR/gWL1V3pN481
         Ov4g0fTn8LxZURz4vnLue3SRTDGO4jfWt1dhFIjIrqPM9syyTyfzAA7L3rFcoEiHjLdb
         A+QUUmDOGgaV2zACLu5oTYu6CV1ZZLAt+s04RqbdXX2cBg9u2MYFofvzdd/4Tan+bGmh
         IkyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391751; x=1797996551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=pPhtLOdq+yt6zZW+rmS7Lpfo6yoyc3hdpV7EXwLvjWaQGzVABiNIXP1IwuaatajV/7
         Ta0U198xq7tfE9Dg5qJb/sTNHmAct08SD+1Wjl+G1nkVtFOkbe3ggxjMdoamOYWbuBVg
         J90OtftwdLCvBfRC1wEnrOL3Cqn48anN5vJVYUwfwAKz78pSwDS7xeWuQmKqXrme6X3Q
         e93DDjR04csZxO0Hzp1Gt4QnzAOrBPdVvkg53dLlRaA7T+Khj67Ii+VCu4Wf5gQFT90F
         Caeulp+ptfZn54UsEqfbtx2ozVH+E030Pna8NJwMpU8tQwYzmEW1aneCyWjFj2HLYnYw
         5eqQ==
X-Forwarded-Encrypted: i=1; AL+hErHjO4cDkVyT3DvRzdeAp56lrSvq/S6si5rwXq8K2kJ3BQt2J+2XUZlt/A6I/QPU0c/MbQhTWzrtWuoE/dtz12E6@lists.infradead.org
X-Gm-Message-State: AB4q+uHT6F2AroUpage+DZZ+p4MKv/9BWgIOu0S/MQMn1d9UrHokf7ZK
	f6HWyY1G7dR7p0Tw+PnDMOvbrm+L+w4VbVxIeqFOwzCVP7nIEJMmdTXV
X-Gm-Gg: AZFdTZfrmXnWXA0p+86tdqGbRNys/ZeZCK1PPf06MKj4bPpjl/WWmVJxJRVtbyOmGeP
	W95GWV9DEmDpoW5ttsK4ZSuRBPqNQCwukE44qkt9Vy/MYrnB8wwtUnShjt8RKdEHbbaeAHroyb2
	9E54DBNr3YCLxofuT86hGr/aB5bhk1flfl8/Trt2n9thyJ/H/FC9rAW5Ho3VI0rpQRxMJwkkCes
	C51YDb21uMMsNZDCmrYRtE+rYSKnsSJJlXsiU7nws8+V5+wMcBCyhFnKpohKpci1uS5L5Blv72J
	HzPAlDVKYa1GLbOhz97cF0Z+GGnkm7Yo87q08WfaF+zb8IDDytYy/tBvzYm14Dg6cOohW2xUy3D
	OLig63NSAFM0SramJsMkxKX09TXcLJqUU3kqY7yROTeLkONIe6p4WqJwSM+tk91xRbwhgfYIfTi
	TuPtNzSfJIEPuNNmbtIOSH50TBqfwfHl0okQTSfwUc/WC+53abQ3Ouyutt4tqmwI4aLTf9By9PP
	4DmQgLGAsFc1TjkbcDGg8xMaCOglOLy9FP2+c7MdqI5/BavT8nllbcdZ2Z0Ge3p/oP1Ke4gySQh
	T3kwHSi8cuoQri+ib24kQI+i6eg4eyx7AeTCTzgjQYvb5r5m6PVS+98ELfcj44LiwZChkRv2xdp
	3+KfDGGW0yYL+qMEgLKZyy7I5sJj7PqyHWfNPahNlfYAsQj0uNx7otNGE2NBAQtJN9MSmrkjZFy
	yjG7Ihm2v0NbmHLZcA4dWIOWAWqBfa4Vf4P2ce8bIIEKzbHB+Roa0pv3aeup0LCmwP6tH4B6Nk+
	7ya
X-Received: by 2002:a05:6830:3496:b0:863:161f:266b with SMTP id 46e09a7af769-866196a3a47mr1698409a34.6.1797391751501;
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:01 -0700
Subject: [PATCH v14 04/13] serial: 8250_dw: select port setup through
 platform data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-4-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192912_700251_B257B8F0 
X-CRM114-Status: GOOD (  18.94  )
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Select the DMA setup helper directly for Octeon and MStar MSC313.
Both skip optional-register probing and attach DMA only when a FIFO
size is available. Keep generic setup for devices without matched
platform data.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 06cb9dec0db6..581643698c89 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -71,6 +71,7 @@ struct dw8250_platform_data {
 	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -83,7 +84,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -655,7 +655,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -666,7 +665,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -699,6 +697,34 @@ static void dw8250_shutdown(struct uart_port *port)
 	d->no_int_count = 0;
 }
 
+static int dw8250_setup_dma(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	/* DMA setup requires a FIFO */
+	if (!p->fifosize)
+		return 0;
+
+	data->data.dma.pause_for_dlab = true;
+	data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
+	data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
+	up->dma = &data->data.dma;
+
+	return 0;
+}
+
+static int dw8250_setup(struct uart_port *p)
+{
+	int ret;
+
+	ret = dw8250_setup_port(p);
+	if (ret)
+		return ret;
+
+	return dw8250_setup_dma(p);
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -833,22 +859,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.pause_for_dlab = true;
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -931,6 +951,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -942,6 +963,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0


