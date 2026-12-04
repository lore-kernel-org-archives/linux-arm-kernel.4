Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D66B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=04UvjASe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tf+xhFAs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=; b=04UvjASeLBwofn
	FEzvk+Qd62sdAsaiEYP5VX1WSlTo/AGsuqkJ9QCu21H05YHO/5QWbywHSw1eBqVf7DKnOhjXl0/zu
	qDu3GKkh/vQHtFZIg9nV9c/oHZv5RG2GFHU87ZAI7AdERzR+8Y7LEcTp1GXKESF2Uuuc4VerSkj48
	6zcRpfOMsnV5KFJl5G67YqwxxPl8WS6dvAE6dBngEaUgohYTbj7Y4Hd2CZ6INAhVU5o1OWeTumAoJ
	tDbCFRSersC72OlEFEyvLgwnbbE4jj0SfZMJIl1YsD63iDFpoOV5dpUurM24L7Z7sh00zAq6JM57h
	YQA7X1v3DCm9ab9ZqcxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXz-0000000HYGm-2G6Y;
	Fri, 04 Dec 2026 10:29:47 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXY-0000000HXrT-3bqV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:29 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-862b090e3c3so413812a34.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380160; x=1796984960; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=Tf+xhFAsbjrbKBJq9PHTqcd45uTJAligpaFDBgqHzrinRBK6uIwV2HJYiORiWy+YU1
         v/xVDRIBtuo16/Tm6YoYxlqx7dfwAhMAp0AezIqhgZHGAW1FE2AyfXNOM+89DT+VZj6X
         uWBvZcLKJI3XG/11QC+qCB23niM61rJBaoFxKZxEnf7z2DPZeSfTNVzqLCfvV4rNduc0
         HPZVUchQnNgEhCD8GYR46j6deBfZxCzreTkI60m6XIroBuK1mSYnCX4pvyaSSKEBvGT/
         ahf1z3882p2zoxt5sV7KteV8+mP9hgXckq+BK8G8IizJU7278sm0j8PdaxEIcYijhahl
         2/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380160; x=1796984960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=n4UgodeUwnN+Ii/vubuO7jvnhqn1xtbTIECafEte1NEtL8QefH1qqIugurkgjY2ISj
         ZYaFuAp6xpgzCO2S+cdYbAKFJpnYd0hxNNCeiTRhTWctXTJCnmOY9l6oFk0/jmwt89RQ
         o4pWCPASCtjy6dRwQWt52LgyD0+/pQbd4ib0HCFeSOU2e85oOyiZG8ngZy/kCLqwxpSV
         yJoGB6A3LY/eFSvavese0Rd3WKsxk2M2Q7Ow4HGTTSd8P9WQeQ25I44KefTD54UMk0HD
         aXfuZfe4UgCa0ZDnXI8ujvXNyKvms8Pa3eIvSzS0OccJ3oep1ibUWktoye0/dSqfJRea
         aWoA==
X-Forwarded-Encrypted: i=1; AL+hErEwJcyCGDox0520RJ05Fzwmn2C9I6bkgNhK5etIoksooWS6aNI6+7LzXv0MAcAIiiZa0uIBv06XoS6kAydqscQT@lists.infradead.org
X-Gm-Message-State: APuU4Z/WPFHBESJ1SbjM8ugo9xSS0HqCtEItdl1KkQw8T2TJtMJXls71
	JXXMT1Yz7vtSxbdIOB4vwLBPcZuws+yeOS7qn54P09iHAMpqlFa+n3A/
X-Gm-Gg: AZFdTZeWeWsUvc6tMWtk/OVJFOX8pvnZgHIldzHOko+8RHaGWetEF7FqXxv9fZ9KZDN
	sZ7p04msssYymoV53KDO5DniLYpJo6JU+8RDI3W/RyyeTtD10GCvPQRcJoNSGlU/2R5TKwyJF2J
	vtDLQcmahdXYVqlOhClBWR3LAshH5jNCweDISZ8IRk9pMyoOO50MlUK36wW2c+/CMTVXpCUHlmT
	pM6DOyYThYU+0QOIRmQ0EtvZ3n7M21m3a2vEesJtbe31AL2D9hU4Jee7y0fDZ5MmBK5c77JFrJP
	aSeu/JD7CyS4wbZPWWbu/W36cnGi0BDVy30ViM3J2UdJ3Hpm5ItD8TdnjY+kyDc5w/UrAu6XNbB
	kkd1opGrXrhjQlKjvanAAHLl6o3FHzewfNihW96SQTXZPk2X+yfjJCkDho/dXh3rCK3NrbRZ52F
	uos9GgA7OZp6SgKAgVtZRfkPwojQoqIrWqseIJHAb7O9C/iue3Tl5qtBrLi/sjcvKkC97Gqv28N
	hjejN+zozcCnqIGFL8h660ymQyF6Qet2IZMkmRXMyAk0s9Lt7YW3n3In5kr70nXKQTSW3ciuBYY
	KI/zYgr/PQj0+CK1upVhBW/TxsinEp0LPcw+DVY76m/ElGizMRkwgvzNvU/Xj4b/B08j+L4Zuzq
	KocYLdn9Z6WiNTWRUNsi2v7VHgE3t/tElJdduSMirfhDsOc/wEb85o96JjalCGjNz3jqhw700Dz
	DXq4xHCNqLLa2PsLb6Yd0og+LeA5w+KIUcdELkNdEzvNqbe5YqLTY1mQ==
X-Received: by 2002:a05:6830:91d:b0:862:9ff6:53b6 with SMTP id 46e09a7af769-863f89c973dmr1740624a34.23.1796380160087;
        Fri, 04 Dec 2026 02:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:55 -0700
Subject: [PATCH v10 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-10-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_022920_959343_F5F23226 
X-CRM114-Status: GOOD (  17.47  )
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
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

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
index 7695755666bc..466fafa0bddb 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -913,6 +926,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -965,6 +984,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0


