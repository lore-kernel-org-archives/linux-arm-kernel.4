Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF68606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tsN3Sztg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=oBYQIps5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VWTAGF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=; b=tsN3SztgSPOaOX
	wReqYqE3dPxZ4sXpMjTcifEpvs/0t4g5UlV8g7po1rMpIA434nYCr0Nk80bq/f1wCrjknzfbmDxtL
	MNxMOLBq/9ihr8R4ZaNMTNdtBgaYBEhWY2n+EVQVXz6HELP7VdEYcJfgKMISdFJPGOSmOJ6Kij8p8
	isFbH6lOECxIRAB0ZaHs6H6lLc4SNHyzebGq/A9K78iXI3Y4eZi5UMK6QjbL7mI3p1nnQrFA8M7Ts
	lCsMKPNohAyqELa7zSb1rb0fZp1aDNd5n8r5ObwG4fZSgUdD9ru3W9m3eaZJA5PkmLf4mN97fKfXr
	Q2Ikyp/REJG5lJ6kMINw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXT-0000000HXmX-2uMF;
	Fri, 04 Dec 2026 10:29:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXR-0000000HXjb-4AYj
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:29:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=; b=oBYQIps53GmHBxgOw1Mc1yY6FQ
	1+qsaJgVvXCBHqWKcdl+ziwJwqC3m+GUiNmgTm5lYLH4ZvbV07s9CuPub2+6m+nlF5ZqucjRtZuiw
	gbGgADz3IP08oLOTn8bT8jsnMIFyrqvAbgttId/bVj+G4Cj6Vy2Xu0VVLByCfW7NwKlDaVVJc52YT
	8AfV6/GZwjMfHgcjTOydX78gMMRCnMSCGDmAkUJxCZcwBOtMpnjcAYJeHGu3oyow/+YEtT5ZtOoKj
	PuhdCHjSMLO00iIUSGfPjMRtSI17szOfG8yUs+mrKi6RpcsWaNzD63dTTclLoH9GOS3nt+RxE2KDP
	uLskhH4g==;
Received: from mail-oa1-x30.google.com ([2001:4860:4864:20::30])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXP-0000000EGDP-0iFl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:12 +0000
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so410735fac.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380148; x=1796984948; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=Z2VWTAGFmoWTJlALOKO+qcjeF/pje49W5GI1UVI9jWSZ57aPYpGG4SECLPxzhXmQvg
         Sfz+UqZTHKtjjbA6PdcFdTm9/OIyEmK4mG1kgPXo6meyr7DEMk95FYpSScTk9YYeMMPg
         lJGCCPrGY5vTaUDfwQDG9+3mXWMGD5X3f/s+ZQ/DiIDNH3pbfHTi7e7V4HRFJlbCxzsg
         W8SVrK/c7/4KU/lfPIewBJelty8gqkWuNVHHgQz764p1aJGMv1fXCc5UyjXGS8MYrP4u
         m6Z0u1boCawziSZQkox1J7OnQyZFHCNo4+yjShXGcF/HKWeEokiotoeuK8gjyyqoZWZR
         xJCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380148; x=1796984948;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=kQQLQRwj4JT8v8RN6On7l93eO9JwMiqbaSZRDh8dW4SOEBHpOZfpfDUgAKfrnlbuq1
         yKlWbO9ZFNZ++6f8x2EUYkLSZkWA9JXTDOMmjZEjdDAI7vfiZy0qdc/o3IygjHLN2yLt
         KyiahlOxjHJDX3twYWlIOCs4IRaTQX2UL0s12R4HZVWEuW4vQTID/yi3t6DUTefnDsFc
         iPytG2wdR1OCBARkGUY32fImaeJZ8E33njl40i7PMSGI7kJTk+Vex96M5aL3UjfmSB5r
         GRgmFt/YNTvF8fPrRNm5OZ8lqXxVg9mD/RAP/WQchT2GNRefaQH2PnfQj35JSVo4xIZm
         5u4A==
X-Forwarded-Encrypted: i=1; AL+hErEO2E5VJSKpa5qVhoV4B+EQ5PW44Ks6TNvr2bz7VciPQutkbx2dcdDomOsYjsY801hhUfJqT7+QXKFKkN5EzNXQ@lists.infradead.org
X-Gm-Message-State: APuU4Z+om5ZgFi/4W4RdYgB60FrT1cvmts5gRxe9ntqj3y1uWtU2FPAa
	YyP8hQNjaJg/oc/XLOoBSOjWb0aPjdHCXPMOwSVIek3NArJQvqencVad
X-Gm-Gg: AZFdTZe9ioPVAtvRkpOahhk3SjPeNf5Q99uXBcKO5EfYiEMtbFBuSxBkAy7EUiWzjJU
	KZytFK69ilAePffba9krJO+F2zUCbnDkrf5OTo87oPTL9qOoFVaA33VclO52KZgyQBEUXj6yUgN
	87fgTSendKLt+bc3M2pP+EIL9P6Sr9BDO7DWFjNndmHVfU1lpwCfCPeuwXUkLJfH4GQq4ummv4I
	ru3DUHJeLZF1HTVxlR6VSG2FE6wibA2NnWLS8eyAjuwaDQE6GET+eV4GgziQgXnWOg0WPvxBFaj
	SIxLmw1EaUtqKLR64sYZ58aqyKKMoZBY5oahxZGsmH7AsJZ4ADedj8HqOHbdqdftfM1YEslkIZY
	KzQxkgU8jhpssr0sSTcyAsaaKek6j8wbJzxiXk69YZGDTEv65BB96sLDC0hGVqwVikdVpWwuu9z
	0g2rKcPTDvLUXzoNU0dK+fkwaomTYT79sHweaIX2EIjAphaqZK7+1Ct/FnDpLOAwHlDY3SHUzrZ
	VC8t1cHNlntm75qj7qjLkEPnl1PPlyvdAyZA0Xj2ucLFB7oO/xSbvVF4IWXaGgVnKXGzW2P1vgC
	S/OyB/X1gJ9nhKv69eY8p5soBKmPSrCezl+nlYfkxq5aU1OYc2TNNrGB0ChXDDEfFd/zkBFrNYd
	CE9wh4lM0Ue7JB9GU8RPwGpk+FOOWHBSIQh5THWKxUvikS9ZFGVVZtM6KbyeFTX8Y9gZCaqo/gz
	B/qCc+E7IykKr1GA9NpdIvC5CghAgkZQ4jdrzHYeLaoaht1uUhy/Pvyg==
X-Received: by 2002:a05:6820:a65d:20b0:71b:187f:1d05 with SMTP id 006d021491bc7-71bf2092728mr816118eaf.68.1796380148193;
        Fri, 04 Dec 2026 02:29:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:47 -0700
Subject: [PATCH v10 02/11] serial: 8250_dw: select port setup through
 platform data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-2-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_102911_116339_84ABD8FC 
X-CRM114-Status: GOOD (  20.24  )
X-Spam-Score: 0.1 (/)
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


