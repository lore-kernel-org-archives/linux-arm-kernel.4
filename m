Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E06606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XF0bNCDZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNHx6fO4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=; b=XF0bNCDZdE46fY
	E/SYJeC9sAxqUyXZUjCZBfZDJAZ9QlOKUIjny64l+CxsA2DsD8JcvYl4ZXZXR6By6K6iu1Qpkeh32
	IyDioXEoe7YDe7CShYbmC7mnjJQIF3g5zARq5sbgaSohc2RKkuq3ah+Rynl7gmNlqCjsKOJTrKCSu
	LmjSyEepnC/sP/7CY2g/0fitzkmm/Egkb4ywUhPTIqnNJXV7453Bo5n7Ogyp1TOHbbV58C2E8O8nR
	pZP+yIzkFXfln8rZLhbSVGSfHMc/4dWyas4EEy/pTWWUENZwrakvR0m2vJklDs4ZjSAozoU1So+Dt
	WAPQHRX5BqwpLNMChQsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58U-00000001bDe-2suv;
	Fri, 11 Dec 2026 18:14:26 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58E-00000001azH-2gaK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:13 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-862b3938d98so753414a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012849; x=1797617649; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=QNHx6fO4FaNJEKjlYEGKiStEomuGuHUXE0Fkwy1uT5D9aMyAacQ2yZO1D5VJsBSJCA
         fUHYqPmsd72ke7V81Ig0ljlKo+gNKirRjM1AB31qIJpbEa9Xn9o/hD+W2ny8QMWMwgSH
         VFFRhPnZJoHLHYI8iBqIvgV+38IwJ4xPDoJL5J/2ZJqHZPcPP4YS4kGQOSXEKd8BOXyB
         5xsu5ggfRGMlFbHMq++Co9rIXXitTuK1Y+gWYOpdPOLE+EG2BRr8XIs+/hq8UO8kY4+h
         UHR4GX+QGOgF+4JrbiKOQIt48JACT34wKnMGOuLHlzFNlFb5wYW3mbjB4Z1ob6jFkp7V
         Ccbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012849; x=1797617649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=o6uN1JJYGd/2elFBerulVdP/Z0F1KHAmO8tW7XNG3hMS/7I3x9+21DwB0sqUQ2vKT7
         ZpUFEpCsq17BYGbVwXcZaK3xs5ckHAZjmrzsvQakf8DKpN3vv3Ccwwgig2GsYKp4+jiA
         9soLhwMrXnaXssw78uVkF8ss+1bGFHgzhkWhlkWM7zBsw44UTC02J8RyTCuZasiq/LwI
         FpbKHJAuQEriaQUQpGRciGK/Fru4vEQHr1npiGtym0ixq21+V793JbS5q5EJVPGU1ycT
         7WksxVb+u7vF1iVqxc8pkZ5iOUt+dZrMizdt30qSQSOuOxLM0BWjJlB5yXD+7Z6FDVM8
         mbPA==
X-Forwarded-Encrypted: i=1; AL+hErEpn9SeYGHQAQkTqPUBjeynBpzUkVX30FU5M4BfA16qbSeRb3/pOusZOSPO0PviG8hAQ0QQckOF1RcMpBAXYB3a@lists.infradead.org
X-Gm-Message-State: APuU4Z+owSuMSCZpAAwBCO1qJht8e20qR7wwAZ4NzsrEft0Z0bZpQThJ
	Gupb35UN3tqT3XLnH+68uIZoXXGw0jHASUBtpo2qhcS19iQIqSOCbueW
X-Gm-Gg: AZFdTZc30VN99NF8StFaeL2K7AbeiAOE4YoUiZ+XhzI+O8FPWtuoazw1t0fzB6uzKJp
	V4dkeEHibRc9duUntM1od0fZOmUHCtnIl8kH6Ez3R5W+XoqAUDH3mZ333zFny0LI+MlYJia2WFU
	OwSRpgICMRHm+F6Qr11WLYplphtzoMn7vawYNxfEoSe7NCRximUzYtVL3TvQkJWlGVjthSVJL9x
	qC2ZnPiZ4LJLrBVLMw0Ukd1u+XVR6LTN/je3XgI4TeRasnAuhVxWDJuiJImFqSjQoZesB7q2AH3
	0m6tvC7BRRT/oHMem/k4yXjlqXmuT18hxqxsLNpNaYqk40jU96PcwzM5sGhxLeWtz5aVc40D6tn
	85f7K4YyFQJWP14ThRPUcRzFEcoLen/8SJef8gCksj3au18dnULdmeWzaywBtYtJNHJ+aKO+7XD
	Hfn2egwAJlDOEHSsEk+gnnc3ytM3LlZ3k0NbqKAnYYoTuyub/Uh/1EobqRMtG2LO8oyssFUyqdH
	lG4CkC8HN3CA1T9btKwy0y4JWVBQdg/0yzrV2MgHuxP68YDV3k/ixahzRu1O2S/B3EJAjK8ES/+
	4K03rt82DsZZDRIevxVeaagZPBwndMg5smXHogAYWeF6d8LNoYKW8odS9yukBP7ptIS5qb3itFJ
	hPKs1vdlI+P1JvGJSskIGam57ehTz6cuo0m4TJm8lrGU/SF7EjDU5F7eVvJBMWypc6+UEVLtd4o
	tZxwPT3W3+HEzLdF+bkfKBXXoYJIu2bVOD3wLHhl8axDWzBd77tVL8qJmGXodzpgxExA3F4xzOg
	/0=
X-Received: by 2002:a05:6830:916:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8645bf4cd66mr4431846a34.14.1797012849524;
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:01 -0700
Subject: [PATCH v12 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-10-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101411_393512_FE0E24FE 
X-CRM114-Status: GOOD (  17.07  )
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


