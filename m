Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7419E606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=men1VC2w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7gnyl5b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=; b=men1VC2wASptXg
	CjObzRruRo/evgg0iuYP2+K1595QBW3tL0iiOlYFeN9jTYS+Ds6kAYpifwfsKtyPOdB3ok4eQet/j
	SxgXTy983nzz7szOn5F/8aRftzby3xH1h268Iod16j812qNyp98tJMK1+sInH46qx8XBWC5/icOaq
	ZhJuFiSMUIdtp4lcVYJWp41hRUWaLpNjQV2/Tw7Nmux4+9YTM16Fsi04dXKQ81hXZ7/EJmpC7vNvu
	HnLIrE4oRg9xuL0KSAu8X1RPRJGM5ERjuwC2yROrf9as6X7FkCWgCPq30pgM3nrKlIHHZQnAdZMiI
	yZ9fMOFojZ4Svm3VCE7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhk-0000000CGDb-3Jp1;
	Wed, 16 Dec 2026 03:29:25 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhX-0000000CG1F-1ogH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:12 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-71b0d330acfso983106eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391750; x=1797996550; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=S7gnyl5bE3K198E7ICDO6pdNTxpU8kMB2QsS3sIH5CKTP6gEcBrOkxxw8Epek6mCk4
         Hs01MxaERLzLOGmzlTZfLT7Ms5fJ8trrT6uTK0PNCGBm7QMeXQXjrhSWaSHqeW11hX42
         pMILAk0tDLumB7nZbp4vweu8u779YnRoFnp7PoimFxc5aIaT8tzck+926eMOzLrb45aX
         atQGwv6+EtKa+BtkM7q97fDtZiSIddwVDxRDlyFau78roDYbTcZj4vlMfpbjnxbRjCoj
         va0iVA//TiOp/JWK/wM4sDnCC9IHPy0GlrULL3Z+dwOLXDEM6vaLM0Yg8jCN5EfVgh8b
         aSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391750; x=1797996550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=bBESjjx5nDxWbrSN1jTauDC8SNSkTz7C9l6AmxeA4V46aRJxCZ6u90ZTJ8HgQTq9wz
         UEBiAUZ/TmtXBvHrM8Y7D91BtKAov7DvMdSBgqGnNnWPZv43OngQKPb1rps6XTOTPVOy
         j5KjN0kwlz9fAmqOFSdkuLdpsUIUjan8RhGrHS2i0e36kgNYYQU0uXxyy6lpJRb3rBLe
         /WN5eyAea8hbJieztAVXdCFXEFH+pFLZmo5Fg/Hqt25PmWMQ81ZARi0f5IeaGvGV6aMo
         2V/35tjIolVX1XXtjghP+SzlECtK7C5Dej+LBTQNdEbiP9aPoSNOsw7PXw/1MaBgUdGa
         RQqQ==
X-Forwarded-Encrypted: i=1; AL+hErEpl1C0RWfkzhOKJLyHHaJGtLPFTFaCrP/Oc5QCTCaB9R9+Ahcdn+Wh/4fT0LS8zP0Nlncl/TBqWc3KQXzoUpFB@lists.infradead.org
X-Gm-Message-State: AB4q+uG5gRv22JfRDdXEUwBWEQIrlb2uTdWfWI1DGeDlnbf/td2DIoHe
	k07ijUuGe15DIhXFGyCKlMKwleAQoEzHWuHZU8Af20cFLMv3vex5Tbnj
X-Gm-Gg: AZFdTZdMRtJXbjdB1ZTJM2vdHoH1nq8kNGyaUFDUcQVHJSCevHQ5A8CZNqHCbC1VMtf
	zjjLiNVVrnLQcTeAVMAOFYpFg4HeOm4loHyk/hd2c4ir97KwrgJNsee/ua/3G0MhZIRA7LrVzaG
	jK/IdD6AjxLINu0cG3J0/7HlRutHPD/fI3l48N0yZG7jqjNW7d9SAlr8f2OVI9lS4BdMtmRuNHp
	DE8X2ragA2oE+SeDVohr/6k01pHmepS8aa+x3Ibhvv1knJGk6h70YL1KAAqCyJog353ofIHJU4d
	jxgSf0q4mzxFG66qlsmwU/XAsZDKVSBv6CckuPO7Fz2FQttYx2HMNLsbW1ZjQ86GQk/vK1wpQpy
	XJmfye+56CRpWaBkPAJxTr1hxxTPOsb9kGd8vol2DzUHcFt64jSrBbYyo5SejOTS3FEbkoLzJB0
	QbF/exoKbWqsudabG4XDN/G1ZTNjpEw2QiKbqNysIVIZJ+JdgtGyDvjXjFma8grQANe3EwqCazr
	nbVKieNm0nRkk1zMiFvOTkyw0Kqc5563GdImID1YbfmNjcyH8efmUUmwKyJTfq4jj82H4Bff97D
	ggxWYSK5RN+v83ytu5Q0mNOMDJf5MIYLebElJIkx5/XzJmA/DFo+0LehUAMPnnfjGk2R1pbKKYu
	tpw+EAtOhrSUA+287ozkqLEfd5MNDcYbvkNj8pUq4cB47YrRpYXRroCWvPI9HIeJKMQanE7Jduf
	3JfzxaLF4sDAfvifH94K70g8l2LhPgr37nVBmsg860R1FjPrDmAHH0qJo41YLdd8UChzCGsYw30
	NWltBUlryBahE747Mz+9tiw
X-Received: by 2002:a4a:d0a7:0:b0:713:d536:1d33 with SMTP id 006d021491bc7-7200147ea7dmr403519eaf.46.1797391750291;
        Tue, 15 Dec 2026 19:29:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:00 -0700
Subject: [PATCH v14 03/13] serial: 8250_dw: allow port setup to report
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-3-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192911_486899_77739990 
X-CRM114-Status: GOOD (  17.92  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 5414ba6ecb36..06cb9dec0db6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -834,7 +834,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 0a2bc8a3c91f..31d0c58e1d80 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -220,7 +220,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -262,7 +262,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -282,5 +282,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index ec3043cad899..7a823362e884 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -99,7 +99,7 @@ struct dw8250_port_data {
 
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index ef390fca1ef6..b1edba4a5731 100644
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


