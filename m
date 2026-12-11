Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E40606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZSlhVvf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1bgFbgv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=; b=WZSlhVvfHYr0cZ
	qpMvEU7G+q3d09/8UvKlJHIKAx50xg9FFW6sZU+s+BnSD/jOe1HiReQlCa2Q3/AABohdn7vdLM8Cz
	nKsS86MUEZNAzj0VDT+S7mrQj3Ln1zYIbo0KC+gfmyI5pJ3UrcdaO8C/tYO8vTE0MmqMKLWrM7omI
	qWmhO0aioXc2EIPAdUmZ75hz7yIKLUyema38kUmuBN4pwNuP2ielWADFeanOnx0drqiVn/AyL0KL2
	hfLN6flKYUAKyWF/jQQrZyYX+70bTY3LthJm+65RR7mt928/pLkKohwoKskhdGxRsQFF/EB/+8YVW
	WSJLOrgHxlkkRdnUMsdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58S-00000001b9r-1O5g;
	Fri, 11 Dec 2026 18:14:24 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58A-00000001auI-2rMO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:08 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-8629ef48703so653784a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012846; x=1797617646; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=j1bgFbgv4Jqdr/iQwMs5XfZoP6ULCeBXvCVhDwOSfCSJZnhhiw+JLPHdB1xVaauUls
         8bR1tsONB63IUdMWqiNRkbqHO9WI4KhTqqBnh6u3rbtDAGM8rE0neXCK9BN7w53zDi2U
         0H0X7xRudxT4fx//hF7B39p4yELDK20v5HoRS9/sbJ56tUkaY7ggtbHWh4Ibbfq/Xq0U
         LXX97LHufRrRgV0A8fDPNfLcu8AbBkQ0I6bB5lG5U4RP4xoT78nRr0zvBvnNA1Y891Ju
         nNiZnR3Srng9+B/9JXqj4Zy5PqzQEjCKhMirUBla6tkfh+PlCwlEBuFsAQuWod9YNmO9
         v6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012846; x=1797617646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=2D6IlfaHJrmVWmSHtK3GBofeCoQ1OGs8ZlRxEdJVC9ERpEIlDjEyZIXavZMVJYS4KE
         i48zvVWKstOLSwHQhaoJPnx9yNlB6/KgpzG1dSi9F8M4AejxI1HU8q9B8I8G7dTNmYkM
         iIhpoBiK/kYFONA8X1qAccPqz5aESlwpqosmYs03WqwW1F5ohdxnp8cdZZbdcm3ejHJ+
         L5Rdt/uj6YWs8g/AsAHteTaS/tPxgJ2/9268X6AbnzFGEgYGfhE9OhKuB8f/42Q+1JcF
         VNOpDcDVay7Vp0jzjveo7qF0nXWz7Fd37N5EeqzFRB0MkjO8Lv9Cv9apob4hXcda1siW
         jeKw==
X-Forwarded-Encrypted: i=1; AL+hErE2Cjf30LJ01E/lJ7Z6S0Az6l/HoyMuljCM1cIgEo+vERQMZopzQQr95+SuOWzl/r90TMVKCXhhQYlXgzn+sFc5@lists.infradead.org
X-Gm-Message-State: APuU4Z8xkhO1iQ1lmPRsZlP/wXdNgb0sW4R7BjiwksI+LeOYONqf7Q88
	mLv6VrUqb30Gs6xydgU/lXEbaEfDUk8r0cNVhSMFbPnFP5NmG8gW6XB/
X-Gm-Gg: AZFdTZc9S7y/0fvcEF4ElRoHLeNrQdAKE3sI6UWTJbgW4GVtmzV3/ocKnAmogtSXkZV
	nS0vh8LLrHKZXg7c9VSyIswpXqiS4/wx4GUVHhB9vT8kk7yowtj6se+NuV9S8rQGf4N0xTGZepr
	ORLTdvfeS1pe01kF9n/cysvMj2cSzoJhvA14UcsGlt1Qg75iIQtsC/2gY4pz/llN1k/D4OKNBhN
	BZUQfqbltlR6hFdnlUoCFd0BSFT/L8u3iwLsPpy2Ob3pyguZME/YFvQRGKr+4E4XotbdTHzrH70
	Khd+2F2hDHpGxVJz3Lrtp4J7abOUKj+oDrkwLp4aYArW/dPTcT1yzWDOpHAzD+K6qUQu818wMPe
	FfYobtI19zJy/U635SF1a2tW6fc9LPlXhPlpVm5Smr9Co7VFX5kPGB8AHD53XI5Bwgya3VjO2QG
	LDShGXDrJEXtJ2yL3fd+W07y9ZBm/u2FtavwvxM3d9VevNkGVhRhaGhsY7bUbAz5O3rU6DXqXEE
	vfqdDJQWxVcSHoXCyRbYiwiAIp70QxYBaMf4cFqg56cIJ1SZBOeb+w4+dgHStPzGhbIOiY6qjiE
	jfbAEJfxsjV5RAkOGsp0opxJb27rtwItMwqqtSt7EgMF7XtbUqxmgzIpe9EfhqeXk+/hiFZW4vY
	UNrg7D5uXkP3mq4W6OufHeLiuiAz47cPLMD0MmevEKe7JxhkbZ9Ftj9ft/+nSETUZ1MCNyjfTUp
	kl0M6gsC8vKLcq38Hg7fYhr9mpeXRhCopjOUkx0Ak7wN0bcsDS8kTM+4KGsNGVAb2ZIF1JX+YI6
	gU=
X-Received: by 2002:a05:6830:25c1:b0:829:79df:f84a with SMTP id 46e09a7af769-8645beda456mr4369831a34.10.1797012845705;
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:57 -0700
Subject: [PATCH v12 06/11] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-6-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101406_808114_B453FD53 
X-CRM114-Status: GOOD (  23.97  )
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

Check the current port type under the tty-port mutex: reconfiguration can
release the port while rx_trig_bytes is still present. Reject writes to
a PORT_UNKNOWN port before acquiring runtime PM or changing the FCR.
Serialize the register update with termios and propagate resume errors
without changing the shadow or hardware. Update only the trigger field
so changing the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 +++--
 drivers/tty/serial/8250/8250_dwlib.c | 90 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 99 insertions(+), 5 deletions(-)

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
index 4a06dec6e263..c7dee5e86213 100644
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
@@ -208,11 +217,88 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+	if (p->type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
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
@@ -258,6 +344,10 @@ int dw8250_setup_port(struct uart_port *p)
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


