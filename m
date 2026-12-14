Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F091606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/bv/AkW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3v693kh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=; b=d/bv/AkW6NKMLP
	e2p87PCZjwkU5X7X0PaqO/o0KvXOezo2KMCw7jBXplK3OGA6XDgrySq2tTxHqL9edQh5vZHzYZ/qN
	jrud3aQVBq5r2Q7h0+vVgB+qJ1Q7oNcEtn3suzWesA5/iCTqYr5JcWcdQeCrQX0zCVDQ3fn0alVP2
	GHLQyDqn2KGUVcLIXgezVOP7rKgIp0qIODCzDC2GtrJkUstZsrL+ByFCem5s4EfUCeOxVyLJRZ5c1
	pwccjHUha8bQFG7npL6OBhD6a+74VtBtlWw2WSnH1CeT91NdafM00swuMrGIDzPMeMA8BAyDL7JsQ
	36h6Xy4XqD1edWPVETeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dt-00000006jtM-3ZGO;
	Mon, 14 Dec 2026 08:42:45 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dk-00000006jdL-1IME
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:40 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8643d995067so1454249a34.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237755; x=1797842555; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=U3v693khsldkhmSzOH5TefhC7yC1my0iyZfM3E50S/hpHtZ7eqhKAZxzCh5W+8Jj3y
         UcDE2+0ysPDVGqIUg9fH1a97j0/kxBSMa565gtCSzAMrubcIM9vkl9ftGWOF5y3V/943
         cAhf1M9+cLRxZ6GfFwBmMnfSQiiRucP3zqxVFNFjvMt8T6h8bWEsHfh79A/7LKca05lw
         78q1I5gNe4eifTemX/UjwR73XryFSvRaYhj7w1dTunoWmvHqnVLmpdAKVASMBP6bg89I
         vdNLcr/uGObjxLsP+iHAIZ0d7Bxujlk2LNdeJ45LaRxm59GGvo86Yc8ueFw62HVRU9Eg
         bxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237755; x=1797842555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=eKCUtke9EB9kFUvehBc8qk4NTD3/0ArRgQLf8TdMbfDpJCZLvyV9LuMi8lXtTmaIKD
         qo9d/utZYctUWB+zGSqMyRlb4H5Zt0WFxq09Yltfk+QJpnhhmhwELo1dCPn8FApoPFfZ
         e/bb/19UkyvpuQi/RQcu9dWmp+aDrxToBhKP6xIK02TAnH7Ej2r6NvvT8KZgy8VK3TIp
         BBi/k6XolYolJIF+Yl+gLbeG0s34vps27YA8YXFOCfo/kdJdAOXIgviU8X9KZyN6JvZo
         vIPxxnkZXld0ZI4xocJM7OdLPY/sFjdrAj6qTvihmgUqjdIZIdN9B1vXKY1F8dV95v6c
         ZgxA==
X-Forwarded-Encrypted: i=1; AL+hErFjhmq5gbSdqWVmSFx2tv5rqORzWefjSg8t8Zrl2PqLpl4sv+62ZpE4YAP/Iqtng4yysSPrg6IrQ7YWqiA3cTX/@lists.infradead.org
X-Gm-Message-State: APuU4Z8JHlsEL+3ngWAizqi3Sh01A8x1TGLM95ySUQ2rdsX8oxUXAI6r
	8hSLTUJ9aG0YPcP4wLDHJHMUtIrUQwyKmCRanLAl4A0H8qQshSE+ETnd
X-Gm-Gg: AZFdTZcydwsoHfuu0FwXvWSgJ7xQu+sZo0ngMvLVjvaTIQC3VcTgaIdNlgXOnwjucMo
	D/E/LRBVpFcMQR69t1zGJ1vk4lYzUVy7sDCyoIzvl3dbYim/SjAuEU0Sk66cpXzCBmnssVsNIQb
	59MQRoePA2T3z/T+4OaX2mqi+I09df+6isz3I/UIo6hzPJZos6k/ClusJlymMqtNFly3uVcKbcX
	4LgED8M0LPBbhbcUxeZ4MYY2BM/EQEsA3Wr7mO1AbTADSeEMkmjzRnuZlhdWn9RVay08KF/Y9RI
	SIDyeAVJxaUw+gaShuNzADhwFfPvX9sXcuwefG9gNqdPPutGdU3U8vqEMiwW38B9oC4HpeCFahI
	NQeBVt3kB5HKkt17AzJqFgeUf56lMl7bgvoii9TVZ4pS4dk5N+WiBSrtP9mwVAIxo5HI7Vi52VP
	wTTa/6tnUvALKh1If5WjFTHIkaRFZ8uBokrW+h4Fyyl8LZCan0O1bfHl8JqzCLx4N37XbAiP48S
	6qOikO3IzwrP+jhORh0liIu+ZOSi63Z7/gFdBmTCFOSTVTyO+k+o2ZEdmQx/7RMYpzHUwbADvur
	9nBemmYJvVxIWU2fwypbptBNknFJ0mk5WeO5GOAJkp3HMmOaIis+u55UW8tzGyYOPlZL/jkW0IR
	nyaxnABBE3J2v5oPEh5cn72uPoPHhoojrF7Ynz+YVMFymBNVtgeW/1D2mSQzX06M9vh4Wmav33m
	gcGPRw9idHSZOBx8SOumaSUOQGL94//mflJONwGnCaefmWmy4sTxCokPYviWFFgjc4HtmGSkTnM
	/7l
X-Received: by 2002:a4a:d1cf:0:b0:71c:6017:a019 with SMTP id 006d021491bc7-71c6017a0cbmr4892539eaf.82.1797237755286;
        Mon, 14 Dec 2026 00:42:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:24 -0700
Subject: [PATCH v13 09/12] serial: 8250_dw: configure the Allwinner H616
 UART
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-9-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004236_405795_DBED407E 
X-CRM114-Status: GOOD (  21.42  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
Use the shared DesignWare receive-trigger setup to describe the 1, 64,
128 and 254-byte thresholds, with the normal half-full FCR setting
selecting 128 bytes.

An immediate termios change can drain TX with interrupts disabled before
clearing the FIFOs to deassert BUSY. A full 256-byte batch takes about
267 ms at 9600 baud with 8N1 framing. Keep the 16550A's 16-byte TX load
when BUSY handling is needed and size the PIO wait for one batch. DMA
can fill the whole FIFO, so retain the full-depth wait for DMA ports.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..43d056349528 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -63,6 +64,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -133,6 +135,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -150,6 +153,9 @@ static int dw8250_idle_enter(struct uart_port *p)
 		serial8250_rx_dma_flush(up);
 		if (serial8250_tx_dma_running(up))
 			serial8250_tx_dma_pause(up);
+	} else if (up->tx_loadsz) {
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		tx_count = up->tx_loadsz;
 	}
 
 	/*
@@ -158,7 +164,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -657,6 +663,38 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
+
+	/*
+	 * dw8250_idle_enter() drains TX with interrupts disabled. Keep the
+	 * 16550A batch size on ports that need the BUSY workaround.
+	 */
+	if (!data->uart_16550_compatible)
+		up->tx_loadsz = min(p->fifosize, 16U);
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -882,6 +920,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -933,6 +978,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0


