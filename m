Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABD8606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvXl4BPv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xhUMtYkD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=; b=pvXl4BPvuIzAFb
	3n0WWJZ/A1tJ3/qK2gwbjWQj2uMGbm4XKv6gXHTWiyTFVL1iSYjFZPB0Te81JJVyqQI2EIS07y6Yk
	r8mMLN5YJU8uDeLjiWl2Bjcj2Q4niHYOs7LhWnHtpYeT7GMfOZLt0f3e3OrASBvdF4zrmMZvuvtJF
	Zdtm2AVWIK7X8hAKtx6JNvOARMRnQHRvi2BlEKoJy4SqjBy2FqjqTJp5Q0R8VA3E2NP2eArr3yade
	/mn4C40ylwo9DLOH1L4zyoVTkBayDejvz3caGxdxQvPZ4VUyQNlTEGUFhxFhCQfyBkiLLRB/SPyeL
	rc6jjTZtY4kJfIP/XaBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58S-00000001bAn-3aD0;
	Fri, 11 Dec 2026 18:14:24 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58C-00000001ax6-2LfD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:09 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-8633b750a12so687814a34.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=xhUMtYkD5p2uxzNnWELkrAWIprd/B8LBaO6mC7krarCLDlGWFkzdIs8LHw0KhRKHSK
         eTRQ5GjBkI9AlfRJOyVE1rjFzpsw+jD3UC+EEuR9o9y1J25B8Nv1EfgwgH4hXPxco3V8
         p6ppklniPyZgqxjPRSClDIlSTDPIUdeNAUkeB0vYHDkAkUOXZW/7lSdgi4fuPYKqdj2p
         swaT4bHq7mam0DWyZCgXhWcAkJEPJpKvoMWoTk33vCrJ1+0npX3SNiTL8hyZYAwovISx
         ustBA1xdI+GqrrYN97VGNhWN6Agpc3YA88RUFIWuLy7/FDXU8YcbxAwyf49h0K1PutSN
         3y9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=iKG3YGd3NVkQP9VaqPcu2vsaKW2GaVXeSVLfKQmUA3u8wv9Lbnj1lsyAKerNP2qsxQ
         lSB7JzITYoeEON6fZiVx1CYBwc1iw2KUz5ZLu72vl2pmIB30SSHoqwAw8N4WZlbb7H9H
         5SVo0zzWaki6ZbbRXI2JvjNaNYxJXsBFKsNr0TCiWFJx00w3bnAhQ/JoGXnT0HIIPOoY
         wdqqB6BlSyf8lg/rF2GCe/KRkgO1hpdPvsuCX4fImO4PedXblYKev+jMtK2aqrrGvuWF
         EtMIXi8Rw4/SNPjLHe02YNNpMw8VcweXjfYN2pPgi9XgzldP96PnKjxOtkXj+iN9RJJG
         zFIQ==
X-Forwarded-Encrypted: i=1; AL+hErHXibTCmQVSmMJ7pw72JBhczqPNeZsfiavUXPPtg6DW3N+HXHc4MnPFshUy14HIoEEXUxPqF1STAUdaKN2DWbqS@lists.infradead.org
X-Gm-Message-State: APuU4Z+JpM4CTHnrBrUCoppFPDNxxULL0lXjQbLMMqD1/gGJRHqWDGjH
	ISI26uySCkpT28PQDoktDdNTJOjUt892duu6wSkBnMFgPgYfz9zMYYoJ
X-Gm-Gg: AZFdTZe+970VTOEHRlld0SASq1AFRtDUOd+0cvsElFT+BRsxMzQEQatSwwRrEy71fYK
	z6XpMrOJwx06t2Hp6Gg2iZrdIJE3YvwUb5AAczKgl4DsA1UZ78oQFPdvrP+DW/Yxvotn2itxb/z
	THl6rXgwMJiy9WtKO2wbiyfvpD61MACLbB1G2mzDgjE8WF8yJtQ7P6gaeb5FQ2aaPruK7m/6KfF
	azUmYkxODc8fps+1+F8PzQOcGetx88g0AwvVPgzKg5BBg/0qN+CkwdWzpRkGPxCIH+YPxwYRN7b
	LfASlCurWnHuSBNRHXIZsMl8YU7/GoPBM8koScvAQfN7b96KLtE50xgSm6fbyNwVYU/6D+lQNYz
	HBF6QPu2ikrrYOgjPSm8p7yjFTtGny4pvoHuWNN317A7b/D0zdl3ZIEn9iYSKt19+EX5RJlmLC7
	4wvjwck9edH8vFAfq1WYw5xogggVWxPDk+2qMUBto69um9K/K8exhfQvZqIQwi+a8YiwKDu8OJ4
	D9m+KukdZYo2TYiQT/Cf3VJjariynyZKADQWJUfbpDLBQseAp7saXqQ2gL5Y2iDKBbslKcxIGFU
	G1zivmi8Y7jPObpbfsEKIID+ueRYUyelCPsCp2w+2zGpQ2wxYhXz+HJ1ui/C1nUHAw4+wmAH2Se
	8WB1WikFJWpBW3rWWy/xy+DVpNDYws0On015vsFlYqOGS5jwCSFXWVu9eThOaZQ95gauF1EAzlW
	aUvEXo3hHkGfYyn6CjAHJd3HZNIQWeaS4FwI75v+49a2hkrQIDQxfQyAB9/Bl3xSXwDMq89eK+A
	fo=
X-Received: by 2002:a05:6830:43a5:b0:864:4a00:97ba with SMTP id 46e09a7af769-8645be1cd94mr3771969a34.2.1797012847698;
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:59 -0700
Subject: [PATCH v12 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-8-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_101408_622798_96ADC01B 
X-CRM114-Status: GOOD (  16.21  )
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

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
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..48f783651581 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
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
+		return ret;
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
@@ -882,6 +908,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -933,6 +966,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0


