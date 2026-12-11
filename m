Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCB8606A6BA
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4DxyWKUj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMB2rrj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=; b=4DxyWKUj0wWa6N
	vjutsZzvNR2GuUj2ACqSt3ecGtmCPTRC9fbq32bU1hMIJvn5X/AmpVsRI20Vk3PzbktPwaB4rIJaq
	egKH5D/q4QQiI0FXrKYiJi0EWvB1Ttyl7edhKNHCfnAXczFDyGVxF2FiyXOGG4wgT6TLjsoVTE9r1
	Ao+UsC4mVk0Z9KKiN24BdCHPikVKWrdzkCsWtYYBPnpTaEadEikN7O1QM3Q6eVyK9BVfdNJGfyafY
	f1XmvUbLXx07e7c8pRN6pZkypHdkfje9u3n3un8B83/5w4/WvwvJG6PYDuy/yGN2lLlBce4Wssck2
	TAUOTMJo8yJryxtp5wwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58A-00000001au4-0cxW;
	Fri, 11 Dec 2026 18:14:06 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc586-00000001ar6-2w0e
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:04 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-70b875f6f1fso1635332eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=aMB2rrj8td3zIx3PzcNMD7xsPjukgkwn+hDzwmQT7MeS3H5iYOTHQY0aClUsFscnqp
         DWHStqqQEbv2/OzpyeltrTYizv9gJaBQHy2O1GHkreT6/LNTHVVWHjNyRafgLpLpeO3M
         XOjJkTvV4AVtgPZBSWxxtgwtD3m0IVSA52TRI9k+6FiP5MfKnsu2bq5ODHWqmtAEmwTp
         IifJgOah8yn97ub/D1Cdxuqy3VrHDQp6zE2jJO295co0IWu9/KuQsLwTAja6G0a4nbAb
         +6ZMhKX74+MUiyJgj9eoa+M+yAP+V2loUlYQK2NkanjWLyJLp0WSU8ThExC3AMyxsxLP
         3SVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=b+a9QveKzCdZjTf/CQ3VmIhT8Pdefco4/+mdgGj3q/iepoE3OL43guAXZQuhaT79qf
         ApxqflzwRO2VCxdCK5bJ2F5DmbtUi3zckNlMmCR2qEyZO+gGXN2JqgRpfDmrPkKm8eTm
         t+Jvv1DsHHw6kKTmj8Ay2SyYIGRXdYX3o5/rahWn7Gpalw0YV1LMFx+vMbBH4jV1cahl
         VxgcXLw7XDX4i5BZZKnXUCE8MHsnRRWQimp9QYT87ISQlaGRcQHSgweyfEHnZg67PTP4
         eQ0Ue0Gk1ikOBzvbUDxw6/WkMtj9VCcuWSgK4k3bABYxeCogYorkM2et5HLSXtWlcTWR
         ZGIw==
X-Forwarded-Encrypted: i=1; AL+hErH43v95yXeH2y87pBvNUsKGQuPGZDTUUd5kGCo8enw8PjWnI7XDvO0fdyuV+mRysG/fpnuMicl+CQo1a1ZiVb1H@lists.infradead.org
X-Gm-Message-State: APuU4Z8o0pOg7JVwrg+363f/O7rm5yKvjcO6ehDKM0nGMj+O43Fz29m2
	UZ0xrY0ArNTPXyAzOS3X0+1pAUMKIhXtVbKsegrbfVHBtzw0oYRf6O3iczeozoFv4xU=
X-Gm-Gg: AZFdTZcIJscyS1GSacN9T/Yho9Zg3DWRtWSGtAIZfUC8ucoApPbsHOvqeXjeIDbnRMG
	Ha1b74/fB4q/zaCpeywBDADdXLpZ5PbtP3tgY3Yu8KKu3HIaQ6MDPYDeDLnV+FiS1nKsAtsa8tX
	odgn2nP35b91ZnzHttmpKhOpNle6iAEQ52dBEpMlXtje3Kgxan8IAUe9/HijpN3FgZSCQp6F6P9
	QGUVYNnGCXNqMffqzb7PrSMV7e/5JNAWTVDuE17KdSDc2m4JWZG963j2X7jOZquNnwstGMnhApe
	UGiIzkLI/jebz+pLoKCWlmfQJeIYt7iDFLIAiRpQpRAgI4wKZ9tTx5Wb8i0lHcK6KOrNfpeIrxe
	qbBr5BWR3ZO53GpcLiMrbGTYoYIhSqgghBspb3QpAwYnW/xG5aWXNXVp9RVjVkDMXfr1rCr3tAP
	pE9JDSh0iESWiqNoPOZKS+15Yge4ge+ZfOkcY0tJ+yDs3iYuox81NdfK7gJftjh8XsJ9CYcmLA+
	a9K9b90Be+1lb9myEe3iXJMLY2z0N8H0WZ5TQ4Q7hfWHo86b6VKA7ZxBivF7uKhICBjATE+elpl
	STP9UG5x2uYQCTEZbK58gd00qdVfJyXoKlFyuX5O/VdhxHQNcFmhbJUVqXkNUM8bGksiFwt0Cq8
	PBJszdW9mMD4glGbUi7HOPhmRx7mVd5HOUstv29IgK5xzT6B6SXxrKUnYRCpMTUvAdlsrf5ssKg
	OlpeoMr19Sq77P5069JibL+lAze4LVGmmIj/+bxau2d128IFo4YU10lhGs5hvli2QNqQgUL7nIV
	N8=
X-Received: by 2002:a05:6820:610:b0:6da:29e4:35a6 with SMTP id 006d021491bc7-71c4cf77949mr3067994eaf.52.1797012841668;
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:53 -0700
Subject: [PATCH v12 02/11] serial: 8250_dw: select port setup through
 platform data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-2-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101402_756031_C426A740 
X-CRM114-Status: GOOD (  18.82  )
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


