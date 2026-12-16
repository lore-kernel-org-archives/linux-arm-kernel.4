Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40297606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lwgqtYFs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n199R2ie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=; b=lwgqtYFsu5r+4o
	sYlc1oUFF2eC2t8fgUSto3XmbcVbOmW8fU/kNRb+3Dvx6WvUuSAgz2utPRKG4gbdq5rNYwjySasTb
	0JBnc11l1KwPTgONpxDibv6rc7sOWKSUX359IUV9gVvmc7tM5gHKreJJ2PTyZc2IZGlUAXjXYQF5k
	Of2xQhChGMP9g/fzGOJniCd6AyaltS1CwpNyfbQDQuPZ7j9MZKg4kDUUi04cdMp9SqJZF8SMbxn4M
	8bLaL1dzjRL29lnfdwkEIpMeP6Cm8FZ4cywagDaYwc7RiJOU0uSnvahVVmQ+X48Eb6Cwvx0pVzqS4
	dL8V7Whp1UWFLzMxLqVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhn-0000000CGIt-0VRN;
	Wed, 16 Dec 2026 03:29:27 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhh-0000000CGAk-3qKa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:23 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-865e37abe77so941062a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391761; x=1797996561; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=n199R2ieWSLwKG9RY115gwhB7Tq55hHEZVzUZocaIHXRksHJCLeGL55TsEZIBtjN4M
         oDyy61B440bjFtMwgw7cihrtizDhEZufwtxUUMbsmKTMcPKeXmPduHKj2XyRru6Htkut
         1PDNsK6o4kchKXIF83vqBCzBOqHOBtQIWWgimDcNlC4jp9GNnNQrBQhpbhxLTMMjo5VS
         x2gYd3QDA+DBmKXCqQshcp7btnAUPqbzK/5TuvqIzhVdMoJBInbcg1vdokehLxyqsq+S
         wril6RZsP06Gz9jS1gjNlhB/2A+1eAshZ2+C/jDVpF1V2mtKvmbv8OxOPOuVw/MivRzp
         EQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391761; x=1797996561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=TyQI96e9KClol0F/PIdtg744iWd/i06ELuxJLoLoQAOMBHhpGQSSOB22i8TCxi2O4M
         XIIQJRqC10rYTPm9Ciz7y4PLEqhlsyBUMXr0qESBRENbfJOmJw6NfatqPIofNpf8QKeW
         XSXa06fDQGl6Tfbigb7vSV9bmT2ZMKJPN3oLfp5elVYjXLU2lf6K6kk3cHwltmzylAmT
         POSBDC9SaQIPYPf3ebVDjKCN1qSA48C4WKEMr38uOW1Ls9liMy9ezEPRDV494xkL6u+4
         ov3TwZmUfNs3ePkEmaMbWFIaNEpJKoHsy9550FxS56Hww70vrZa+iL9IaUsk1TQo3+Zm
         IRbw==
X-Forwarded-Encrypted: i=1; AL+hErFaj3w/QAb/DubBm5TshM73WSEB694gekEK6JqWTSV69jqDU3XGG0wRdQPtoWi/NvvceKuqYMzqVK7lbk+m4w//@lists.infradead.org
X-Gm-Message-State: AB4q+uGtOccy8pJfqee/v517AxCg4q3/gwwUhAx2vIroYQ2hsBGAMKKV
	drcsMe9Yt7Ed965rc3EF1lJsdSgIMX3J1iCcdIR8zv13fra+teQEMgzy
X-Gm-Gg: AZFdTZciux+Jx8Ro7g8xQX7nlknIVdI5JQlQACHREylaPRh9tXC9wVAEwGyxYMirLbP
	1yKSWjK8XxxXKN/DdyQnTFWz8mZ7fs5Lg0K9GvqG7n6YBjFUSGXjG0M3YX1XC/nM+jOLFcnxvlq
	q7xMvbmPzUet40cewy9llKMZ5mGejv79oTlPQJdpS9T7ppWjqIi6//KJfbhGaYGPSFiswi5ps/g
	3cYxYOT+TKZTnWZLAL24djk4xzR/r7GniakPZTyTb9hpfzZlDxK1II10s2qjo+hfz1gH8IwBM2+
	s8MHMCLi+xoJ6LAkXOr7c4o352fuc4/sqXn00o7I7yBCCXSZm3PbhVWYr2ZBQKR2rgm7JQ9hUBa
	iB9pKJdZbkdgM56kv/kK2Zz1Z5jiOwXSayQEg7zwm7Gw0rnuWiVtah44xWJacughDHNXNSN7ZC6
	K90WsAcz348P7LLon7y6LNmxk9T7rghPfDMy5AfkMCJT/7nDeR4V2OTlYjJRKjdurE8wCbfx2aD
	dC/Pe4o6mYaQI3vIAT6SlO/Yik0NM8xn92yqSIepSiG9Fz5uw96S/KV8b51n7RUIzblMmyed343
	yMvKDMqEvAkKj5N/+dSFgOo9P6hhsg6hk9KPuUbT4ALKc2yFlq8aENyYo3pjw3eeestBuGsmnum
	vPespLSG/rLKzQ1BiuD4Jhi1Cm8bjxxSWHlDxNRWKNi9ZWQe7n27E2G554OS9hXb27eQXP8YcGZ
	PWcHlAufn9g2ryMp3FK603pzuz2QrVnvBcnTTO+izOAg/ZFBaKoeVcY6ORQ81IyiYQafxNWlw+8
	aC4pzYFzd1dNeJZCrb6Y8wQ
X-Received: by 2002:a05:6830:2709:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866197140famr1560381a34.25.1797391760868;
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:09 -0700
Subject: [PATCH v14 12/13] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-12-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192922_015474_F85BA2AF 
X-CRM114-Status: GOOD (  16.98  )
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
index b5474bcc07de..4937b87683cd 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -740,7 +745,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -996,6 +1009,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -1061,6 +1080,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0


