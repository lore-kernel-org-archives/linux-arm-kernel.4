Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD98606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=znAjq67/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTjr4rUR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=; b=znAjq67/gtD870
	lkeOA0C6cz7gO0Xju592kh8CgtZv4vnv4K8oURjWy2+zlM766/ULBys45GKueqVZglsS+MBJuFA+n
	/tkyPfNDeWjuPbNNm1SdqkV7goP0/pqmCeeeT3kpcIID2Y30VAqjVOydWacRibXnFIVWI9fQRfbSf
	LNqkbq8R1uROT6Yp45r7a0o0NqHxABAd8LC6dG8cbq7RO+MrjDTm9gxQjczGGtYuu6YgaYUjvblBn
	KbbEj8L6f0IHbwnuJb4p7Nxc4hN61R9UrahG2uAeU5qjKiIw2VnWYTPZbxnBHq4KPmZ0lGb34jQIH
	mRdN9oVj1MhW8MOPk5rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgx-00000000Bvz-0eQ2;
	Thu, 17 Dec 2026 18:59:03 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgl-00000000Boe-0cfj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:52 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71d96a19c28so504897eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533930; x=1798138730; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=hTjr4rURWlnzSmnAe8fKd/rNNvP58dmkMP0OnzJW9Q4MLSar4eK31qnS5ZvNCKmRn/
         TTPBOfPXe6UhyGeCt3Zpv4kAobNKOUuBWah3zXQ6ORh0E3jictB3quc8D1eANyr8JE4m
         hBoQP8nQpz1aQ3zECSd7IrBc99DSxNwGlYNp1y+gj8h/AKK2WHvzkhezrRJHRxRpg2i7
         VQK/ghLBQnRveGc6dwo/eNmiqKOz9TnU9FDuy1sLEjXzfiOnfE74QxJmpLn7gK2ZjAnW
         uVcx4fiqZF8DC90IEGulqafdPkE29adcJMBe8n5Z4rEy56KqqaCyKg1OMMxFe3kzgszX
         vqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533930; x=1798138730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=r8UG2jKdB5IilrlIV8Qu1i5NVA4nc1r870in9mBpdJNLKuFvt/6zM9K1l9KVFL86Ie
         Jg1GuwRfIc/TRzIV8Z98J3yTv9rf7v6TyYbfeH40SlPYkOQPlBkp7pgoDerocjEUkj9a
         qARCbw5HZh0MbestJSyb370tdelrFTPlNt8ILlioQAVYh+0jnyHC5PpIaDEH3EFVgBIu
         u+t4dzjXjDzqXbj9vaXTP7/WgEEtFqh4UTY4urUN8nn3lyPM2Uci33HWWK7w8bjy6oVR
         Y5I0LEckkVvstpevkdqV4y2gEVs2N0gTDlA1bHe7cuWYptJACnH3gpqxPA/OTrmMACCP
         ef1Q==
X-Forwarded-Encrypted: i=1; AL+hErFJ7VClGjMw2S0FqKbkFe8YUSW+OOp+kiFkOPi3EdEnH6i4KtkUC36gl6l7oA3iNdSjohaQbogMvA9KsLUzDAVa@lists.infradead.org
X-Gm-Message-State: AB4q+uGlW2VElh8uaiFsfKA3ZuuKmm0GAm0GARY9gmnDU3WIZbs9gSZL
	s3q3bXN5AzSHcJSRJuilqIzlBpJedSWLssOnoCmfqgqyZVzT7ld/3odX
X-Gm-Gg: AZFdTZd65Iq+qLfDGdTEjxbi+2begNMMuEW4epR/hITbuMgSpz6YntPTKMj+hCBelzx
	Glq+Gr9xNrFc2RvNsnJAZ4Z1f3+nObknIyCfjjp0P27SO64fHwATuZa3kbv66opFluumW1MP/hr
	btnZCG+Lbk/slfOQwiaTFgT7SQUUDcER2+/0BPOW9Xzg3yY9As2KJP7XW9h6hj+geXxmt8xk8iI
	hu7QzH5OhqYNHelGq0mZhJDiJABaowawnZCGMQUZqBferp4uxFZN9L9WypeI3Py2GfYnnQ1EOPd
	1meh5VFyLUM7sJB9DhZAi3TMhTnmTch6mCiZMQPaxkPnzAQdsV6pEaeZ2IhBA4U+LE0o0rYsM5x
	GpXJTjD2Iyjm9VcItN2fb9VQ51fYTZ0VkNhmLbH1EnIvZcYJCRx5dvLofBQga2CwgjUS/QDtY0z
	56GuZsh8S+ZYeYkMflb5tRgRgVNfy14nBW2yXbfGI06rQEZ7C55gR7wKlYVbsFDuX8LqtzA6Zqc
	ksB66lt4HA1VgrRffOLy0rclKERWxNnCFOOiEX3z8kD6fi5cyWEygkFnIEt4dCCBr7tYKRVv2A6
	zCgX+hvXU+eeBbCpvl2uTpybT1bmMgW1WSrLKKt0JlEPCGj+ieH/oGec9M8KVAGtPFHEETPX2Xz
	zjVmGcz78QG/VBLkPUkkc+ZAy4iieWB0OS6tSjGC/jAHRnJ2I9Nzv+Ppuy8VwTojeZh8hXZQnlm
	AJz9VB1CbbsZj5anQXnVMf+eUQb5NzIl9npP6YtQ3ja8OVx+241Y95sV970ziFxKjlaC0qGQb1K
	/U=
X-Received: by 2002:a05:6820:6ac1:b0:71b:50a:711e with SMTP id 006d021491bc7-725d510cd71mr2094726eaf.44.1797533930032;
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:40 -0700
Subject: [PATCH v15 09/12] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-9-61903c94db4a@gmail.com>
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
X-CRM114-CacheID: sfid-20261217_105851_225518_2126C27E 
X-CRM114-Status: GOOD (  16.10  )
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
index 3f57f582e6b3..b29a78fe7cc3 100644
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
@@ -705,7 +710,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -961,6 +974,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -1026,6 +1045,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0


