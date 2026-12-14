Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8534D606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wmNWzzcR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpoU7j3j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BaOHWpq2oPGIOnl1HKH0VglDvFU6WuUU2P4fDpJ3+4g=; b=wmNWzzcRywxvH0
	mBR+QqDQIolGqmYjU8yLwCTjyvQVg3dRmLiQ+qLzrnpIBV17wpaNYG0jA8Sya6z6vKQsjyy7gYl/Y
	YPba5cDRxuRWAzO+JTtslc5V+im+/jtdBiJu3p5IyU7v2RQekkuwRAVaxpSm1//lamhHFahzib0Me
	C2Ab/3EnfEjIimFf41i1QjwP8SsPquLfg8tkTaeToQMff3AhouYKBM6m4MOpsRRo2Cu60bbbrQBZf
	FWhDPBO0EZH0SvbcRHNPfjGxWBj3rUCEcGSnnro9OyCjy/ed5Ja9u8ehjgW5XrPHXLs0aIXQT1D9w
	2AOetSezotYwXKikbxQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dt-00000006jra-0gTc;
	Mon, 14 Dec 2026 08:42:45 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dh-00000006jYW-3lN1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:35 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-4af173320f9so1816898b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237753; x=1797842553; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaOHWpq2oPGIOnl1HKH0VglDvFU6WuUU2P4fDpJ3+4g=;
        b=EpoU7j3jSb8uBEosb8VWGYCwpcWNaSF0EqR88zk+xFqh9GJs0IjuqdcYZ2HnIVl/mb
         rmgyLILg+lIDgil/XtUVjNnfmd9eYUp6xN86TgyLmfhn2IBNWhtBssleKBmO18+15qmO
         P6FwkIWHOaNvkNgNYE43pQ5fzVweJEm0rgcTU+E12AtoWDic3UdRNEPfdoir9nlIbQ2W
         rs9Dmrl0G39dzhc54LPS+eY7VSZiUG7KcFBZ3vFPJIMLwW11E7WrfbogqfEhTOXAqpQU
         eNYzy4yjXKWruyRHzgSXYthWWOWXVE70FGVbmMUCqf1aUhgeP6d7efxlYrW5eNkgz4fR
         fIOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237753; x=1797842553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaOHWpq2oPGIOnl1HKH0VglDvFU6WuUU2P4fDpJ3+4g=;
        b=JAtDPyH7FNntHVmzzQnZmS/ZgZAPUZ4p8Ja86+82RR/uZs3bvaCi7Xnnsd56aP+MGY
         +YjJAoGxrWD2cTDMwF35VhehAhSkLAHJ4+QFfBEzG9MF7TnllpqKhQFBve6F1Ug1ZH57
         QeG+RU5X8NlLSVuuoLLh7zLkZ+OO2b9ALHfbv61UiVXtZr1Mh1IhPVvfU9nsgFieopXT
         edIQyUu+E1ZalyT3imY2PBwpSx9jVIwOSepJTU8cXraIPWDVPmOGWKTIgmAawtLy2K9C
         pWaKdvZzWmm7GXCGNPQ9AnXZmlL1Q96UxfP81K3ets1GCV/VQbG5Wko6ZGhLk0O1UOTn
         +ZgA==
X-Forwarded-Encrypted: i=1; AL+hErFJMXPiGF7ATsB9Ojry4XxXaaSmjAVT8ANSAu71sTuEtxabHfKRdQgwvo5LVBXZD8Qai/T+S+Q3ohtmt8mV+QZW@lists.infradead.org
X-Gm-Message-State: APuU4Z+rqgqB9yiTToTWr5gF0e+3i4ChmSs3upQ31opCGp1aLGvlCm6X
	dKp67tnGcZJIOtTWnlPrsrH/fvdWwSGWfJckKcADD9Q59L4gqVQLLLFu
X-Gm-Gg: AZFdTZeVgiNldwTeEQzD6w/rYp9EVL+h8bshZG5IQxC8wY/y6uFMWGxpCbHpFzDoBws
	bj9pRcjE/bRdehpk6OIgfj9pFBELRhM5qkUlCkT+GfY8VrhT7khB9slDio/yXQjeuXc8IJuchCs
	ZROwPMsKKJzOXyZ/6LEwqDrUMYTliByA+asrdRbmJuqAZ7cmeeW5Llj1vKwbiP+BFK80lt+DrUU
	53GkHg9QIG2DzadNNgcSFbVZErSEaxz0DX20wL5awzftrGIhFRcQeFesgxrTk+B2cHdNnsaelr+
	4u/fJvJqi785TdYj8z48do3LSCKDGtUKtjKEb7c+UsuZTzxXqVHNUN8MWAdV+njTufa48j4ETcj
	GI/xig9EYnPzHXw76C5fBrE/pk60MOlLMhsjFKnbU0fHs0S+swzuHoj5EwEP+e2WG1Xn2osPlZi
	w1az4hKWm7xAuMSoH2IGGbHjeFzChN9dA6mYwK5NZPswJgv0D7dba8yxfvsZ1oiU8GPfI43JAlM
	pnghq3HEiCb1YTWqx0dYcgQQw989rD6br4qw3hA3sj5Pl99u5jsBMuexYg+1qgt4+Emq9QYpZi9
	tBySt2hRjp92WCsKQwm8xNQLmATO1z6917m762PsENA+QnXV68p9ONHPZqVTqeKyjIn73oW1b+f
	cRXgcClOVh9hDYoltwFy4LjZh30kLttR6rccCm1ZzANGQ3/HHwvvOESe1+X+rnlba2Ta9pn3LTt
	AolgGfLSmyoKSolYgD9AHoiPuR3YD2tFVuxpb2sM4C10poq2rrtGELtpSP13+aTx/xx8JAC1ejm
	Pxd
X-Received: by 2002:a05:6820:1504:b0:70d:9be9:5351 with SMTP id 006d021491bc7-71c623863bemr6047593eaf.36.1797237752784;
        Mon, 14 Dec 2026 00:42:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:22 -0700
Subject: [PATCH v13 07/12] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-7-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004233_991067_3FCE00F4 
X-CRM114-Status: GOOD (  24.29  )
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

Serial core can reconfigure the port while rx_trig_bytes remains
visible. Take the tty-port mutex in both callbacks to serialize with
serial8250_config_port(), which resets the cached FCR without holding
the UART lock. Reject accesses if the port type is unknown or the
port no longer has a usable FIFO.

Keep the UART lock around FCR accesses to serialize with termios.
On writes, acquire a runtime PM reference before taking the UART lock
and propagate resume errors without changing the shadow or hardware.
Update only the trigger field to preserve the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    |  12 ++--
 drivers/tty/serial/8250/8250_dwlib.c | 109 +++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |   2 +
 3 files changed, 118 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..8ff10063c7ca 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -801,15 +801,17 @@ static int dw8250_probe(struct platform_device *pdev)
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	data->data.uport = serial8250_register_8250_port(up);
-	if (IS_ERR(data->data.uport))
-		return PTR_ERR(data->data.uport);
-
 	platform_set_drvdata(pdev, data);
 
+	/* Keep the port active while registration publishes its attributes. */
+	guard(pm_runtime_noresume)(dev);
 	pm_runtime_enable(dev);
 
-	return 0;
+	data->data.uport = serial8250_register_8250_port(up);
+	if (IS_ERR(data->data.uport))
+		pm_runtime_disable(dev);
+
+	return PTR_ERR_OR_ZERO(data->data.uport);
 }
 
 static void dw8250_remove(struct platform_device *pdev)
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 4a06dec6e263..5088c9bfe3f6 100644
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
@@ -208,11 +217,107 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+static int dw8250_check_rxtrig(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.state->port.mutex);
+
+	if (up->port.type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
+	if (!(up->capabilities & UART_CAP_FIFO) || up->port.fifosize <= 1)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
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
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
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
+		return -EINVAL;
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
@@ -258,6 +363,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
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


