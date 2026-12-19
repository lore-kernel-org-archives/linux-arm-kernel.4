Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734E760A2608
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bcPCb/nR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AOuoWd8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=; b=bcPCb/nRuCk6d+
	X5vLR0G/WfoJHDgMot3SDv6yf5UwMHq5kqnjng2oMst/TXv1C+CmfoN3xeR3vhIZiz+EZBtzPCKqD
	uFg4vzLKeRhTnVQV543eTc86pyQGr9A2zwLVCGZkoJZTdPZ0YvWZCloXHWY0YeqbQT94kO3UjE9Xd
	ynSiYLR82HAief6ZqVUMNoNySbRWSWA3+borfxBBqN8mM2OfeYINiYHEKe8dkMmTYYGlvwM0uGpkH
	TyAPFdTOLimgKMtZpkYesOSUMqQyM9LYmsbwTU3GNCGwyi+jtoC94cpJSyO67yJBzmDwfZPUr+GsY
	hEvrDWwnr1/AOC4qR2Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37o-00000005OEG-3KSi;
	Sat, 19 Dec 2026 22:42:00 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37j-00000005OAR-2Slb
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:41:58 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-8665b03d4b5so42246a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 14:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720114; x=1798324914; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=AOuoWd8qKRX5vmtSFMSgNZut0xRCXPrCCSuemH8xEPe6Ex4oqw5imUXrRdbrTeucTF
         DDxRkeRJUVqK7tqdjy4Ps35qVcHfpkIYdcGZaCMHM4BcP9aJ8sjHoz27fCCBRh+XVIUq
         9ho2CFpKmmJjaDfaf1RwLq7RXMlc+WoFAj42sryfjKTF0gWLMjxKjI2icEN42mfxd0Eo
         kvsOtpsNM6eH1bcdzvlPPXgRmQNHgXqQQTjARC3tp0iCCySoZlWe8N4HRKJ8+Vvjh3p+
         xeQQlMpbYrbxdbTB7wV0H6//Z6UQHLlNfHAYDFso8AW0EF75iKHbKqD1kol3fSEuXolX
         GT+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720114; x=1798324914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=tnQYsEeUZ8ybPCRmEjOK3K0k6UooC4N7hKL225rrBQZEllMZbcQFZYzDpbG3baNs0u
         0c2O218gZn2VjF8tHwI05KlfoIyP2Vjy0ebuJVM8tq5rZV2y9BNLfeYeitvsWWJ5XK6w
         uJ6J6j4NyY9XSR6M5OQ5vOQWVSUq04IoJ2s7XVXMreohF7TFkQtp4uSZP7J1MsinmIJf
         nIJFJbUvmphjkg2cAcnYgR7qSsLT845gKuvfZ3R2w5n0AQxfkE9+DM4xM0L09ardqtB6
         0gM/eIlxHrb5TuiB8N2Xw7/gvXo721qHdeXgNE9Z+Zm38jj6DgNLwUn5Xweqif+s1UH/
         kzvg==
X-Forwarded-Encrypted: i=1; AL+hErFmGWKzsjCU9CfVYTcGsd35wBJJTBqt3RDvhFgX739y/Tv5SN6aS0q15yxj/b4mllFmK8XruzqfIcyrjr+SQsJy@lists.infradead.org
X-Gm-Message-State: AB4q+uF94wzs8qXroaVRQVHf4+4X26KRDY0j/lUyvPPYPaDwv9J4dKZe
	rJdCAh2H5f2wfCj1MyGFJnbFl74g5WmNsHBOav+/Reyu9s8xa4bMaB7U
X-Gm-Gg: AZFdTZdPvJcQJdUve+Zf9Q+7SpY5eHrpeep03IzL4sW4mEMArL2o3xnye8LZG/6kM4w
	1KJO+50yfG+2vBuWMuVABbOlLM4S/vkqiUhh2FY8E35gx7I/V05fC0nylnFx8Qc9KT74ucBSGp5
	Eoyr0Osh+L2ejr2olANcNzSjpwZ6idW5hNHsranNyxKOiwP/1QmTVcKGMb90tqxbuVTbG21jEMx
	EeUj/Uie+NPHGtMfidHPJBaJQhFYA1ur259Mvnj+GGmRtjUFt2hHKqFnUkfnlOSqfNyWQqI5069
	YlKRA/ol27Qhycs547GZmGlpeCAO4eI1kPUX5QKvKFxj0A26NAC+zQwAzKr6eljQQMvAJ7z2z/H
	VSnN1q//EAvee6irEwHaH24kKu6+hufBYBn3owVI7RUA9hdgyBr0Y5zE6H+LB6cP6ipw5vdMdQV
	kPnoJqUm51fTXs2AEzuuyd2/T/gQf3aOVTWOFbrDuEX6jLD2SvygXRni8eiam6Gju2TM1c087RC
	I/7mfx3utSCeWDUdn/Nni8djQmpvwbX5ankKB2e94EJVaFAw36vB3JTQ9kT0I2K8XRCuVf6ZbYR
	Qn4zmiaPtvWbqCGfupqbdBMv0ZcfFmbJ1X8/AAAzCu8ekfxMQTb3l/Trg24pfpxLkMT14+dtDTq
	41brHGTH/jATBbloauXWd3fTfn54MJDNVnn6zSGEZjEqlmGcE+hf4dyCE9DYwKqJsIyeKWX4f7/
	ygEpnkh7EjwyNR7kU6uA8LuHStYqJQT2xkMfmSISBNGyfDdFFBvFdgx80TJCz1RXDHb6gwSOYpj
	fE2
X-Received: by 2002:a05:6808:c12c:b0:4ea:935e:43d6 with SMTP id 5614622812f47-584cda88588mr3130273b6e.45.1797720114501;
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:38 -0700
Subject: [PATCH v5 07/25] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-7-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_144156_914793_6B9C9E81 
X-CRM114-Status: GOOD (  14.86  )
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

A veto before the UART disables TX and RX still delivers ABORT to its
notifier. Resetting the FIFOs then can discard queued characters even
though neither the port nor its clock changed.

Record the change after checking the baud rate, and only reset for an
abort that matches it. A provider reparent still updates the divisors,
but does not restart I/O disabled for an enclosing clock change.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/xilinx_uartps.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..723f38d2e6ce 100644
--- a/drivers/tty/serial/xilinx_uartps.c
+++ b/drivers/tty/serial/xilinx_uartps.c
@@ -191,6 +191,7 @@ MODULE_PARM_DESC(rx_timeout, "Rx timeout, 1-255");
  * @pclk:		APB clock
  * @baud:		Current baud rate
  * @clk_rate_change_nb:	Notifier block for clock changes
+ * @clk_guard:		Clock change for which TX and RX were disabled
  * @quirks:		Flags for RXBS support.
  * @cts_override:	Modem control state override
  * @gpiod_rts:		Pointer to the gpio descriptor
@@ -204,6 +205,7 @@ struct cdns_uart {
 	struct clk		*pclk;
 	unsigned int		baud;
 	struct notifier_block	clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
 	u32			quirks;
 	bool cts_override;
 	struct gpio_desc	*gpiod_rts;
@@ -608,6 +610,12 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 	struct cdns_uart *cdns_uart = to_cdns_uart(nb);
 	unsigned long flags;
 
+	if (event == ABORT_RATE_CHANGE &&
+	    !clk_notifier_complete(&cdns_uart->clk_guard, ndata))
+		return NOTIFY_DONE;
+	if (event == POST_RATE_CHANGE)
+		clk_notifier_complete(&cdns_uart->clk_guard, ndata);
+
 	port = cdns_uart->port;
 	if (port->suspended)
 		return NOTIFY_OK;
@@ -628,6 +636,9 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 			return NOTIFY_BAD;
 		}
 
+		if (!clk_notifier_prepare(&cdns_uart->clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		uart_port_lock_irqsave(cdns_uart->port, &flags);
 
 		/* Disable the TX and RX to set baud rate */
@@ -652,6 +663,11 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 
 		cdns_uart->baud = cdns_uart_set_baud_rate(cdns_uart->port,
 				cdns_uart->baud);
+		/* A provider reparent must not restart an enclosing change's I/O. */
+		if (clk_notifier_is_prepared(&cdns_uart->clk_guard, ndata)) {
+			uart_port_unlock_irqrestore(cdns_uart->port, flags);
+			return NOTIFY_OK;
+		}
 		fallthrough;
 	case ABORT_RATE_CHANGE:
 		if (!locked)

-- 
2.53.0


