Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881A1606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GSyubPh/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvmQhsoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=; b=GSyubPh/gmHbeG
	No7RhPpI0LFtB2l05F3G/ZeyyDqen5CU0OFDVSnJNUXrLgOHJfqkXtne8mSpVdEVxVBW8Ch/RF5+O
	VISWnVWcxgWyXAWAcpL+cgcG3KCN7I77nUpK8LBT1E4cSpV4I0VTf0gTxksfftieNFGuNF0zniYhh
	IvRld8GgpOpPJOBtgQw1P07CbyvZlZki0kfzqQEJsLD/49ZmHjPzGkdK9fbgDsyfLFaoFEFemjrY/
	Lt3mNEdMcz8ZHQjALII61jxzR9ovm0i2xTCc0x3S5SW/e+8wbCDRGiWKpAhy3zM4IOPQdiMil8jGh
	7IKRydvtagDeRQvYRtFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNY-0000000EJna-1lIG;
	Thu, 10 Dec 2026 09:23:56 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNV-0000000EJjS-0B7O
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:23:54 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-843cf077f10so1855314a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894632; x=1797499432; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=SvmQhsoNx5hXPRxJ3tTHZlSazTClRArpcrOJGM1S5ic3essy4M1ypUOUAk3WrDKboo
         sQY9HDfcoHL1D2GLLXFjBe+tkYwycN5kMVuIdfG3G6Urll52yHoBdcpHBBsdoKJHo1Qa
         CejNFAl1OwvsYc6OGslh7aETrpq/+Ujf7Mr+t0b4XhER9j2ejBWA94Mnuu82UmjaN39e
         ToPvbzc5ekOgo6qzwyZbf3eE307pyK2qejPtzWD+0yazLrOn5i16Yw8XJOXfBt+EPNoh
         /7Jf0oFGEJHeyvmcQfoFUockeSrslmYkCrMcN8iojHJ7Iu1WFud8BI1H6u9ACVk1GyiW
         LGtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894632; x=1797499432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=coOBfN6bbTGyyll3q1Wy43XfPEl9Ctk7NQJFXaT99w7Vx6btXi4ebfTQpP+m4HkE0v
         VN1MF0TTmx/dmADzNkiufHxnY2N+ETsOWkRbv7s609uGYcNRxCj99dBDuXD0xs1tdMW7
         x6OcyaLWCbGYb+2kjV6J9IlxcHalmGXf97y8CZUd6YAu0Y66t8rMKfXfmh0pY8vUuJei
         z5XDj+zjj2/eJSMW1P8pZj2DBjVQqosCmYeR99uL9y3jKo6jURsfhpgtQrUlI4sqGUeZ
         36H+ChaE5OFnz/1gL+66aH1L0l/aQ5Ql4w8ktGI6+RuYVVX3cNv2TvEJ4VspRXAn/Wkd
         atqw==
X-Forwarded-Encrypted: i=1; AL+hErEcndCtZLZ6eaDucw4friHbeApsgEhhWbhf5vAWO3Nh5Ue0xJymxPaq9EsvpiQLbDZkABGJQdXlLi4GpJQ9icfu@lists.infradead.org
X-Gm-Message-State: APuU4Z8uO2zcp6ffN2eX6eCM8V9U1LxEY/y+nayaPhpJdJREUqf/LSfy
	A/XF6tLEZq33Fnf4LYrU4i57YQPpNKtkCGUlaNo/ysYJARDDFUoBAP9c
X-Gm-Gg: AZFdTZe63J+jiHq/599zDEZEycLvRoAuzyjEOI5GybbKqGaMRu92H7cSUnms7T2ATl3
	WcAzXAGsn0xFAUk4CgRN26sttJusa3WnPuCT402+pYl18xtuKbOBxBvVNkdwcMzWaaaAyivP+g5
	URmlUzoao8K+t4cA7M3Nw/Pko0g2ccqRl0rFKG47FuJ+LOsa8Dt7j9zncVLX8x+/2lev0zBVRBR
	N7R7FNFiwfFlYLeR7nGNIBG4Do/j/aYJchhFc+znYyw77dL3QwNbdpbukfCvEyeVp8J5R8bFEtE
	zVS4YMY/xO8pHjYQ+rm/ZuHGQOqoReKOsvcbJCpP5Du3+Q3qklsTO2lFUy8mkr7mMgc6c+xsGPR
	lEjF5TlIWEDXlNKybim/EzRvaoICw75n/Uf5JR/svw5g6aJ31/BZUuVdXStICEI/qyncJYmMvH/
	pVG5xfKBMA36S+3qRZvon4zGuHrva9y5vr9CviIngrerNiNtMydJjaNna68YX/1N2OlHssQdCIw
	5kt1CKHpQ9rqrg+SQZ3XSNEYuJkfm85oG9wfjBUdPdPNG7OUosNV2ef9oCC27jBFWMCSxjdX44/
	oZmTMJjGMMU8Dq3mDUsje8IHnfxXYEbZzuHYm+An3syrq/xE/XCGbccM+ZRQ1Zg7Ip5FzsfiKq3
	WaBs9xno2JVN5vEqYqZxbrTnF8k5/m6jbxxH98Q3On3b1GaAq/zkb3XrkNB8R4hNxzyLTq1C//O
	DuXMw+46QeE1xtLKBQ7psnigU783oOM/+cqISOas6l4GvbKH0MmA8O/kkTOPwn7ZyMAqnoSXAe2
	Cg=
X-Received: by 2002:a05:6830:4127:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8643c4aa840mr4514079a34.24.1796894631703;
        Thu, 10 Dec 2026 01:23:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:01 -0700
Subject: [PATCH v11 02/11] serial: 8250_dw: select port setup through
 platform data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-2-fe3dc3b3570c@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_012353_138131_5ED57447 
X-CRM114-Status: GOOD (  18.93  )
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Replace skip_autocfg with the Octeon setup selection. Octeon is a 64-bit
platform and continues to skip optional-register probing while preserving
its existing conditional DMA attachment. Select the DMA setup helper
directly for this integration. Keep generic setup for devices without
matched platform data as well.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 44 +++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 7d2920106f58..a20adb38e046 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -64,6 +64,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -76,7 +77,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -596,7 +596,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -631,6 +630,33 @@ static void dw8250_shutdown(struct uart_port *port)
 	d->no_int_count = 0;
 }
 
+static int dw8250_setup_dma(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	/* DMA setup requires a FIFO */
+	if (!p->fifosize)
+		return 0;
+
+	data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
+	data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
+	up->dma = &data->data.dma;
+
+	return 0;
+}
+
+static int dw8250_setup(struct uart_port *p)
+{
+	int ret;
+
+	ret = dw8250_setup_port(p);
+	if (ret)
+		return ret;
+
+	return dw8250_setup_dma(p);
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -765,21 +791,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -862,6 +883,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0


