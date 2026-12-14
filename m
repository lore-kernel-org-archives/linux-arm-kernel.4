Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CB6606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jey0Ux4b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzbV8IWD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=; b=jey0Ux4b5nKTaQ
	vwRyYjUHBIDSxxB+B5Br8egLjLHP9K57PdHSQIy7hDnvQFeOi6LtI6DqM7+vLOVChtNBiWQlh9M8O
	0B9MJDyuPi7zZJOkvEmbGFPk/YBTw5hPLLLZuh/aDH7rtr3o5fWNETPiiLSgNMK4+p22xd2hPGDOS
	LM5L4lJoIChd8xHgSCdDLrF9gDNTpDEtq7kHEpfTI6WhRVA6RI3ORDl/9/uOuMRapVvGyvBpe60q8
	siVHZ/mPZR/dE7II4JIhyEY0rBX1dKd6qECPlmmsbVqz0c45ybtOJ4M+8q++TuIl73r6rpoZuKgnp
	wWhLD8ZamyRqcWuLmi6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dh-00000006jXj-00rc;
	Mon, 14 Dec 2026 08:42:33 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1db-00000006jS0-1PHD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:28 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1777473b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237746; x=1797842546; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=NzbV8IWDMzglkrIUMaetqhFGzLS7PR6pp7PG4ABOMwR3hQ5U1u+Wln1Pn+WsB0c6s0
         pnk9bf+EwmDqNoOgcN9YKcSzp6s59wAbry8vOd+pIIE0fFQLUVAqQngLWjoQ+AJE6Jo3
         oF+ec0XTBLfzFWJfYdu2lB2exKxOYXpiKttS8sL/37Dmu+K2MuusE+3MGijxUmpAnYL+
         k3gSGY791Mn673MEFR1ZQQEVwdzbfM3BZsYkG+cJU7KL6F24E6gc/CBNIe9g5yn1k72Y
         bwfqWb1UOp9zidn622XnaWuRKrplLbt2qOcyGu5vFKMDP9fFTTfWuuI4ZONe8t41bh9Q
         vjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237746; x=1797842546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=B56ExU/dk4cZM8iam/9PkrgcQylluFGdfEg1zcqc5SqfrQmqONNvRHCOCw/8/zJmDG
         BpUUhebf42azLz0xWFbpItlhZeslRWeCCY++cJvzAGqqPf18tYzWQlanVWdm9h84pjXe
         Feie7xwbg1lFCsmyUxbipCA3vckvCzzc4IBNtLe8C2wTqh5cSUpLjyRjwmHGE/bZWcek
         lTwEz2nyO3nmyQrcLQ0yaYBF1s84IfSV7NlB4AAu1Dju+jLukpP5I5vRB1I9yh3+lGQO
         GovuXms4JULajYPrB+H3fD4TQvUqoXpVIjkkPCKDr/059c0BKyfSpKRje0SzkWZhRt9W
         3nsA==
X-Forwarded-Encrypted: i=1; AL+hErEpIUzkCsX9KJbS0F5MvU/k2Gh6SIusqVExMudxmT28zmbT+LcXdj3jgYmF7K4swAGM1vQnYaXcLHrBs3aDgVm+@lists.infradead.org
X-Gm-Message-State: APuU4Z9TOEXMWA71ov5APYgyZB9EKCgZkjKSMtjCQj9fl6SxCNrB7wxr
	erGXITJ6EBHZKgoDFG5DN/7Ln0SYSbbkIvRT0je5S0HN1tsK63MiGUXj
X-Gm-Gg: AZFdTZduW8G6OTCEVv6YAuFy9xBflBLyKScOSyRQcGEl6Wz1QZiBo9odeGZL25fFSOL
	EobchAOF9c2HuqdF3HsQSht+T8D1Af27y/FwzdSadjBbteikT9jOcSZJfH+fj28LA4PclH1s1iq
	nCbTxNOzqSCLOkaqheJZlU4bXpBbbKlBd8Fgswv8ldGqHX6KTraeY7n73xwtAELQm4mjYTwW4Pu
	lgXJS9kIt4jFoJgRRfR+9BKVdZNZ7cVBTQ1u1mY+sSAIbuFnXaYOwD0e35rcE/7ZzSoZZWFfPp2
	dX6mQqXlTPWCTCYde4e0lwB4PoVLuKyFQK2tmRYKgOTlDBD/yN7PCTXNWrRgRX+1SmBnZEOyt8J
	sLBgnrn6EXJ/b4ys9D2ayFdWMTIpVAdd8eWNeT+Y/ln8IF8mBM7mannGpkvGCnOeVPGXKnCmOhM
	7HLy8rdSbktNcXLgZbaKLbIz6LndRUOpsrtY96X5hOpQaaRpt/kxxLIaMmBR6rv7z8JglgRhvd4
	neS/DJHQIfXeLg1W8RgMvTXlh/yulXqCtlvoG6SSMtxdpm0pVmEtZebxMSLLSJR49RK81ywM5bT
	7//UuiXzktPIOnWGuV+2jiDlgVOAv8HkMCVJH7kYnRppjojkAMwFp8xhFvIgjULyCRc+v9xnf9v
	j8KvseiLPzsiEog67GG59sBT4+zL+jGCm1APv8uDsWn8AsYgpFZUe9Ij4DmtwLc+qF1/QLkYssz
	oIMPUp3Sh9GnJ4UqYWD3i+F9Sy5TTabVU+xar4rbtz+aILKWL86vXgRQ9s0qUrTuLGWraoFh8Ff
	ixx
X-Received: by 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr5821446eaf.63.1797237746331;
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:17 -0700
Subject: [PATCH v13 02/12] serial: 8250_dw: allow port setup to report
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-2-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004227_385247_751CFE34 
X-CRM114-Status: GOOD (  17.66  )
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


