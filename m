Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071C8606A685
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x47A0HC2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrncPxQh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=; b=x47A0HC2m++dZB
	xq4Dn7xmY9kwTt0M2+2lEi04HRNEzo171xWFsgCciGovRgjDkg20cUvcpXCQebEx7A1CD4N2SC7OH
	lA4o1WphtZ8UPicN+QTfeBUNWxPQjNxFG3lIsQ/o37iVQ9VabcOThyN7mNbMFBVFHKYjxS+pTBlRw
	KOBHBn/6FLARG/5u18VOB3mtKwFXS6i+vU4s9zX7vNAMjntsowaFo3LOwY8qcyj7Ffww1+PA+MuSd
	vy8X3cYn1/K7PLcJnJ76qo9F2vd/cg6fWRdTS0I2KFZJzrpItLBgFdvJFNJNWMO8I3GR7OHnVj0CS
	/WYVJufZZqJ/KO9emdhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgw-00000000Bve-3s3a;
	Thu, 17 Dec 2026 18:59:02 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgj-00000000Bo8-0eyG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:52 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-864aea1604bso438878a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533928; x=1798138728; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=CrncPxQhU2uEP4WT5GbuUbRO/RWh7rUBb/niJTuo3z9rNFrp5QB8aEcLKwF4D4C264
         ZZsHkh+rOa3o8e9k85U//i/D0Oy51oXHnZqUIIMfG1UWOiksQfnREZ2+DN0T8MzmGs7T
         sXYxpI7w5FJtV8CPkiU2CK4h9xBgB/II6yC1EI10DoJrqSejUbsyQMJe6qRUUndTZg6k
         n6ZGN8WQduycOgBNo6R/lPvqIDARvAGgqn2IrPkUqeqIKdEPlpKMNYe2n/0a42YgPNCl
         il1qcdK6JC8ECigMQKoL1lJgKnxQWIEj8c9uyg5Rx/KeZRnHaYeE5/bJFHwdMojiprRH
         YMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533928; x=1798138728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=2ay1lUtN6exkzKufOz5MFlfB/VPUHC0fcTC987XefJw3vcXooQaNk/RgFFeS1gMvbo
         tV5ejVYRmTd8QTR6d2nep7GiNRZkYyqKlFrE4+Cuh2hhzNF3PsBRNw6RjJvGgQpPKM36
         v7HpKFR9qmn7Mj6xDMeOe/q6eZ536l7MNIMfM8kcc5LoJ/672GBjL6nNnpoG9bzYvRfT
         ptCZELtMOGSs8NB5Dy4IijDUlsBU4qGPIGRa1hcqmIJNCQZlE523zyMXlYqTQLAvnN/1
         gMJeCXY6fiXNB6zHTZNStX7wkCk7gW6W/J9ME3bBvSO6SRbRQ1Pc25F9Zl43WLYVWIwl
         4luw==
X-Forwarded-Encrypted: i=1; AL+hErG5ufzYkXGt6LUgkfHFdwS0fLQimRHpms3PnfJJWiRsSljIFUZ4NgYvI0qHVabTSygjRvIvxb8BJKVpkzVh1Tym@lists.infradead.org
X-Gm-Message-State: AB4q+uHSpKm1ZDAbSygJshITiTraq1IPXW/aMellwS5GER08thHBiEjA
	NyCGEo1U7p1ukSKDs2IxK+6LevT0lA9yt4VRApiGQH2ZRC/bJkJCePGO
X-Gm-Gg: AZFdTZfmEiRVROgGeQq+++KX/jWFAhDEtFNliPM3WBSan/vUJBRoSGbP0hzpUQG7TqL
	SxJKtsRNAEQO5IBlfZ33u9qO02/EHF+4/TCNt2QYgBTb7+cjB1sJeswKUU/MyUMnC8+LHhWyodn
	92mc+7blxVjdSwH5kfALBPIBAjUQ19yUm23vDsFPD48A9jxHudwAktc++3vT2Pjwu72wv3bmHE8
	DepwH6Idj9v8h5DC1eXcY4Kw3W0wpkbWrWWvtkR42ai19pgz2+orodR7JqFg8uACj/18eJfAlZ7
	d0ZAmFjKCrjvjxaCQ2cZwVlXgfGyCzlGFy20gCwKwG8JHxQbTbhl1cF0+6/2AGNza3erHidcoI5
	CiQVd8nTei7E8D2RpI/TBOrVPK0nDwNJrSxq/M0NH4FWdmtXVihMG3i5sMubstt8maR36FoAqId
	UdvK7DK/iJXlW4579MWH1DiCT3nkgGVUmyRiL6k5N6LUJjTQjL7h1TxbtjB7NdR/XJoKR/JhIN9
	YmTLl7m0f8N7AWaEMwkVWDb+huqXapq87E2jZ3qeFLHWh5llyf+vgXnAncMZ3y8uoblR/RfCcTY
	Si9/Ly3lWYLYSWjePjxcBMD7V7pxfTE4PwluC0ntBjZtLKvqNGZIzlDqKwgtMe4BgGJoUEfM06F
	OnMGzZASRXT2Xb2Ihk3AFkAMHjgM43qnrQS0uTFs0i3zABzs9b9tavqRPMQ2KeeTaoeAX1EsJAG
	GMBHPU1yenxNqf+Gg5rwHKwzgzcKdF/zBjUty8VGE2C3jiJk0gRezPs2Y0OLxgDanHkxDmH/StF
	IJH
X-Received: by 2002:a05:6830:719e:b0:862:9bc5:5c24 with SMTP id 46e09a7af769-8663044b2a0mr2276339a34.31.1797533927935;
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:38 -0700
Subject: [PATCH v15 07/12] serial: 8250_dw: configure the Allwinner H616
 UART
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-7-61903c94db4a@gmail.com>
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
X-CRM114-CacheID: sfid-20261217_105851_151016_C7E2B57A 
X-CRM114-Status: GOOD (  20.33  )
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
Use the shared DesignWare receive-trigger setup to describe the 1, 64,
128 and 254-byte thresholds, with the normal half-full FCR setting
selecting 128 bytes.

An immediate termios change can drain TX with interrupts disabled before
clearing the FIFOs to deassert BUSY. A full 256-byte batch takes about
267 ms at 9600 baud with 8N1 framing. Keep the 16550A's 16-byte TX load
when BUSY handling is needed and size the PIO wait for one batch. DMA
can fill the whole FIFO, so retain the full-depth wait for DMA ports.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4863aeb0298c..3f57f582e6b3 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -70,6 +71,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -140,6 +142,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -165,7 +168,10 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	/* PIO refills an empty FIFO with at most one TX batch. */
+	if (!up->dma && up->tx_loadsz)
+		tx_count = up->tx_loadsz;
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -691,6 +697,38 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
+
+	/*
+	 * dw8250_idle_enter() drains TX with interrupts disabled. Keep the
+	 * 16550A batch size on ports that need the BUSY workaround.
+	 */
+	if (!data->uart_16550_compatible)
+		up->tx_loadsz = min(p->fifosize, 16U);
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -916,6 +954,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -980,6 +1025,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0


