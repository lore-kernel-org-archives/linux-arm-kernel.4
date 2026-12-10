Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B658A60A2609
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pz9Tng9E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kr4wGUaa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=; b=Pz9Tng9Eo0psMt
	4UISJOI7KfmGw+LHShOAQ3FeEJQUA/KaxkNke8c8kiEJ13cLJWjBNkXKx0tsWhIQ7364b5Q3Vvp3b
	7K7SRXZueVD1tL5RL0d/6efUWIlU0lCJ9TliDuPPhcfGSjoCLSlZTPObtSLrCZNsWpL4r2I7TwuKF
	MS5IUFxwK8BEKcCoYsfXtAB+sHBwqTariJ9CmIZJ1P+6jvlnqEtYcHxT3sbALfO1mnmUfJlOahXeu
	lznvv6u9mKwDzjvKkDaF9BFZO4YL6zGf5i6yUGAVmT4k9tLbbhEAG8htrB2Nk/GzFZBgKBy+UoSOB
	s/TuSsL5OMbxQZ6E3gwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNY-0000000EJnH-13q3;
	Thu, 10 Dec 2026 09:23:56 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNT-0000000EJiZ-3Vfw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:23:53 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-86430b4ab3aso250316a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894630; x=1797499430; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=kr4wGUaaNAvP241RMt0h/qnR77Vn4Sl1atfV7wjYWOGe+MWyIfcC0wj28vDaiQIAzY
         5/kA+HpeGsNR7nSx8ARLenITWV27xJ8YvJvs3JU0kwb0tkcllFHs7wY7EIkKmqzHCsQ+
         lcpYYxjJBukk/VUQd2fzWsZBoTJZdyfu2Gl8BDGsMLaq+6kLE2FCZenMEXqtuSxSlJ2T
         JYWICDTdGCL5skCyool7VqwwhOZfzoiJN1ywXlQf0ayip+TkKfi4ZPayoO/cYaH14UJF
         SAXtAcTyW+YSqQ4g2xGtFqis3qtLhHsFcshc15iedUscetrXGum4dc95MOoMrs7qh9Wn
         1tkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894630; x=1797499430;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=BueYaJPgw3uFQa3BvNjMvG2WX3EQkxTs1W/aMr6RGNQSKngKJDY0p9lmfOHV64HXoH
         JW+EdBiTi7hoHCglXytzdw2KXGVi/LROTxegxEONog0OZsbTWqD1vNmFRJtUMPUUyx2a
         Eblv2tYlZrqdjZ1XirleXDX57KdvwSaLP5OPcYk3vpX+/izxhZYxB5NnOllscY/Qj8QC
         GFEclcZ4xe3phPwJGj29OFWImx1sFZ5WZE5EWyNRKOxV8w/xHl/XhJZU+f1EuitLeXvi
         AHhg3ohNU2T33qlgRfq5fcQJW5WFAZhCrXaBpxc/V53ObyPIhVdo4WOcdjHgW7sAorDW
         RnHA==
X-Forwarded-Encrypted: i=1; AL+hErH/XKFfO2MyVmdlBJJlIG3J+ROuMkFBlNlOw2Sg/OzpTbwZ/+fniDgpmWo+JODr0pxGMfUDmR7gDwJ6W/74c2Dq@lists.infradead.org
X-Gm-Message-State: APuU4Z+6lgyFJXPqpoG0olrss451ZXv6eaKdQzcNvURP4PgB4VrROXgA
	Pb2rOCye2znYsqW5L8+DYi3c8+473wHCBOisOX3dM0mUA0jiUldNPZiS
X-Gm-Gg: AZFdTZfsjIveqcPib9HDkRTDKWukatmsGvn5KvSwgUPLaSFqarQM8umMhXdZdgjLWS1
	m5ZxIQ0rD8t6H459DpvDtdavAerVG7afEiBCF3lvySR+gPaFO9d8AxkiRY6z0OgSYQmo6p0UsF6
	5TYkqsn3vifL3AccWJzgkxzVwkA+sxLZQE4yrw4okJxE+hfv+eovE1mLKDMj/YNGblL+yGsiPpj
	CSYVgoOeopbVlbhZWkugbWUauFj+r2FOtMG7N+FcAMoikWGzric1uwEJxg5AVV3y/r7aeVUljLj
	L6nKsjtQP2Df9wLdK7/LgSzKOVRbIIdjsG8cW6LN2SsiuhgLQkVbGQO8dLqlfB+1SNtQZOwmji0
	KwjOZwFx8En6UDP1lVTeiHt/bT7htXmkXy/IMv/sbtfvUcHS4MmRimHKueZjrvovTdOTtXMFEMP
	yJKGhoB+6Nwv0NxVPd5wGX/i7xff4s6urIzPiZYQIleOJkF0Np24xRAkHC9JJXTAUAo1wgpvsEk
	EluPprtW6HalWotRpA1qypK4OtDfUDIXDklnt96cLP4zDJ4J5Mi7TTgKJl74fo/EffbmsVTFb/4
	H7DP8zunUJ6PuHp9hWTEpErCx8qBibHGAQX6Jw9D6BLB+z8psQJT2EInrvQIO1Qea5dRCK2qzfO
	meZtCmKxo7ii9/efg2bdB38q2PLLpWp3NRjKtloABHYhBmXF0qEnS7fGh43geOF+vYDV5eUe0R4
	7I0ZjV4Xy5RKDnw+jJ09N4CinoN7wO05mgFE5P/LHqikg6qHjNp/gFXP6RiRV0icnJ9GY1DU64S
	HY=
X-Received: by 2002:a05:6830:905:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-8644b5d90b2mr3047413a34.18.1796894630568;
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:00 -0700
Subject: [PATCH v11 01/11] serial: 8250_dw: allow port setup to report
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-1-fe3dc3b3570c@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_012351_901887_1C8F13DB 
X-CRM114-Status: GOOD (  17.61  )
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


