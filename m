Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD15606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1RYwALiL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJwTW/2l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=; b=1RYwALiLq1pJ9I
	wFX6PyHj9y4JzwI4WtDg1aB1egLvmT+O5hyYVu2LyzoUq/afGO9msvN0JqG7L17Feq/I8NFZiQSog
	wj2pc8UuKbb4+PgFgnrC+Vt27J48ncYE8DfT3hMukHPNy+pL55IDdDMGsPp058I9rywsxGY0/2ArL
	z/ozwSKvUY6QM0kxALCLvWmds6NrONmdkA+8NazBJDCssyZa9+IPgLil5pG8SSkchMO3ciDTJIr/R
	7rrH3cuhmylwYr5jBqhj3NdvEW1exKHsWYJj2FR6EEt2+eezwxZf39eTx6UGHtH3CzBlpYPQ/fuZS
	Cuqn2SBGtgC9+G1qADAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNs-0000000EKBb-1cND;
	Thu, 10 Dec 2026 09:24:16 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNg-0000000EJxe-0fUz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:24:06 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-86156cf8a7eso549598a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894643; x=1797499443; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=ZJwTW/2lIyshylmOu1Tv+Ksp4/bXw3lQMJVDn0lWUA62qURH3F9wdDK7tGYFDmxFZg
         9MBTNPk/yxjDGI8EjtTFrRDNKWyEPpXL+Rz3QxIHdrhle1/fPH/b/s8Ol3EKiAwSIUu3
         H7+Ewfi9VG05JXQT8dzEZ1FaiBfZjdtPvJXRfTMe85YsxiFw7gZ5ps8Y7ZR/Z/VRV7w7
         Dsojo8MPJ7NF9qhZ0xIraDrWCpoinLzbjRTeZxhnsrX83RuQZDa93SaHEFodjnwa7EzD
         HJ/n634OFz4vQtEH38+R2xHkf07uEigGK4rWflRPKDHOdMKYidCnslcc20ydftf7eGqY
         STXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894643; x=1797499443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=lgUMpUx6yC78l/S2ODAn+mhguJBOXYYmDhqPLbKfL+ZZWucSHoi6+x4FfLoWlQtwzJ
         oGjJKFUBYw2fUTG4qXekWiL5slmyoaXLVKXcka+A8qPbOgx82Qp75sGBqgebx2fRY4t6
         e9qlMOfy/2kuDlJnGhAZLWvY+0/ZCZZpg9O4bfwa53oqYZgFzEI5YbzMqeEdMw9nDa3J
         KLDf3yBNXvTX/BqrFVHqwrI3XsOcCRO0AwqmJ6DEtKOY+QkYaeN7aKiiiGViWQun91qX
         uxww7IRYBO5UIyT3WovgYB98Zyg8dbAY96AV+dp81omJNdk0qq4hdOfnPmIoz+9a3Tnq
         HTwg==
X-Forwarded-Encrypted: i=1; AL+hErEH31nPs/PchoE3h/lMxPtc94Z2c56BBcGrAUUhven1s0+u4TDHut3JTRZMUYBSR/4lO75zR6pEsFni8gv7/VYj@lists.infradead.org
X-Gm-Message-State: APuU4Z99ihue4X0QdpDae8Ello+OrBKvrEqLJSNgRbRTNy5UMKXkFfj1
	hgFrb3RWS460kh7N4s5qOT5UQqNtMFk0czWDeG5etrkozqxQrB02oChm
X-Gm-Gg: AZFdTZf4Q13337jvxGB0IBBXGJNsSpWur4nz3goWR8uFN8VEUUuxX8V4Yb7o/Jf1jE7
	svdmNTDq+ZV6z59UBim1qFgh/zLT1lF1hD5MIjRN051jr5QPtewXT3w/SxOMuRrSeR4St62v0mY
	xlKTxrFan3CiLMUDJtOrof6bdSkGbJaCUFcqF6/aTLuWbATmLcX3+FrmW9RkZLDXBY0dh9KAdl4
	O0X52zqs1zkIemMRfS7bt2x+HCjGmKKswvuPU+TK7TKvOxgoeH5uGgDmeDAV62GBzm90s2IVYK1
	VdKsj7ZdRvOdABcjw6baxqyG1KI9N/8xqAlyfsByO5D2RCK01eskAy6hFC+fFz0BqeJELTC//Sq
	dHrkE2nAKQPnTb5YE0/ou1urc5ObmGWAyd2TbhfMUpj36M2YoHPaYmwfHJC7vNTBEQoRjU9JzLG
	3rPDBveZBzaFt/GGBjdjhRQQZU9DIj7qOe+n2oNXqJjkA8woVeS2GWofP3KXwrneMwz97bUbe5B
	hDQIIU8AQmH8HASFy618bj13zQKId+lKFDOmK92dKGdS1QwU7UdkziIdpDUy7gqzXmnfWqrUjby
	KHKd8y2pgqeNwOVo3EnFepuMAsGzBUKWLG+Mo2xjJZ4xH8HixERTTUptd0jeHV7oOCE0RVLvaH/
	eezxhSgfzQBNFCD2K4bHjnNv9mFL2a8h9+6lGTeHbsaqMbgwhB4sv2KEfHZM4VnUFyJzRFyFADh
	M0uugegZuGUCzh1wSarKypcashnOze5V276qd9e2LgEzmOUBQHl3Fr594OUdgVcWImomDSaFA0E
	fc=
X-Received: by 2002:a05:6830:6410:b0:864:4fd3:9cc4 with SMTP id 46e09a7af769-8644fd39f75mr880729a34.24.1796894642882;
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:09 -0700
Subject: [PATCH v11 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-10-fe3dc3b3570c@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_012404_284660_01123F2B 
X-CRM114-Status: GOOD (  17.18  )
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
index 48f783651581..cbaf712afab8 100644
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
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0


