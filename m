Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8084E60A263A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i7AGyFkQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVqJ4M3l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=; b=i7AGyFkQA18wsC
	XKvPUQi8pr6TjVdt8Rztzbzzr+C72its0ERDCS8I+3hhzTIBxagb8WUJGpOXhuX9zvZjjMs3eMnV7
	i7iGgX3zkdHB00+aQKcluwIaizmfHnU8ARAh80XTbJugcDjfBlW+uq7NSiGsJIVx8bZY3rNFD+NeH
	nC+pVEsry0bxm6XgRyuIOMtH/M9KRvweveq/eXKq6WItV3iopbSC7HDjOA+4kFf1qa+cnOokYT5cW
	zD+45uS7fd1YCYskic8ByFnA0hx3Frm4ZaT9yoav56crVjwTf5lMDElfyHoAVvlVd8XzaQsisswqL
	e9lH8YnLx6n2NC31e+YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb4-00000003Dpo-1mIr;
	Tue, 29 Dec 2026 01:01:50 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLay-00000003Dl5-0i91
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:45 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-71ec031ae62so3179167eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506103; x=1799110903; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=UVqJ4M3lq0Z7XgrLyhEWSmk6y6JWrG5saSSGQlSBLGKkEAs7D44Qz4NUqpZgkI0+A7
         OMZF67wnp7A5dQfVl8X9wZICLvAA6x500mrnfIkP6j9dpSw6DQbrjfTg2GM4/qFQe+aV
         94WgGs2euXLdnB0Yk6Saa8n0a9HnT2yZn5ULZzJTFoORXO0dClHjNKN+NXfK8KkW+8AI
         nm08q6rn3xZO+CELPjsJHxOeRcY4J92xZB7ACq7Uv6yBnaFV3wHD9txeNICWiEHuFDBx
         o8dQLCup+ZjQs+gDy7HHMQtkYdmwxwE1S4Ioodz/2TjHARcJfP8aw7x8q5qYt1H1IHko
         Y1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506103; x=1799110903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=qfchb44/Nar50dO43ZRxVjTjghHoMOJTtRXEgTtlS7RsM30zzNn+yJ4s4aYKnQZN6O
         9wcL/v3muMucr/QICk5SdjB/i8vAp13Fx4WzEY/jQ2uh7GWEfHZxAzzu4+5umq2JFzVr
         aEszpn6M9D+pc+y5cYmLIBjEjzJ86nLmxsSMw9A63FOwro1/bxiBhXI33Tv9T0Pe1X7t
         CUv+P4cDZdrhZv8bUXnexmGa0NET1Rl1AlcedHPW2rRLguNxI5oS/ACmsP384nTgov2O
         k/SV3R0KYopnjDPlAQsEjcmCjswGDZJVs/leeAhzlxLe7d6T3+S8Wnm+Geze5VdSQwtG
         UN3w==
X-Forwarded-Encrypted: i=1; AL+hErF1BWqSRidzqZnGefbrLjkmcwgCEYqW1AYAFZHT3EOzdcdxNgH5cBWGnX2GTFthNq0y/lTpl4v/b3pBex/9ENI0@lists.infradead.org
X-Gm-Message-State: AB4q+uEPCVp2QEOazuX31I2ymLrP9rovlHMhsgk6998TyPq8xgI9ia9Z
	fg9ARaHqRStY8XYgxoay33/GPFq0c0QOnhanfKQmFJh5b22EvPB0ubIk
X-Gm-Gg: AZFdTZfwShKH5nJEp/xkmJaTWEJTe7MRPfGVwQ8wfOpAC6wZGXLstvBBVWVgKoNhgjA
	mdXxMUzLDyuJrkXqhvB+VirLED+S+0Z4BujcoDAaoo8F4o/2wOGL6qxsFN5fad1aa3YNEPAE6Wx
	oD55gQql+v9B3ARMD5J6giMk9aS9JHrGsdxmxsojBWBstLMdck/HAj+uJ685BNWRECpYBGLBY7J
	/IPWcV6BydeE3ikLbX3tBcWBKFmHrGgHXt24ncclIU7wCsfR4d5jS2bEKbdvFFrLFttff+MQiUf
	CjLD2yGsKgUS+vTcoddX7AA5fLB2yBC0VboGueE83t2kL9m2yFlYPIRw+hMMwuh8yv+2aRYg9rb
	aFdapjqdmOYZuRlz4aMc7IsR6fONxBhLipNlOmcQTSZJeoNlkp+kfD/++IiuevR92zmhGJ0EspW
	GWGuj2sjuWWjvrqpGk1rjxei3fT+PrB3EXqfiPJZtAlRtawr1z1KTM+1Jyf9hwr2lSSywOCZray
	3t1dhdlkXQDOFQs55+x5dUZHgenFNDCeCiliCIpzo2A4ljO2x1Vo2f7OcV8xGFYDy1adqDD4s2q
	p35y+wTeQk4Y05cN4KqsfAF2itR9XqJhT2sOPLfCfOnFNGqdZzgc1Egn4tZujo6ABLKRRnuPWVS
	e6ZX0kTX8/Uql/b9TboLErggGT15HDtwYQV6bS4g27t3bDnHYZxXlPJ71OWBM4QQ9ugg6t6oIE9
	3oG+p53SnQOAZ/m4N/ajA8RCvFnMLOjfyggfzFa9FmwNA+9WwNtqyaUtQL185PG8CX+0+qTjARF
	zuo
X-Received: by 2002:a4a:e914:0:b0:723:7b11:8f87 with SMTP id 006d021491bc7-73ac3e0ed9bmr17857497eaf.19.1798506103445;
        Mon, 28 Dec 2026 17:01:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:14 -0700
Subject: [PATCH v6 07/25] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-7-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_170144_222734_DA772E28 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A veto before the UART disables TX and RX still delivers ABORT to its
notifier. Resetting the FIFOs then can discard queued characters even
though neither the port nor its clock changed.

Record the change after checking the baud rate, and only reset for an
abort that matches it. A provider reparent still updates the divisors,
but does not restart I/O disabled for an enclosing clock change.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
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


