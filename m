Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBA7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uMqJguN4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ECOJAUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=; b=uMqJguN49TODy8
	PlBX38rq3Ycm8PmO25W6jj1HJfzn3iV/Jir+Ce6e2wGTGY9kXI72bHwRnPrE79zcbEr68wEFq2cK5
	bQLZeah8+f/5Hd3WqkplI5ffKsQOXpnRWbojFO34e27Z5h62F3f6PefEpjC4Ly/ScZ6MFw1NpzJ1A
	36/OQoFl4SuWMPxuwveCbnFtvVmd83vETwD2RBE2A54vkuTwRcF2ASdZy3ORkxMcIA0aH0LYpr5LL
	HY5VZxhDb8xuV4Sowq9pjgQ0rsvHCAUzfFEzKJ0Bxn55fq+umPBASq4j9MaRLIMdV6psFNQKhzkep
	EG7JQgoIyOBBHiwJXKYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dh-00000006jXz-0aTe;
	Mon, 14 Dec 2026 08:42:33 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dc-00000006jTU-28kb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:29 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-4a85c656c58so1566895fac.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237747; x=1797842547; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=0ECOJAULevduE8ZMgfpGAVGIvzsUaHcYVDGu5Pchi8bReD7q4FRgFZmPnxKobfF/PD
         sZopGXzxNiaFmvE3Rr/hKci4yL2pmoh+C1GozFTJXvTQxtZ32O49ixBmnc6AdHIuI8RV
         aY3+V48kVfkwUL1GgWbFA811rPA3pnkde2/RLSGlgTiLYVyXw5tgQsii7WzHtEteYUAd
         jXUsh+GlUJyerGOmEYjbVFnZmo4ciaWL8Fv4vKGgrGITfeTWbK7i9+hxhyhSuBBkJwUm
         GIqNyMlNZC2t/+TljSFfzyr5KO5aXTPE83qJ5sYT/TnsL7jcyiGPN52nnghBhn3Ue2Yo
         Lgfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237747; x=1797842547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=tMeslfWxLmiGgL5friWgpIImW3lujBtw6naPVAqgt916F3ilAnB60oUv766e/KbFn+
         gVyfGfVkqN1g+CAVn9hhrfo8tjaHBkMMu7ZTClQ9J20YuUgSJFVCXQDxeIAcb+Oycncl
         5a0tQJcdkWdhsp1Yc4QCFy25NcI6Nk0BOYSpwYlsIl1kfloxM2zYfDua3unrhCd2Hd0h
         oKgZb46hH52K8EKB7B78cL4THZWjF2zBbsLdoSSKzNOfywKxizGgyNtzEama89RkFUEr
         YKnzDbYJKHJJiHul8q+yrtXl0YNAn+0bdf8LpiiRXdmCgyfEkReSYkvNZfIfICJS+zV6
         Rv6w==
X-Forwarded-Encrypted: i=1; AL+hErEDlzS2y8Jy1nW/Oflgkxt1ha0JrK4W6N/y9fLe55fGyyQ87yYtgrVv0qB4heChPAZl0GKScpMhDW22VJnpAbPr@lists.infradead.org
X-Gm-Message-State: APuU4Z8dNpP0wOvsCUN9KkEh5bNd1mEDneEG+LbKTl2ClCLae/VFbaJn
	tp5lsdW3saTDNODqiMvT2kNqcDGEtrU+hPT8MeqDyECZ/5F6qslqZalk
X-Gm-Gg: AZFdTZfIGukCj1Z04fVYPXO6JNrMpo+f87HcattCr7Byx33mE7ZyEeHQbeAXEsuqxcR
	Gq/xcUa56EIZmjuEpH3iHGNVSGEESt2Bo4zTLqBinPmmZ+E3fgGoTMWzA14jP7QAVBZiXT/de7N
	fg4zYZp3ZdfIe2yRb2tJY6yv9hbZJtdQ/QVoNPgcDMm7UzkoGcUxFt1DyY8tlxYY04IxGrSXIu9
	KtB02YpvEvGvIcY+nyK+cpYIxEN2RdD363Mu+BvnQKnCFfk4m5s6ZiX2kim49xXylxrVmxGRzEx
	60j89oa8b3PMGCUMJvqd+GWP1mEZuVC+D9cpQVV2zpqTBwNMDLJ8q21wpzJKmXsFQM5Jc/n7UVi
	+X6yadEto9PbVDaHOiIEDG6DV/FNt3qG87hF+/8HTW6BZWNt2gSnl9hvsc+9bQevlInTgiRs6+Y
	tD+wvVT2d7qmXjGTcJE6ixUVRDzYnU+WJjYMjNiuYDCqo76FJVpdtsb6FhAr/us23gDr/YW+WrS
	iPun3EsEcRNzMBLso048wSCxM9ZYDtks7wagOE1MauaMgrezSMBnnDUnPjA+bUW7Z5VRkoc23bp
	dHjuyUsc6UbPg/SyUN0zJuEhKwvwUhqxdKRLBa7t+pifCwtivmD5e4LfWfdlPw4AEkOJUNkzBYy
	YS2CYgGiNwC2rydzjHF1n+3weoFVeSKd2uJ8BGNOQV3//bn/E11LCZK+FcYNz6/g3L71mSV8UXY
	o9QZ/i3tDF+M+bByI81SFkqDRDJnpwjD6eJEtE4aR7iZsvgUmPn29mikKoffu/gjr6n7JMTNu/e
	gTv
X-Received: by 2002:a05:6820:1341:b0:716:c870:7eeb with SMTP id 006d021491bc7-71c5fcbf44dmr6496073eaf.82.1797237747468;
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:18 -0700
Subject: [PATCH v13 03/12] serial: 8250_dw: select port setup through
 platform data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-3-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004228_567230_F015805B 
X-CRM114-Status: GOOD (  18.95  )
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


