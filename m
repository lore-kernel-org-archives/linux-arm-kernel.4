Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38EB606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ESsCHz7T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlE40fhd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=; b=ESsCHz7TNQWULc
	nPDfdFvJGLJTkPgVSw0fz5NLzRxPsiBZczh5iMPFrJd3Bn2EdQzRLz3tqnWe755XWW607ozGFV3gr
	onfSgh1e56qO88hKvrcGeeCb/Qr0eJJS776ZJmVM20N5IzLmwipEgzSEjtiuSQMLkDS2OmJGr9h2i
	dZkupHiBMhW5yUZFeOajSweK8jp/j0o841JtfHufSBGw9/rCbRNbNtAcyF6S8zeO4Y8U2raH8n6Bb
	YCpbn2F4wfXxln3fWNs1JhYs27PqR79n9Z/EkcRXc5y46RYUsCL3u8MAsPaNYawQSAZSdoQD+RRHQ
	ApCWoH4mQUIYkcCkqMpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhm-0000000CGHb-2WEw;
	Wed, 16 Dec 2026 03:29:26 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhf-0000000CG86-2dQs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:21 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-84a248254f4so795976a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391758; x=1797996558; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=DlE40fhd14OoJSmBsLX+C3eO7saUbxIMYSZUm/y5pwtdFGkEuqOJA6QCTVJCzRiMwf
         UL6VjMAJpDbmhEAtVmZuze7Ybi5sAMNHIxIIV5wyQBuJ+XHPTTxgQzPC72nW3XVsJ8VF
         sFVI4Vvs3f4y/LYzArL7T9raTNipLNHyUxZDr0Lc+7qVkAgc4BHylSy3OTJyJjcJOX9g
         ECtNWWNPgn1wQ7rGCMP+5KtHEv1SO0hW17awJDoRGUx3c+BrSppojZgwyKHrYo0vG3i4
         7zGFm5/sNI6Aj4BNzG+FL7ZfpUcoB3QBD3YHiR4FGseULM6tlmEQwjwebO+l8j7/+8Nq
         Chyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391758; x=1797996558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=1KlK62u8wmMu4f1n227MZfQ4tG5xn5h1/XhU6zDvw1nsQDvnJed3A6pmuzqB5hGWGO
         SxAqwoH9zFopu3X1BMugSTSL8rLzrx/liSA0+0lWAszgiNV0IyUakKvsjglLsjwB0mwL
         Ci0hChSgLewcGSDEWrJ3LafVeVnIJEdauqXG+gNWhTt8uEOVlaqIVJTLZARMBBb/+A8+
         pvol2WpxtAClSZ9BZy+Az1lV7hdUbHjMzYcJi5FJ55qJlccP7P04atIst7oOGiPv6BKq
         sF10lmnU5xFLb+EpK3BL9WbSeCCUj5rUEoDQQ4JLjvY2aVTm4DVMcpNdi/+467pEWL+u
         Yxaw==
X-Forwarded-Encrypted: i=1; AL+hErEtPNaUHKusPfw4/7bgeCcJrLC+Ajz/1+uYisKenGJ/p9p1bWLnACVIFuMXRYPzCiHsLxh7W2cUnVe2dyqioNxX@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ2FpWUB53r/pZgMPX2s7HXJzz7nYE+Nk6FKaKVc4TJoceGdLA
	lL2jn1NOZsP37kecPuKCstxln6NcOAio1L7kd4Am/QgKfXawembLCgHD
X-Gm-Gg: AZFdTZcyYuoaiaIZ0/GM3Vp1okEj4H+I1XlclP61H6wVN54KlYYFKKdja9e4rFvnjnP
	iBNYIuFfmI0GiSga2zTFL9NNSO19hxKlLcySEJfiAYQsubUFM8LSFZ17pCdXdnlwfhRBwaa5MNg
	9Kvt3YvHUS//eIFQpe/bSc4rj71cuKCC9pXdCf2TXxIVr6ti9axsPXMrBzCPGH9Efzs8Rt+v1TE
	CSLst6jy/rfALaasgP/WWVFkGzl5YsB+dlfa3BkjtNnK4WIJmQYRoyEuZ5q6pJnax0SeR9pOYCe
	Xds7kqJ/+1nDsuP8Wz+vpoZG4p12ONiC4TRlMXM4SZFPjQiV7W3ovF0ivK5EuKExfXlH4xCJKie
	qpjE84JXwovbV6+BN41qGPA87J6nq+yhfzjf9Ebv8vkpp2xQOQfP9Ix76ho/XJFG//QGN+PsWhF
	bNfdneA3a7FujzTc6t7vlaBs1AaLgsom+9W1lm3rvAnRVfvw6FKHtIzyB2l53t4eTUsmZ6pT/dh
	BKHPSz0eH8Ck5X5ALhGXTXL+TAMluYkhYmV6hBvQTq2AlGFpfpTxka8uPjx0Xk2nYw/8oc8EKnX
	ze34h8EwLTF1VHOkBMUlCBTa6RRnOClWHZAwzbUoez2g8aGZVlCD6L8d+cY1WMoQFZUFk2IAdDt
	suoHifEmDIkfV/ywd+HChgC7mNRdxQ4Yzbz6GE2+88RtbmzTo6blQ0+sw3Uu7pPuMEstpvHYfCm
	iQv2F+BxfaRUl3lFdPBPKPr7DxySPcBRl4bnQikAKq+d1TVwcKzvd+U0dZ3ub3LX7hoq7uquq3e
	E8=
X-Received: by 2002:a05:6830:2546:b0:866:13c6:1fb3 with SMTP id 46e09a7af769-86619707214mr1564323a34.17.1797391758560;
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:07 -0700
Subject: [PATCH v14 10/13] serial: 8250_dw: configure the Allwinner H616
 UART
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192919_750567_D46FF90C 
X-CRM114-Status: GOOD (  21.15  )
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
 drivers/tty/serial/8250/8250_dw.c | 49 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index d0106893f177..b5474bcc07de 100644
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
@@ -70,6 +71,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -188,7 +190,12 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	/* Drain any outstanding TX before redirecting it to the receiver. */
 	if (!uart_lsr_tx_empty(serial_lsr_in(up))) {
-		serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+		unsigned int tx_count = p->fifosize;
+
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		if (!up->dma && up->tx_loadsz)
+			tx_count = up->tx_loadsz;
+		serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 		ndelay(p->frame_time);
 	}
 
@@ -725,6 +732,38 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -950,6 +989,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -1014,6 +1060,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0


