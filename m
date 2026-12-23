Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A5A606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpwvAcG1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAocCEsE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pQoEqyyy8IyJ68566Nt0iLaJgxYvwnZCyXdNWZV0E30=; b=PpwvAcG1mo4Dcs
	Fp4xtHDrUbkVTRAkxhYxtqhRtrZFPW0+jdra46dpCYi9DU+1eGXOyvTPH+UOFsAAOYKayAdhQ8j08
	kc7eaLGeMjAKKH/ZQ10YuUiYjbHbnXiK8Hs78T6d2Up8G31lPCN3rwcx/HcFJawK+v+ymTT+GqU7E
	oqvolkJbeh4p4RSMdsL1wgbOb69rZmcsTFAt0GRX6WklGPTgZMWmGhI/rUtkPd/6ZT3jZpXUAiE+2
	MBiuY4cb0/+mi5F6rJz4NSGSvklCo82lJmxpy6GvjxxPdwXJgsEs8cJobSYyF30mKoe2c6ZQ5Nos0
	h302ISM1TP4QNQhyJ6Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCq-0000000CAel-25rm;
	Wed, 23 Dec 2026 03:40:00 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5T-0000000C6K9-3q78
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:26 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-866668b9765so680607a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996743; x=1798601543; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQoEqyyy8IyJ68566Nt0iLaJgxYvwnZCyXdNWZV0E30=;
        b=pAocCEsEHh+kkQjC5VWXsvmPp/bXJ6D/LvrxrSeQJIEg5AIyTAxA68JEic974++NCY
         praDjMoDlidH8tdI4rjjkQ3D5kCiMlFxsg6jRZjpxR+al9NmeXzsUcVo6Zyr3BPnzojB
         e+DNzu+z8hc3DtzqjUckAF9Kv6FEOPOrXaAf9bTXAqCxXu7XgZrD4GK6ogvpTgziGh1v
         tymjf8I+pHHuY1g+doDP8rXMLqE4rWCnFd+Bxf1/CJyuE/cBe4eMv+UOw5vNpxbPDdAc
         wD1GQGdVJzQf6f+/0XKrxfK8nsV+cYz6vghQFtkzHCw/LHSIaoC9qPI1IvL6rA06yr32
         DnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996743; x=1798601543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pQoEqyyy8IyJ68566Nt0iLaJgxYvwnZCyXdNWZV0E30=;
        b=L0VXOnvrlqpzkd9Q9L0P2EWsQ+9U0q0chpWu7/kQ3ku7qzJvGibqv38z33NbuAz+cn
         z4LI4KLEaroEEgfjv81nOYSn+eQXTdDy6ib4kkSHuQ6NS5GvkdJmNKDx9desPi358X+N
         RX2pHw0LW06lg5uFUwSM0GCKbCwI7ogrk3ZkCTJ6AMDNv2qxilwTijpCGYgE0r37k5So
         K7Ob/EjIBRBN7E8pQbMuYhEBI81YioX9PsqWRVjOx0Rc3PZy2Qz7bKKEhXwyjPPVlf8k
         kzO2oSw5F4I5PShVeDgPYUcVAk87l1DG67QkDV9TPEXB29ov04oDJqam7nDlSTRNWZWq
         5qYQ==
X-Forwarded-Encrypted: i=1; AL+hErFrl1MIr1xg3VSFO3UBhgErs9Z6z22QBFgzGaW4+0/XosObrvPWHfPii3uDW8akAqGlypWGJh1sT6h2jhz0ZE2i@lists.infradead.org
X-Gm-Message-State: AB4q+uGcejpDYs7fiqRYJnekjFJzAOwkuKvabn7e+1mKQf6LdOGjx6ER
	R0OIgtZYdN0+j+fLB15feuKw7SK7CFGnKH8jN/edXeDNPUSJenagLKmZX/+Bn5/DudA=
X-Gm-Gg: AZFdTZfcsHhUnUutILyCJUDhZbbZ3YyaqM6DDN2YdlCmgkJt0LGCX3UvwKF02+kRAGE
	KR2dWMnmTfPaH0JXu2rPdrChKWUuSdE34/XW2TcW9Sipb1vXgcmV1qtl9VN/SAyBnjWmRwx/Mpc
	G2CkMazCJFqGL/U6akOrlqwzy5XQPD5Edq5VQ3AzCv96bO96r0QeyEmnjHU9u9gKNpPzd6tDnHH
	9LjZ4d8EXicaPObW81xg0opfMikuU6Kvs1LHz0FS/2w9RYfKFH5a1bIZpzoalNjRmieZcmTgj4Q
	WMP00NIveV3TTyu5sqqI/ionqOqbHoHBPn8eZqM6SZBCp8ompYb++RV/MFMTiTxoByuHoN5I28D
	NoN5kCsy3ypfKU6k6RlpOtTc6MasX+yU+pIgoGhcsVYF8+FbgeX/Z/L9jLH2lNB6urrnyB9kxea
	LtHvVgDkQDKupEGvqirq/ITIyR2auBNDp2UAI+acwqjnKx83lrNnbp36fEKydw2tSBepnB0Ybe3
	M0Pn7fxbhLKHQ63EX+XKSSCJ3kQnlXGDzir7pXkYDqvcnljNeXj2AGTWKqDwfKucR/W0wK7+sw4
	RhVDtn2/wznCJt4DyXaLXPSOzy9zRYl45a+h9GDhTgbui7R+bTC/i7xwMTLgzcSReh22wgXEkIM
	IYdXtRzApVWplf7usKyyeF4+An8Q+q+VtAmB7m7ow0rXHuHyrlVTAopQ3ZmWfoPs5s10zmU90F4
	w1OXQ225Z6RLjOk3yIVlYiZjUIQRgIBc0Pwhnl4S3ceBCQyZtTv9N86fqSoQAVdH//LEPtHmJ7b
	Yc=
X-Received: by 2002:a05:6830:a14a:10b0:866:8a69:a73c with SMTP id 46e09a7af769-8668a69aa52mr1992469a34.31.1797996742785;
        Tue, 22 Dec 2026 19:32:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:54 -0700
Subject: [PATCH v19 12/26] serial: 8250: separate explicit receiver stops
 from temporary RX masking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-12-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193224_036803_CEDE8D8E 
X-CRM114-Status: GOOD (  23.90  )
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

Half-duplex RS-485 transmission, software throttling and overrun
backoff all mask RX interrupts temporarily, whereas stop_rx() and
shutdown stop the receiver explicitly. Conflating these lets RS-485
turnaround or overrun backoff re-enable RX on a stopped or throttled
port, and dropping the TX runtime PM reference before the RS-485 stop
timer fires can suspend the UART before turnaround completes.

Track explicit stops in rx_stopped and temporary masks in rx_throttled
and serial8250_rx_backoff(), draining overrun backoff work on shutdown
and backing off retries on transient runtime PM errors. Keep the TX
runtime PM reference held through the RS-485 post-send stop timer and
update 8250_bcm2835aux, 8250_fsl and 8250_mxpcie to preserve explicit
RX stops across temporary masking.

Fixes: 6d7f677a2afa ("serial: 8250: Rate limit serial port rx interrupts during input overruns")
Cc: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: Ray Jui <ray.jui@broadcom.com>
Cc: Scott Branden <scott.branden@broadcom.com>
Cc: linux-rpi-kernel@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h            | 27 ++++++++++++++++++++
 drivers/tty/serial/8250/8250_bcm2835aux.c |  6 +++--
 drivers/tty/serial/8250/8250_core.c       | 42 +++++++++++++++++++++++--------
 drivers/tty/serial/8250/8250_fsl.c        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c     |  6 +++--
 drivers/tty/serial/8250/8250_omap.c       |  7 +++---
 drivers/tty/serial/8250/8250_port.c       | 35 ++++++++++++++++++++------
 include/linux/serial_8250.h               |  3 +++
 8 files changed, 102 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index cbd793e4c41b..b24da2dae5b6 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -215,6 +215,33 @@ void serial8250_console_tty_busy(struct uart_8250_port *up, bool busy);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
+/* Throttle, overrun backoff and half duplex only mask RX temporarily. */
+static inline bool serial8250_rx_backoff(struct uart_8250_port *up)
+{
+	return up->overrun_backoff_time_ms && delayed_work_pending(&up->overrun_backoff);
+}
+
+static inline bool serial8250_rx_masked(struct uart_8250_port *up)
+{
+	return up->rx_stopped || up->rx_throttled || serial8250_rx_backoff(up);
+}
+
+static inline bool serial8250_rx_blocked(struct uart_8250_port *up)
+{
+	return serial8250_rx_masked(up) ||
+	       (up->dma && up->dma->shutting_down) ||
+	       (up->em485 && !up->em485->tx_stopped &&
+		!(up->port.rs485.flags & SER_RS485_RX_DURING_TX));
+}
+
+static inline void serial8250_mask_rx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+	serial_out(up, UART_IER, up->ier);
+}
+
 static inline u32 serial_dl_read(struct uart_8250_port *up)
 {
 	return up->dl_read(up);
diff --git a/drivers/tty/serial/8250/8250_bcm2835aux.c b/drivers/tty/serial/8250/8250_bcm2835aux.c
index 8624c46ade64..9bacbfcb2d55 100644
--- a/drivers/tty/serial/8250/8250_bcm2835aux.c
+++ b/drivers/tty/serial/8250/8250_bcm2835aux.c
@@ -91,6 +91,8 @@ static void bcm2835aux_enable_rx_irq(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	if (serial8250_rx_blocked(up))
+		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	serial_out(up, UART_IER, up->ier);
 }
@@ -113,7 +115,7 @@ static void bcm2835aux_set_autoflow(struct uart_port *port, tcflag_t cflag,
 		/* Restore the throttle state lost in startup/resume/rs485 paths */
 		if (bcm2835aux_tty_throttled(port)) {
 			/* let the FIFO fill up and de-assert RTS in hardware */
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up_to_u8250p(port));
 			/* reclaim an RTS lowered by software flow control */
 			if ((cflag & CBAUD) != B0)
 				port->mctrl |= TIOCM_RTS;
@@ -162,7 +164,7 @@ static void bcm2835aux_throttle(struct uart_port *port)
 {
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up_to_u8250p(port));
 }
 
 static void bcm2835aux_unthrottle(struct uart_port *port)
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 38835378d525..e7e9a585dea6 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -849,9 +849,25 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 {
 	struct uart_8250_port *up = container_of(to_delayed_work(work), struct uart_8250_port,
 						 overrun_backoff);
+	int err;
 
+	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(up->port.dev, pm);
 	guard(uart_port_lock_irqsave)(&up->port);
+	if ((up->port.flags & UPF_DEAD) || !up->port.state || serial8250_rx_blocked(up))
+		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
+	err = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (err == -EAGAIN || err == -EBUSY || err == -EACCES) {
+		/* A failed parent resume can keep returning -EBUSY. */
+		unsigned int delay = up->overrun_retry_ms ?: 100;
+
+		up->overrun_retry_ms = min(delay * 2, 10000U);
+		mod_delayed_work(system_wq, &up->overrun_backoff, msecs_to_jiffies(delay));
+		return;
+	}
+	up->overrun_retry_ms = 0;
+	if (err)
+		return;
 	serial_out(up, UART_IER, up->ier);
 }
 
@@ -862,6 +878,7 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->capabilities = 0;
 	uart->bugs = 0;
 	uart->overrun_backoff_time_ms = 0;
+	uart->overrun_retry_ms = 0;
 	uart->lsr_save_mask = LSR_SAVE_FLAGS;
 	uart->port.membase = NULL;
 	uart->port.mapbase = 0;
@@ -875,6 +892,8 @@ static void serial8250_reset_slot(struct uart_8250_port *uart)
 	uart->rpm_tx_active = 0;
 	uart->console_suspending = false;
 	uart->tx_shutdown = false;
+	uart->rx_throttled = false;
+	uart->rx_stopped = true;
 	uart->port.console_pm_off = false;
 	uart->port.serial_in = NULL;
 	uart->port.serial_out = NULL;
@@ -944,6 +963,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->tx_shutdown	= false;
 	uart->console_suspending = false;
 	uart->port.throttle	= up->port.throttle;
+	uart->rx_throttled	= false;
+	uart->rx_stopped	= true;
 	uart->port.unthrottle	= up->port.unthrottle;
 	uart->port.rs485_config	= up->port.rs485_config;
 	uart->port.rs485_supported = up->port.rs485_supported;
@@ -1023,6 +1044,17 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	if (up->dl_write)
 		uart->dl_write = up->dl_write;
 
+	/* Initialise interrupt backoff work if required */
+	if (up->overrun_backoff_time_ms > 0) {
+		uart->overrun_retry_ms = 0;
+		uart->overrun_backoff_time_ms =
+			up->overrun_backoff_time_ms;
+		INIT_DELAYED_WORK(&uart->overrun_backoff,
+				serial_8250_overrun_backoff_work);
+	} else {
+		uart->overrun_backoff_time_ms = 0;
+	}
+
 	/* Check the type (again)! It might have changed by the port.type assignment above. */
 	if (uart->port.type != PORT_8250_CIR) {
 		if (serial8250_isa_config != NULL)
@@ -1045,16 +1077,6 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	if (!uart->lsr_save_mask)
 		uart->lsr_save_mask = LSR_SAVE_FLAGS;	/* Use default LSR mask */
 
-	/* Initialise interrupt backoff work if required */
-	if (up->overrun_backoff_time_ms > 0) {
-		uart->overrun_backoff_time_ms =
-			up->overrun_backoff_time_ms;
-		INIT_DELAYED_WORK(&uart->overrun_backoff,
-				serial_8250_overrun_backoff_work);
-	} else {
-		uart->overrun_backoff_time_ms = 0;
-	}
-
 	return 0;
 }
 
diff --git a/drivers/tty/serial/8250/8250_fsl.c b/drivers/tty/serial/8250/8250_fsl.c
index 3578d70594ed..b2c261b7941f 100644
--- a/drivers/tty/serial/8250/8250_fsl.c
+++ b/drivers/tty/serial/8250/8250_fsl.c
@@ -74,7 +74,7 @@ int fsl8250_handle_irq(struct uart_port *port)
 
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3b2c3e7b034e..3a31bf33f6d8 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -319,7 +319,7 @@ static void mxpcie8250_throttle(struct uart_port *port)
 {
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up_to_u8250p(port));
 }
 
 static void mxpcie8250_unthrottle(struct uart_port *port)
@@ -328,8 +328,10 @@ static void mxpcie8250_unthrottle(struct uart_port *port)
 
 	guard(uart_port_lock_irqsave)(port);
 
-	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	port->read_status_mask |= UART_LSR_DR;
+	if (serial8250_rx_blocked(up))
+		return;
+	up->ier |= UART_IER_RLSI | UART_IER_RDI;
 	serial_out(up, UART_IER, up->ier);
 }
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b88e0db5718a..0dacc039d2bb 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -694,7 +694,7 @@ static irqreturn_t omap8250_irq(int irq, void *dev_id)
 		uart_port_lock(port);
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
-			port->ops->stop_rx(port);
+			serial8250_mask_rx(up);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
@@ -822,11 +822,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 static void omap_8250_throttle(struct uart_port *port)
 {
 	struct omap8250_priv *priv = port->private_data;
+	struct uart_8250_port *up = up_to_u8250p(port);
 
-	guard(serial8250_rpm)(up_to_u8250p(port));
+	guard(serial8250_rpm)(up);
 	guard(uart_port_lock_irqsave)(port);
 
-	port->ops->stop_rx(port);
+	serial8250_mask_rx(up);
 	priv->throttled = true;
 }
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 92df792a2f92..a3fbdaab6025 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1285,8 +1285,8 @@ static void serial8250_stop_rx(struct uart_port *port)
 
 	guard(serial8250_rpm)(up);
 
-	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_port_out(port, UART_IER, up->ier);
+	up->rx_stopped = true;
+	serial8250_mask_rx(up);
 }
 
 /**
@@ -1306,6 +1306,10 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 		mcr &= ~UART_MCR_RTS;
 	serial8250_out_MCR(p, mcr);
 
+	/* Idle reconfiguration sets RTS only; no TX disabled the receiver. */
+	if (toggle_ier && (!p->em485 || p->em485->tx_stopped))
+		return;
+
 	/*
 	 * Empty the RX FIFO, we are not interested in anything
 	 * received during the half-duplex transmission.
@@ -1325,7 +1329,8 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			 */
 			lockdep_assert_held_once(&p->port.lock);
 
-			p->ier |= UART_IER_RLSI | UART_IER_RDI;
+			if (!serial8250_rx_masked(p))
+				p->ier |= UART_IER_RLSI | UART_IER_RDI;
 			serial_port_out(&p->port, UART_IER, p->ier);
 		}
 	}
@@ -1352,12 +1357,13 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 			stop_tx_timer);
 	struct uart_8250_port *p = em485->port;
 
-	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (serial8250_em485_consume_timer(em485, t)) {
+		/* Keep the TX reference through the post-send delay. */
 		p->rs485_stop_tx(p, true);
 		em485->tx_stopped = true;
+		serial8250_rpm_put_tx(p);
 	}
 
 	return HRTIMER_NORESTART;
@@ -1446,7 +1452,8 @@ static inline void __stop_tx(struct uart_8250_port *p)
 		__stop_tx_rs485(p, stop_delay);
 	}
 
-	if (serial8250_clear_THRI(p))
+	if (serial8250_clear_THRI(p) &&
+	    (!em485 || em485->active_timer != &em485->stop_tx_timer))
 		serial8250_rpm_put_tx(p);
 }
 
@@ -1515,7 +1522,7 @@ void serial8250_em485_start_tx(struct uart_8250_port *up, bool toggle_ier)
 	unsigned char mcr = serial8250_in_MCR(up);
 
 	if (!(up->port.rs485.flags & SER_RS485_RX_DURING_TX) && toggle_ier)
-		serial8250_stop_rx(&up->port);
+		serial8250_mask_rx(up);
 
 	if (up->port.rs485.flags & SER_RS485_RTS_ON_SEND)
 		mcr |= UART_MCR_RTS;
@@ -2443,7 +2450,11 @@ int serial8250_do_startup(struct uart_port *port)
 	 * enable until after the FIFOs are enabled; otherwise, an already-
 	 * active sender can swamp the interrupt handler with "too much work".
 	 */
-	up->ier = UART_IER_RLSI | UART_IER_RDI;
+	scoped_guard(uart_port_lock_irqsave, port) {
+		/* Backoff may expire as soon as the RX shadow is published. */
+		up->rx_stopped = false;
+		up->ier = UART_IER_RLSI | UART_IER_RDI;
+	}
 
 	if (port->flags & UPF_FOURPORT) {
 		unsigned int icp;
@@ -2503,6 +2514,7 @@ static int serial8250_startup(struct uart_port *port)
 	if (!ret) {
 		guard(uart_port_lock_irqsave)(port);
 		up->tx_shutdown = false;
+		up->rx_stopped = false;
 	} else {
 		serial8250_console_tty_busy(up, false);
 	}
@@ -2654,8 +2666,10 @@ static void serial8250_shutdown(struct uart_port *port)
 	struct uart_8250_em485 *em485 = up->em485;
 
 	guard(serial8250_rpm)(up);
-	scoped_guard(uart_port_lock_irqsave, port)
+	scoped_guard(uart_port_lock_irqsave, port) {
+		up->rx_stopped = true;
 		serial8250_quiesce_tx(up);
+	}
 
 	if (em485) {
 		/* tx_shutdown freezes active_timer until the final drain. */
@@ -2668,6 +2682,11 @@ static void serial8250_shutdown(struct uart_port *port)
 	else
 		serial8250_do_shutdown(port);
 
+	if (up->overrun_backoff_time_ms) {
+		cancel_delayed_work_sync(&up->overrun_backoff);
+		up->overrun_retry_ms = 0;
+	}
+
 	scoped_guard(uart_port_lock_irqsave, port)
 		serial8250_rpm_put_tx(up);
 	/* Console setup can resume the device only after shutdown is complete. */
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index e0094ffc6155..eb792859a665 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -134,6 +134,8 @@ struct uart_8250_port {
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
 	bool			tx_shutdown;	/* TX stopped across shutdown */
+	bool			rx_throttled;	/* Keep RX off on RS-485 turnaround */
+	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */
@@ -180,6 +182,7 @@ struct uart_8250_port {
 	/* Serial port overrun backoff */
 	struct delayed_work overrun_backoff;
 	u32 overrun_backoff_time_ms;
+	unsigned int overrun_retry_ms;
 };
 
 static inline struct uart_8250_port *up_to_u8250p(struct uart_port *up)

-- 
2.53.0


