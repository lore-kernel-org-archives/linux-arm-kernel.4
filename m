Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B98606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUmlwMF5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6cZJU63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=; b=dUmlwMF5EkWwdU
	O4omHO2BYb/ypiJuKTYh7+zY0prKbgIm73b94StuWobWYVdvFlQckBAgWdoxD/0NyxM2p6HL/FNmK
	WdZIwTGNibg0EZBKefVc9H9bumvrTzLZs8IhdDjf/qTpDeje1ihSEeCWR9+nfgC2yOu1wuSiv8oB+
	UaU6zn4K27UU21pE9JKfYUCLlxFebjMSyLckX/Z4OLUVmmBKwNRKgxFeJAEzIG4rSVxQjRNSSh5+P
	nvGCiHnp3LBTEcqVioKhwXQo2uhYxQi81C4Jx74HscviyAErIYH+Y1kJ3otu2H77RWNDGBjHuZjAS
	Bb8W3iQZ+n0IJkOkTn6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgf-00000000Bmz-3xo3;
	Thu, 17 Dec 2026 18:58:47 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgc-00000000Ble-1CVx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:43 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-845788309b4so500754a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533921; x=1798138721; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=u6cZJU63g1MKpB1ZKMOuTCx05qkR1hCh/Wb6/B2ZLzd1J0qRqoFP+47l5wosXk8ZvS
         BbK0feSp3n8LxZTLqnSTbxCOctsGhsVwWRU0UpyrS7CJMw+OU28QxNTKPQvdNc2Jg23/
         V+WUVzsM7QYm8CpgExMNyRhsb2NFwSa6CrC5jjl2TBvXc+RWEmcv87XZAKCTeJzeUng1
         H0PV9EuFpMvMQEERWrQbDgjYQ+kSAEmDst8gH/hsuK6CFUqMAwjxOobDg7zjCqRetUm9
         jIyk7NMgYbxEfCdDUFm6IeXUQG9tB2Z7jVdm3abvtmdrMUo7R4hpeT9Vh+DAaMO6V5gj
         aEaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533921; x=1798138721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=Pp5P9MV2ZaOm0xGLAvDXo2isX8NVfl29t/oPpk48aRINSOYNQoQ/qZbs4Ff40ORktm
         BTbxnZFxBuVOX7BdhMF4N9Zxks5PR3sBm2pQT0qbKcJtP7QsZUiqmO7QZ/u+fAT1OV8/
         qTAR5KD39fpJFtOTxIF9b3QzMyeSVslaSq7mmjmhzmxiAgLCgXIYkvgERVgHiVzqal50
         JkhBaGa4c/m8EtuahpJnPqw5KWzp0nug3/JhHbIXGxL/qITOlhgVbwvi6wv6qB67xRtn
         r11ERmzWWHktq902NCzOPKVI/lqIMWmjI7MLa5d9DMYS8bCa++yYbWR5tgvaLlLdrjQk
         rcEg==
X-Forwarded-Encrypted: i=1; AL+hErGKl3/OXDInV7UvUiZ3Mw59XPvjVlcTotDbWC6EiGanoF0Fh/QkFNQfCbYqhcBfUuMxK3U/DTLtp59Zc5TdLPFK@lists.infradead.org
X-Gm-Message-State: AB4q+uH1khCnADTssEaDL43Ah3Vka/X3GL5pvuIHdtsFsnSnghALDinj
	UkDqsRW5VzpfhXM+rTuDm5/v32ywHjxKhxCkdfCtPpWB7/25+LEvdPTd
X-Gm-Gg: AZFdTZeiDjYr8St36pUG+T1Rrx0oH6chz6454IowwFwu23WvlzIxzalpEQE+BUSMSTB
	4QEhV1I5Win/f4rfV3zjHa1f1ifCqxOv1tIqVQeZm0ijCxpA14e+zJdNhypOS/UBagGjqz1yMQT
	520gjFz9GhHg65bTRfanW1WaTKrHIJizC4M8iXxesfjXVQ/lch1oQxcXrblvm170xTKER0XchQ9
	1MZrssxAwC+xQF2ID1vHcJ700GYreBAh6gmjYEgHh2XlwUlKQ0Rgz4o1JxpN4B4Vp5MPCSKPO1e
	RiA2B85mdr94imzLCkD2dpF4uxwsQAHKWKvH4lHVEBV/BAcct3uBdkzCh/wuHM1PXb+kbj9kTbd
	EeKCKDzPcaDSFcSxAnK2xxHHVKBCJidVuWorpocYhpbEKQrJhUrj4n81Csvgf9UTvKndr46xf66
	vC/XzKImQ8AO+dmkSsbDY4rxmb0xBd7uIdOCTzmpc7RM8bkehecc1pq5k7zjb46CD4RLhlIqBG6
	RaMwjVnQ9xf8seaM50VjGMj514SduSI/xqLexQAODgstcIDSCBVjwPXczufnj86OwBbtMOoh5d6
	b/Hac17rb/tL1CkUng9SMy1j4/0NFkMEZsPp8JgoB0xz5UPPn/wrxtzyPv8Udn5n9vKx5qaCMyR
	aIk/1Cd0tbqtmW9r9RuhNlOKqGhgRL7Kuh4UU21ZCTherh/YyKAG+RtaGOTafnJZDG/hEVMNw8D
	oG7M56d6RfavrO9uMU/ruKVSrMSB4vtMGT6JquLa8lMUrWYRG9NnsIi5Y9Lso7oK4O2fp1Pdm6m
	/I=
X-Received: by 2002:a05:6820:1393:b0:729:a3d3:96cf with SMTP id 006d021491bc7-729a3d39dbdmr3418eaf.62.1797533921187;
        Thu, 17 Dec 2026 10:58:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:32 -0700
Subject: [PATCH v15 01/12] serial: 8250_dw: select port setup through
 platform data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-1-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_105842_627525_27B164C5 
X-CRM114-Status: GOOD (  18.01  )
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
 drivers/tty/serial/8250/8250_dw.c | 46 +++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e4c46d976d7c..eba531b84802 100644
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
 
@@ -622,7 +622,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -633,7 +632,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -666,6 +664,33 @@ static void dw8250_shutdown(struct uart_port *port)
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
@@ -800,21 +825,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -897,6 +917,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -908,6 +929,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0


