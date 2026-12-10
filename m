Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E6C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vbPOWvYr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrJprtIc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=; b=vbPOWvYrvvitJS
	uHHf1HGlVscvldM0pxRPmQP5mRBTtuY9edR/vL29tWdWl2JU/LISVVjHcG8ZJbdc8Sg8U/U4ZDyyn
	UZNpY1oBEGT9CW6YABk7NkXvIbOGxoIFpNuqawonINQi/lx49vmTutUvaOfoMK406zNPaq9asoR5R
	oqD/5LnPk1nHesPwTPBWl6wlZnIRHv8bPgkZgOWq6iZwCqj231uwUlXwfygGgIVXeDRCqjedMObKa
	kzSKuLcHIqgZctEdYlTu15hR5qldLtahvqAfREHC/J4FkhrDe7yAbOsGrdspJShM6Ffk7olPvCkxm
	FyHBTjzM0YVRuLVD+cfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNr-0000000EKA4-1qwI;
	Thu, 10 Dec 2026 09:24:15 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNd-0000000EJuR-262T
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:24:03 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6df5e315bd1so1747241eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894640; x=1797499440; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=OrJprtIcrgzmrBGf1XZ+y4M84beLhurFAU628I7d6N/rCC9/otNaxeq6DBLpakJy0Q
         9UXAUY4lX3XBmuSsKRzkFSYu2LRWN+nRFU8Wcp6Amp7s6IHkYUAvWM5gcezDqP2JKDLl
         8694zf6nRKOazrke+QardDbRJKh/Gr5tShk9gwJ/oYZuH2YorH3F7F+ETwWUYFryJFDm
         9RVWiWhWv00zDnpfKIIv0bnVU3v8kWEXOPTMGh/MVip8jwMnPfmcCZdd47Vizue0DgT5
         iAKFfrEqTrAuJv47LpUElQ7z9FCQiNbBeRf0oAONv7aNQO5xvNrnkDFlJhrDGTYbX32+
         TsMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894640; x=1797499440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=L8p4ySNWPPQKdh8UEiU1BUkU9sbJ1yGbkHaRD+kMtE1wnYo7TgY9PHGF+9RsNcXxGE
         wzDVrUb/jAV6T0z8xSiSS3hLhlA8Idq0e1Cpb/L76A31sCjhZYftSIddRUJHAC0DRTz5
         HJzSv9ZzBGQPw2psSSXhxD5mr9R5cAvepgF/ZG4lOt6qrYla4P153gEnSOSvifxS8zY1
         PfTX/c/ZFgkZ9cn0OfD8IUFhaSyWslp8oWDpuwrFqG2Qugkgim3oNEUZn/zNp8ELrVH4
         8rA1gaFW5Eyhg1t0mhdQtnoPo00E+I++8fkRcMP8eeeJdOZ27dFAumZjoI1RbJ/kAkMV
         yEvg==
X-Forwarded-Encrypted: i=1; AL+hErGVgd2Xdu6JDB1KtjDdufa/5Akm5WrRcgEfK41mfWMJuyD5f3ysdq0FbnRWJxoQupIqNVF14PfYjr1O8K5G30QW@lists.infradead.org
X-Gm-Message-State: APuU4Z/DfGjXvr1AGvJPMBIowDRM7bEGDA1TzoXcqWF6tHAejAEn3E5P
	/fG/Va/1thiaQPTwrKiWCjs5+Le8JUATNfny5xV/I+jzqAXNMVPQgdT5Xrx0koxb
X-Gm-Gg: AZFdTZdpui7SH8/TDwcd6cv3gM9BLWfi2eI3Qs1zUxIUwlEy3H3EvB93NfkChLzaZSj
	UFCRZTRCeuKQS7ZzGkq7cSHDE0jLz+mfn1U2KxF9A/JzlXZEVMK3JQ92Htx+8JvC7ST4ZGB4kob
	sFX37xbIML5sM/EL3rE1q0vHKeW3SnCvvt56BpK6jvIVSwzeDyGfnaZnrXKmXwsitxfABLcakzg
	QtNadzRwN3Cf0zpNm1v2uw2iMY9zmPY8Ea1Nwr233ojTuVnuemVD2am1FuDlH80EhsF+vMDFlw6
	bscrHwC3a3jf2sLTyig6adzWnVkdebcUq8Ip6yRf0+JPnX15iQEI2GOCLxqjRCVZq2jkdfDZU+G
	tYIsX0OFu8+sE40dJdZeXEQVT5T8nyAgb6n9wFNfjokaBJ1MHZqL8TEblxbi+4Y8PtI0bKufcL0
	or9mJ0cJksW3c1h5Q19IgBiTzM5xihlvdY7kB+QJilNBioFyIkFeNuuTNsB+55CFIpKL3F2n0Ya
	+Tj+x2yKTNrHnyxFIFmq16TWk5xpI80+Ib9AhgUst+5ntPQj7+CVjcwuvt0gV61A5WL5EaR2wI8
	qXsZ9FoRdtGlnN7EWtTU80A7oEy6DaQTLpiNT2Nq66dBsUtyz4biWVSPOh6pt4WT7CEp4GLNd7u
	+fjn+tqDXcVJgP/HM0x+MmRZ7CNFubMgAESP1Fi3ACwbs+AthfBq84Dk4yPx6DOEOEpy7M9Bmx+
	7F9If8KOH3Lt5S/pI795lCO9WrG0R2JL3e5YAjWL49NFj82t4PYF4Y20/V9ylJGqXC2SBt6wMpe
	aw=
X-Received: by 2002:a05:6820:f02e:b0:715:21d1:b70 with SMTP id 006d021491bc7-71c2954d6eemr4578872eaf.4.1796894640204;
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:07 -0700
Subject: [PATCH v11 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-8-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_012401_577432_D8EDB492 
X-CRM114-Status: GOOD (  16.40  )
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


