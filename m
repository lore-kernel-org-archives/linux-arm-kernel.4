Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDEF606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LNHeuG6g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fj23Rvys
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=; b=LNHeuG6geY99Il
	TZuCRQXqpnon2+sMwjpgGo9RHidM5qtD5e5XML1uyUWsjL8mBfBlg/MOmhiSTX9V0zg4OplyrRE6N
	ChJ+JZA1oC+OCagsWV/MYaDxUOXNQ3maoFTw0BhD/QzLZAfQfMoU0ddyyg2KHpE6fZbf30jpKZRBb
	jSBoKfsPpFWzztrcwI0LaOOOzHTOXm1He0C2wkUpR9IP4OfZjHO2Gm3jOwCVY5n4DOnmNTfOLCE2t
	gnCRYPGQvYbGDuYdXXVkOz9ZKLil3WSq3Uuo7VZ8jvLtxpuiqgDtnS2fT1Ozb62tUeTuBoYKxs1Kx
	48ewuB8y0/+HZuz/80Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc588-00000001asd-3zoF;
	Fri, 11 Dec 2026 18:14:04 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc585-00000001aqR-3ViH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:03 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-862b3938d98so753330a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012841; x=1797617641; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=fj23Rvysg0OXJzFyeck0rn7qf41j2VvwMJUghoKViCh75gO7oiZfci4xrc26gKlZ3T
         hpnE7ufdNVUb7rP4gr2S+3mr0i/zDd62DhOvgSwMlcBNC7R91RVRyba3Bcbp+rmJkeT3
         VzLi8N4Uuq81hM780hOpGKrlWQnyK0FCtN8G1G8eGezrS+xkL9d2p72qoPvouz1kuFBY
         H/bJmTnRv4idxO0GTV0wsab2aCqPBh15mpzIvBKWQtV24EnscPCXN8jC9uw3e0E830hS
         g9/xy5IlJ98FmJW3N9SG47CBtfsRiFNyTNYcWpCFESWE3rra+dkC3XCMRJ+6KhY9ixyO
         7yLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012841; x=1797617641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=eeyKClneLXL5czjWa6wxexRTYyE4A3cgg81/XlAHH7jng0iHXWYTMTJb7Dd93NTCi1
         ffVT3U4FLZsbSitErfPrgsQZ9E3dR7A72j33/ln4okoy4lnyqAR31uOe/Onq5T8dl0Yt
         DwVAUTEkWtDbyEA5LA9Z4XXxdrHTP339yWZU+gJdbX+IxxPh5Hi1QDNfTZeB0JE2AoJd
         6jcbmlCgPJSxLo//3d5jOY6PhVUzeJEqFSrWVSYx1uEgypCjirTUBZA1z0EqCn9gohf0
         A8ZJG/nSd5/xT4PffZseKl+be/KlsratT95JMREdz8dBAOqsV3qdtI7//6vo8HSDSNlJ
         FSbA==
X-Forwarded-Encrypted: i=1; AL+hErE5urvht+hhbceXABr8dvJRhatriUSpxL5Lr839A0bGpL0kG2NUqiOlbM2ywczq631FZtLGhE/yMfo2WVExCYoU@lists.infradead.org
X-Gm-Message-State: APuU4Z/o9ePzlJOHfAdhjzh2DRtrwAcsJQ3bzmHKkWtVV01PTcoUCzHZ
	b9WPnnKK9ajLbmrys/uRJyOVXn3tGbXpuFO+h1CqRFNHMkwjBLD7EG8U
X-Gm-Gg: AZFdTZdtpxALK71a+/1C65hIMmDVLK2t7zSIem1wXaau8K1M8k9s2+4bd0H/nhkVd04
	zJlJj0lvmaPIekcwUFszlgEd/clJD4cLn12MYHc4FI+PHSJEla7tIJvFwZKqysk+qdBiFbQjOVs
	0rw42UsFU9vZkKIB+kXfrv/pKFfj2xYqHQl3VPnob4lgMzYSXHHaD0iiuQo/esL/3SP835rn+1L
	mTM9L0ma5M+huwcCqO7NIKs53RN6f1arNoE+91ISwjY+y1k0U/G4sdVhBFRl7aTOPUPKjFxM5Wh
	spv9HN+Q1WJdhpt/OJvSBgo1h7h7jBrvuCi0uC6ysOcyz0GoiUkzNqnvErscKbzDVsxobLRzkOd
	DRaJWCslbL1eW+nSg9WY9YnEw8gXv5ArEkeYU74yCraujU/Y3Xs78Vq43jY1NMqqb2iaZaeEOM8
	2dCvysE2jn+A3WpBaG4/whXs8S+l1QO7H9kqHXGMOSUWttIoUeWRgC6H8D/F+4s8qsoQsYvRD64
	vJc3AJlbrHPA3oMii/vAjbHn8QV6m2+y9/Q19COgACzPWOU/PdP3s6YnSbhOOKIklACkuwA8JOB
	QTDr6WbHZHjwdBkENYqZJlAC356VXVyAQZX+f3digyFbDikY0KAmBewuz0l1oOhFpIzVzC37aae
	HwbUS84B7+oUsmiKwSPFvA/84/B6jfUunwXGcz8+kyGBRv+tJQxUJnluNohvS6Z56Zu8nsCILYj
	Tal8EUFLLQ8saljH0+IXbVpWMMU5XUwjWCrf5soVndNvzpI/5d1b4uTXBEEQKJeQ/SfPwI27lYb
	O4=
X-Received: by 2002:a05:6830:2e01:b0:862:c4ae:7ff8 with SMTP id 46e09a7af769-8645bf214b1mr3538228a34.7.1797012840746;
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:52 -0700
Subject: [PATCH v12 01/11] serial: 8250_dw: allow port setup to report
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-1-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101401_887248_41DC4953 
X-CRM114-Status: GOOD (  17.53  )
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

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e9bb1df45e33..7d2920106f58 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -766,7 +766,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 91b3607b64e6..4a06dec6e263 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -208,7 +208,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -250,7 +250,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -270,5 +270,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 7191cabfb086..4d32651956ab 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -100,7 +100,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index fc9ac24340e6..db8b685b77db 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0


