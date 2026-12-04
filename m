Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5428A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyLXD7x7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R4EmW3LD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVdPej+E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=; b=ZyLXD7x7f/ZgUK
	69fAWgOyD+nts0urb8TqY+/4K4hqXcqFxi3txh0HaSCY2re00rYqbKbVyw71YNz6KXHgsUrPnNJ53
	96UZ9WViM27ChetKm0bJjwBnxleG//ndRXPJDbV33rBGbsWOOFLFqvQWqH4pBZWXXgNEtO8blDjEA
	HReGFiDqJJew3rdJiMDJvqH4pMKxQ5lL3XTxPJknNfTPWgDykElAWoFZUhBTrQGSXTgmR/3oqq6Kp
	qcoJHRMcXgI55EzEJL3/zNBcXt/FOtyFbwC336ChPvOs1yKe8MjmX7UUEVdJEYSoHrDeYR9zCYCsp
	vbkd8XczVQIuYYzGPUnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXw-0000000HYCm-3SYt;
	Fri, 04 Dec 2026 10:29:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXX-0000000HXqL-3ivm
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:29:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=; b=R4EmW3LDGvNoGdQx/JZEP2UAK5
	nwJfENQLsc61zq/O3N1YSrIZOnfRo6adMboQ62Jo9qT1lGJdaOMVahOO8VpWOGocKvjQEW6oUkDuB
	bQugR5RZBpfgW1v9eyPZ+o6V/HSLjoy3LwqCw1JYJqT/iuwvBtNogkI8vzKbnwNUERzyGYXvWQsC1
	bUwEwpOnzczkSmDMcrivcIgl7b0y8tcZOYMHPdo5cNAXtUxoHA87fIVXDXzaOPIXScUzrL8J6oSbM
	nZ0okGd6v0TB1hWwNO6osqam0o1MNyTNW3BAz+pSTtFi6zZXIM+n03lKfN0UbsW4qXNJ+DyE/uxMv
	s15O7SZg==;
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXV-0000000EGEo-0jCo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:18 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71bf012f440so452291eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380154; x=1796984954; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
        b=JVdPej+Ea/Pl94SJPy9QIrt/AGj/FIpDVc6TOdkFKyhcyf2WjGpZww1nn4qcFjThkF
         p2FTwRYZ64SXZN3vBlKdi74LEt18WmCbml6BBrjfPYNK0VdN/f5HdJGdBv61VYqLtN6M
         jOVZqa8UDqlIBtyV/ZyklGdCLHG/ayW4/JnIFrDFBT4SABGEWcKz8/aDXUrJGuc2SSit
         YQdbZyqLsfiOiAT0BiARWh7r2br7pZo/uAeFZSNzo0swvWZC12NG3wNt1vomhU9Q8zVO
         kyWbfx4yPQ/pf+W9JIQucypMxuRUDnOODI76Uc1XY9eJCkSzGoAC3KQ0uWblaCAtmQti
         HU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380154; x=1796984954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
        b=rfLC1IFnT4zbblda503D208q2iXtl02TIVNHPO3tsTmjz7CR1H4UwT9y1YaredxHDa
         l71nv9bTGYwog+DKaPbBiq/tF9cEBEtRcnlQ8mlQm3wTkar3XkZ4K5QkSzHzMY0uFd2D
         13gY0gC+8y5GYRBoM+P7kfg8j6wa2keJtov8wEgWHubgbQGBvYjrdZg/AF1cw4lrNHc1
         XepD3cD62QUzZNz+qpZPcDcQxVR7LFEHc5fuVKT/8vxMQsvjl/KyhFp2fPRfc4J318TR
         Anxuys+AG2jO8wecNSzg2RNZes/GIqcQDbbwqVWtzKpc37/Tpcgvo1Mc/vav8UK7XMsT
         Monw==
X-Forwarded-Encrypted: i=1; AL+hErHqmT1fuFleURtDaIjPTPt/i79fwIWpjsGaSmxuk7n3f1w796UVp2DU0NP2vqGwJfVHBhomwQCMcJToqwCyOsGk@lists.infradead.org
X-Gm-Message-State: APuU4Z8MQRIhWB72+ICXNzvlBImP+8PZIG4JO+Y/uTKr1GUsfdn7eiLF
	JhKL3hVf5OYtDxL3tj9mx0B9ukGAACxdnemkGP/fENUWUyMFnOWitmpx
X-Gm-Gg: AZFdTZd3OTPlTaJxIbKb06seazgj+WjTeLNjy5nNXxIBVVchFptKphsciPBkVtV2Puz
	4OlbCLuGDC/+lYO0SFfmd8aE0wEO5zFKO5nlzkDrmCzvD6XiMBBSnnhkK8f4toFnbr++yMB8bpz
	FLAUz7OGt+fQxJQEusO7FkdeoMB1zIfM0b/QzCMD7iOIt9iL44mkqOql6hfDgQbDmvVWZBAgFor
	5j56yEExFkwNMI2jyWtvHEA7xMnOmecXhw89ton/cRk2Q2nytacRTkHFI+SFw5yu8R+ESwpVaPg
	S6PUGm6XqLW18wdDcFtVR8mVczKm2N/JeKsE1y3HO2vN8ARMU3H+MpmknKRXMJTco7kcKYnrqIZ
	vBwrWgte9VXaMVlgDgyciUBw576VwKOAkqRQk/cxgEW7BkRpEwEKuzI+pZoEgq8Tdi9VF+E4qMF
	+syI9quaRTwl6yALS1or3NJHbrSTjQMI6tloRbECJ0Pfv27JJ5iIlO8vDY67U56t9SkDKLSNpGY
	Lzx90ZcnJsveiumpSAkdl5dKmXYL+ufqV5Uy4xZpv07xBUNsGkMrO0xvz4ncazk/81saTuyNXBs
	KsEDB+5P7zqV7I7ghs2RZzzBDmsylS8tyJpEr54yJIrlBnC9NoCLucCgjim+CH60SVNuqtpuI3y
	X7mbmyS1f24M+/rF/6+WhwY88Vvxufv29Sma6osiq13x1Ez0+r/MY54c9wja+iyXbtIALyNFxav
	W7QMLZjr5n0YvsDMPAUsHCUv37Bp6IhUxuGCBn8Xq2HSSPnLlzKalXuhtfPDWJuAd2ObttIoqOL
	M0=
X-Received: by 2002:a05:6820:c5d0:10b0:71b:911f:ae01 with SMTP id 006d021491bc7-71bf20a2c0cmr941847eaf.55.1796380154222;
        Fri, 04 Dec 2026 02:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:51 -0700
Subject: [PATCH v10 06/11] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-6-1a9fb4f79635@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_102917_147322_5CFF1440 
X-CRM114-Status: GOOD (  21.52  )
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

DW_apb_uart uses receive thresholds of one byte, one quarter full,
one half full and two bytes below full. The generic 16550A table describes
these encodings only for a 16-byte FIFO. For example, the half-full setting
on a 64-byte DW FIFO is reported as eight bytes instead of 32, and a sysfs
request for 32 bytes selects the 62-byte encoding.

Build a per-port threshold table from the discovered FIFO depth in dwlib
and install receive-trigger callbacks for CPR-described FIFOs, including
LPSS ports. Keep the setup helper available to integrations which obtain
the depth without probing the optional DW registers. Validate that each
threshold is positive and representable before constructing the table.

Serialize FCR updates with termios and the port lock, acquire a runtime PM
reference before accessing the device, and propagate resume errors without
changing the shadow or hardware. Update only the trigger field so changing
the threshold preserves the FIFO contents.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dwlib.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 2 files changed, 89 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 4a06dec6e263..6cfb7674ac11 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -1,18 +1,27 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Synopsys DesignWare 8250 library. */
 
+#include <linux/array_size.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/math.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 
 #include "8250_dwlib.h"
 
+/* DesignWare FIFO-relative receive thresholds */
+#define DW_UART_RXTRIG_QUARTER_DIV	4
+#define DW_UART_RXTRIG_HALF_DIV		2
+#define DW_UART_RXTRIG_FULL_MARGIN	2
+
 /*
  * divisor = div(I) + div(F)
  * "I" means integer, "F" means fractional
@@ -208,11 +217,85 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
+/* The trigger is the masked FCR receive trigger field, in register position */
+static unsigned int dw8250_rxtrig_bytes(struct uart_port *p, unsigned int trigger)
+{
+	switch (trigger) {
+	case UART_FCR_TRIGGER_1:
+		return 1;
+	case UART_FCR_TRIGGER_4:
+		return p->fifosize / DW_UART_RXTRIG_QUARTER_DIV;
+	case UART_FCR_TRIGGER_8:
+		return p->fifosize / DW_UART_RXTRIG_HALF_DIV;
+	default:
+		return p->fifosize - DW_UART_RXTRIG_FULL_MARGIN;
+	}
+}
+
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	guard(uart_port_lock_irqsave)(p);
+
+	return pd->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
+}
+
+static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int fcr, ret;
+
+	fcr = serial8250_bytes_to_fcr(pd->rxtrig_bytes, bytes);
+	if (fcr < 0)
+		return fcr;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(p->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	FIELD_MODIFY(UART_FCR_TRIGGER_MASK, &up->fcr, UART_FCR_R_TRIG_BITS(fcr));
+	/* Changing the trigger alone preserves the FIFO contents */
+	serial_port_out(p, UART_FCR, up->fcr);
+
+	return 0;
+}
+
+int dw8250_setup_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	/* Each FIFO-relative threshold must be positive and fit in the table */
+	if (p->fifosize < DW_UART_RXTRIG_QUARTER_DIV ||
+	    p->fifosize - DW_UART_RXTRIG_FULL_MARGIN > U16_MAX)
+		return dev_err_probe(p->dev, -EINVAL,
+				     "invalid FIFO size %u\n", p->fifosize);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(pd->rxtrig_bytes); i++) {
+		unsigned int trigger = FIELD_PREP(UART_FCR_TRIGGER_MASK, i);
+
+		pd->rxtrig_bytes[i] = dw8250_rxtrig_bytes(p, trigger);
+	}
+	p->get_rxtrig = dw8250_get_rxtrig;
+	p->set_rxtrig = dw8250_set_rxtrig;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(dw8250_setup_rxtrig, "SERIAL_8250");
+
 int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 reg, old_dlf;
+	int ret;
 
 	pd->hw_rs485_support = dw8250_detect_rs485_hw(p);
 	if (pd->hw_rs485_support) {
@@ -258,6 +341,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return ret;
 	}
 
 	if (reg & DW_UART_CPR_AFCE_MODE)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 4d32651956ab..b896dd9bebb7 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -86,6 +86,7 @@ struct dw8250_port_data {
 	struct uart_8250_dma	dma;
 
 	/* Hardware configuration */
+	u16			rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	u32			cpr_value;
 	u8			dlf_size;
 
@@ -100,6 +101,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
+int dw8250_setup_rxtrig(struct uart_port *p);
 int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)

-- 
2.53.0


