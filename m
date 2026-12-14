Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30922606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EI+T5nRH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qc5qC0pZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=; b=EI+T5nRHTg642B
	WQHK8hwyFpO2At7PNslKiIIhRDqqjL/xcTvbyi5CdOwAxPx73M3kuxIClnzrBGzeCT8YBSz/JaXd2
	8kynIafxeW7tjxx+JTAot9DdmT6AuC3NVfymS2WZHrYN5jFmDUE4iwkWKShZcavO+75RN/A6hzAiC
	h11TavOD9VEDiRV4xDaqB+UjybbZe5bKmY/ksQ8Cbz8i1A9zmog5y0fBfYywSBrHzbqXn8BHyjHCH
	U19xzCnc1g1pxwQBB5XsjicLiCy1keVClKeF8zt/0CfdqZA5+VGkbG6PYzXBzEvYljEU3+fWTYvAE
	wAUB8oi520Rfka2yu84g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1du-00000006jut-2Yfn;
	Mon, 14 Dec 2026 08:42:46 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dm-00000006jhr-479D
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:43 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-84a248254f4so1349095a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237758; x=1797842558; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=Qc5qC0pZ5rwLL337Kf3S3ttMG+zaHkwMCZwrQrcttWFFy5xkjY3gsubOct7Dtq4xuV
         SmKKSYAtgg5KZ6YHBRtKsM9oo6M0UPcYkW/qNsMxJJO0dNVlSaq5lB/gqyLR87QG68WD
         naMX3HhVotQbalnwupURfc7mgi9l5nvLpHhuFTsIS7Pbf/J5TETb3t5U8E2hIcHp82xQ
         BXv4Hmery8gVaFuKuvt7xm28aF4HH60CDGm/qRGOdcAfUBRJPtGrclT1VEc0meZMEDcn
         YDMBrFIXOv2KTERl+LastJHBNG4im39LJdbB7NSNeDQvKkv5fdVhCrSZOKI35IucrA3p
         K61w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237758; x=1797842558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=KJBl0QsexSfhWsZiPxpc7XDkk0To7NO18GB+4NMgf7Ca5jPAJbVy4bhTUZSN6y/gim
         jwuGR1EaOYTSApzkAXNTUQPeuwzL61vGfJqByScxLx2e8MHmHx0ewyDzqlzRsK62EDN9
         7Mf3Xf51cWe+SzpUArtgn0TuXUCuHLdUq8i+BaYaUkFfXj2BSYW0GxRcSAvjLscPkHIx
         VelsmqDUA4tpg2d23sTvb7EJZttQXS8LB8y9BP+C+i/6kMgq6E5OItmNmELoG9TXbK0u
         gYHUzRSB5kB4gOuEOwRrkXbu19PJei4hfBBVqfNM0t8A2lgpBX9ffKnO3CQend4W/xGn
         OCUA==
X-Forwarded-Encrypted: i=1; AL+hErF/Ay05376FOOtfxBnxwXxie8oHUfdL6Gygf3RUZmgeoYapPGRi9YrYQyyUmyWfkhvbT8QWRvlSibugb3Uvcebd@lists.infradead.org
X-Gm-Message-State: APuU4Z82jQmpWMjWnsxuItQlJL+YBF1wHNi8ZTkkt90H/SS69TpDOPQe
	ulttJTuhLwd3lB3EuoBbnif+vIh2QSpCuYq2hFhyq8OQy7ZJBjjP0Scf15KmWV+rRV8=
X-Gm-Gg: AZFdTZcoOca1dUD/pvnLFo7KS/GQ9qZYPzzBvIU/rDNwKbSWc00Nf0l7w2q76qrl+GC
	/KWJzkA2EjPfJ4PVdfS830tX4QNTMQTv7/iNFof6fjxKzCuj4gUU1xIeOZ/Ji6y+Q+H2zC4oN2q
	38ujwZO3xNrya6jW0nJ3Dn62HfvabTwH9JxsSNQTSvqn/RIzq+JnaU8vi6nsX6F4/gimWMRWKF7
	PDGKcoem7xDlpmQMMpxdwBGWWcRmkR0dEvfERXvK2LFAqBzf+4RZ7Xo8WqbJVX+2peBfZhxHWDB
	CFySz08Zp8c1nh8onvfatqctlIxzr4fxnv+g6ea7AUNqlT4/v8GSUYrJUKJPS/eL3JeuYBIWn5C
	HDBlWbRVSOim45fgkz35IMo5DAsC0B3Q1j+xfXoh9uNWpcP/FQwj6RTbYGim0IU6gE6jGg8hBjj
	ocrno9w4pp8bPQo/mtg6ql16jb8raYrNduv5Z+/wFRqwSqEA3QiGcmmRVGVuATjMopxoT25gnWQ
	dfeu5gfcGFEdd4jTLIcMRv+H//Sp9unfhff5u7QJUbWr88OupU+P4HhqCVHvxfOJGJCBaFwT6Un
	MqQVyLOtlNv7pJb4x7c2JWg+4pHcO2Zi+YGrLOqK3+Qq2yNIRfwHWMQKWZ5i8nTme6lKjdEcIT3
	aeEim+jxZ/9OWHqiz4h1CrDWHNIlMdQAuKi3UMtFKMZ4lO5psdeHp4UqGNShi/l+024/QtqS2/Q
	tk9sNLebDy6RnFWXYdNwevpO6AVo9ceISuLEL+KLyXm9Zy1Uikh6jb6Ll06QeIKQfkjhEpzdUoz
	TML
X-Received: by 2002:a05:6820:1521:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71c5fbc93dfmr5803648eaf.42.1797237758200;
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:26 -0700
Subject: [PATCH v13 11/12] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-11-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004239_050670_49199486 
X-CRM114-Status: GOOD (  17.11  )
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

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. As on
H616, limit PIO transmit batches to 16 bytes when BUSY handling requires
draining TX with interrupts disabled.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 43d056349528..4cbcb58cda43 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -45,6 +45,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -64,6 +68,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -671,7 +676,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -927,6 +940,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -979,6 +998,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0


