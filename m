Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F115606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XTf4+qN1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJOTIxmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=; b=XTf4+qN1uiU3hH
	ULDsX1BW1t5ALyv0GIbjiml/Z/rjnyjIJjI+vwt3sfQERQKBbAGaOTAP8P97jzJfv0k8ab3HP1dZQ
	adkmLg4ulpLe5wj9jbTYiTMHnsH1NOobfJ+GwSnCIj7Xg0o4za1rSaVCyB4yPfCMQtzm72kU5Uq/b
	rhM+rmGwDdugO0bgtIwEfnjjB8JmgnYdB3X89WZAjda4UOHg6DcvhlugsEe1qhtC710Uu8054t3GR
	3aR1K4tOt2ToJeOUnFprqo0JaIqUt0KD5GQlDEu6gorfMwrKyazB6IXOVz6oQaaecBdqMvs6vst/q
	C95AEhOf95Zaqd9t1LzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXe-0000000HXxQ-1LkW;
	Fri, 04 Dec 2026 10:29:26 +0000
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXL-0000000HXjR-2wwI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:19 +0000
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-4d37b7b345cso472945fac.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380147; x=1796984947; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=oJOTIxmIh/1b9fhDnBkMQ81V1pMrE+EOzA97otTTV5N6Kg7KIIzr29lbEWj7tieWoH
         IFg1gHyuWjDKVlWYaZLJIzZa5xMMysLyedDSxfHJI4EmZzjBEtB+sw0MZ7WGGylPkOq6
         tuJiQ05VJX8GToptnDsfddOntEdsO1pNrz2Ku58Wd6VD6fiWKLnc3FA/lX7GB9BPk6+C
         zwVcLQCkULYN484JLP7FMA8PtB0qAyRwFWumrA4ug2cHoBfv3HIwaVvWUGVpFc7Z6L//
         6ySRKq0AUxPFbsUq/RknLbwgjL8gu546Tn9nhlq59MF8zM/RN0x8kIvZXnkpl2VaKB9k
         poEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380147; x=1796984947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=PZ/gK/7uWQTFjIENrAADkFFvRtBq0wViDtRpFWdfvOsq9oNsww8dkbjlYai8M63ZaF
         Ueaz2KHLVEiPlqY/uPbP57TwA3qP3WQ8i0cYZwo/IrPYe6RcInH9CPePH5DX2GwXetxV
         VoNJE3yh8T63B/D4OLD5MhSsBVZ9qDJCvV4YUB2zApTpYTnve02dl6z9RTkucGxNUAiS
         LwqRE8v0RsQSZPLwrJ8pyYWzch1ajnKC7KPowkP+hk282ZAaFdjEnVgct4XqL7BD2tQ9
         +hLJ3Sz28TM0dMeZ3PbaiXw/C8u3qtJyTk5SyiL4ilLqoCiwB0D4SNLTmos3Jpp58If7
         MKFg==
X-Forwarded-Encrypted: i=1; AL+hErGzNmAgDkg8aVJtGo8uCmOqKeioPaMIyKyH8KgaKdVJanxTH6gxX46IBpxl32gYVharVKUH4AOUmr8vfRTbqcUk@lists.infradead.org
X-Gm-Message-State: APuU4Z94zcg+bQJuhMf0NZO3/nnYvSmx429FjNAWpWXFQdveevt7xnrl
	2+XSCdJRxQgwaCQy6lrRkS8S0qraCOkf6X2gthId7/5LQV9Zdzs8R2KCX3jJ5L9KtqU=
X-Gm-Gg: AZFdTZe4VhPM6UDXeg0UiJPFbv/5Zro8YLvs4846S4c1ElbWarqLmhSMpkRpYiWRNha
	nZOrD0luKzY/lL+9BgFkLVHLQvedP385QdpvWgH4pLNg7+9MJ4oQk8mHkhnzQBXybOJfvYwffyc
	azd1nRYk6bwW3kQDML2KlZFKGgEMXsqVDZA55nJLHBpUsOZcmiTHhlh+5fl0zgb0+PMZ7wUCZif
	cjvXC7KgcaQBUglAkGhItHg3BJ3XccgV2/GSUaAUEeGMaLBxTigMZWzzTL7UEf/GoYiKF/DKl9P
	OEED2sDOmnD1HQuGTWfAcPWbVonfAxJslaaI94xtkDFblOcxZWa/+qlYQxh38MH8mG8PDLscZEJ
	DuhuRwVv3MxARCq8Z06s0lhiylw0pLViitZthE4yGHqdsXG7kc4zH+xDqjh5YCUTQzjLRDXmSZY
	qptaMxXqcMbP1jtToF6AxBMMWpumWK9e+dddM+fDjE1PZyJT9jai0CeCENauu8oFtR5rXqf6EqX
	HgMHMBnaQuSBBnGkVPcIdC48Ie+Uf3qjkWYnkzBoSmUvyhGdzTZdjtQFE7FZSvXnPNiEUnneECx
	ZWzvJCEoHVAuIMuqY3V6OqqKEzGiSvRSEEApTMy4nlNmVcIB41vq4YZHrSeL/QtRmoQG3HQiGgK
	wu3bJl6/kaqDHcMv541Qtpk8wodoUrTCIzMVznN7TCB59AAEISJ0oX1h16XyHcmTf96Bm5hVx3r
	WCU9oexvwyhnT62OAPpnQq0Yirs6rKdzzWk4yMY2nwCFgdr3HlQZVGNQ==
X-Received: by 2002:a05:6820:611:b0:71b:e2a8:38c2 with SMTP id 006d021491bc7-71bf21b3af0mr1190727eaf.80.1796380146709;
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:46 -0700
Subject: [PATCH v10 01/11] serial: 8250_dw: allow port setup to report
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-1-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_022915_030120_65208CD5 
X-CRM114-Status: GOOD (  17.93  )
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


