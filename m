Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAA260A2611
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x2Hpi258;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgaeheoH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=; b=x2Hpi2587CwYV7
	HOmdMPmE86QtSi/5/WP+9KTeqEEn6EVVKbU0mDoDuHf0hxDsqkqtxPEvcPUhYdyitc8us+qPr8S6x
	y+3Uj4VgXnylIiHPcOCMAW6xUjNVXXtY/OneUcCR17/uyg3OQgBkDWCexeFY+9Zs7T2eO63+O5ezu
	Am81MM1h3xCwuWqOLd2mWg2TJpz7AFEjtPFQX6eTnukPxLqmWvE/ij1aYVlj1RHeDZDPQWI0EC+iR
	N6rY4dniv0ITNvv/T8o4kPS2iRmjmgMT5CU7lWO2R6JMputC9Zgo35iiGJ/8XOB++e3jeZzomOsfn
	Lb1r+HOcQJJe/6p0bNnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qw-00000006iBO-0FLg;
	Thu, 31 Dec 2026 00:54:22 +0000
Received: from mail-oi1-x22f.google.com ([2607:f8b0:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qm-00000006i3A-1jK2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:14 +0000
Received: by mail-oi1-x22f.google.com with SMTP id 5614622812f47-57ed36fe509so4031278b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 16:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678451; x=1799283251; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=RgaeheoHcntaOeLO/OmnU0eEJXrniTyEKC0GREfdvqYsCebNbj8sR3QL57nHx/x8dc
         VX+duCTQCZXI8pZnqDE2pwp0BV9UKGiuvM6EeF/UAB0xL0Z7MlKEACWDXH8EqMi3ah4F
         6A51xAaDuKg1LAVs6/PoYE1DZYRPslIbywdHYYVMHaRjjyi61T1Jnw1Rlkf7zDhtZFQ8
         MehEtbfLcl3EVORpe3KvWjSaXfjQ6gibpn39Pd4v94q2XnVLLf27ZA8EPqT15DSFyY8H
         vjZgqkcZQ5GTSEXrhf0u/a0IEb4gEKd33iBtwWfp551uwjmC9YONgTKZTgYS8NRsJ4gD
         aHsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678451; x=1799283251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=bZW8eZGMTEZ+/nLFc9Fizj5w2DvhKDW7U0v4bylJsJaX6M2EFD0fErVbvM7uV6nqPO
         X7OYYY3fXORUc9ifYz78+6h51pzA/SsQJIFHeb9JndjUuOWNapaVbe2BoHt5sTNnXO0V
         AtBw/cdc1PNR5mu471oLFmzY6DAm9k9gXcZZxHKLRFI8jdqlqTskeI8cdnm5QP0FMbBY
         vfb4f6mrlB6CeDEJ68tfvTX6Euo/oeYZkZrWIckA0CcCUXPLKh5+WIPf30TjwVANSBLN
         I4uj4hPisIJ0pH0BI1hIBv7ynk3JW7iWNVvo+iS1PO9zxb0J0YamYNmbQBgpVbkLkoGc
         tZMg==
X-Forwarded-Encrypted: i=1; AL+hErG/aRyprbs2WiU9uILYDH/W7qf3CqB5myJrAkV9K2gz+l6S1zQlVc2nsZywRKO8dVwl+VZ4Arf8a0EGFTNZiRBD@lists.infradead.org
X-Gm-Message-State: AB4q+uEc7PyoAhBUy+gUvsbfjMBsrqlF1G0RdrzjRsGM4efneEv5y3k8
	J69N+hMAiYf9IqdvlUo37GG7vlh7gnFtouKLDXwlnG9WbTTMf9dCvYpg
X-Gm-Gg: AZFdTZf4N57TFPucbxvz7GaQVmqe27Euppkybta1HjsmAE+tW901FANaIJO8lRtw+S/
	ZR27QYDwrfVIIzQpUBCNnNT2CFrqz2lavbo1jQH/XfVPYduAyhzPk1yI6I9+16JNimJ3YKhDnqy
	k/n9oefBOwiARGGPaDwTH1MGfPtlN04ZawWqo991CQ1HFuiBJB40djamYDBCuYSj6786GDzTdxl
	hHzpu5KcPbXgq/pYoLu0QR8N7R7Xo6wMOLsrV2kQIMGGhZ97WmHnVQoD0GyA/TGaZEYuUaBvpbl
	5fdQInur3WzWZ2CED6f1yJXPJDOl1HHUuPiVFVmgqNoBUtl1eogWH/Q28/opp5ceiTPDWgEz/0X
	mqylYA4EFauDErtuT7NiOqQ0cu12wzfC8fjVRpQ1HDI5on7aTYr8keaNSbngWl27mjn0ydnDV+0
	s6kak8rY4kC8MpPTIzIpBeAAM5X+GgF+HuzzjJLidC2ZzlDEKcnONn0SuAIvFA4n76r0JlNpPp5
	bMsWbejjens5nwnfkXjGDMVL46Es02AflGIhmZuZqm/T/CXVVHUAJUSprm9eCvA+M/PDUXYABmz
	qiagRxWLvyEiUnC5xrmf+02aMGxSiSHDlz6hzJshWKaeeGJqCuVa57Gg046atQW3a2t4f5j/eVI
	u1x0D7MpX0MxQNpr6kqrIzSNI8ZyUTS8oK3kqUm5CiH1Y5hzMmsAguPeq81ZMvo8tst5OCJ7ApX
	jgQVy4Ttnz2GymROQWao1EHtts9hzKkBi6WGrOZSkyrckIJf8cohqQWGsAgOvA3txSGMJz5YkN9
	QE=
X-Received: by 2002:a05:6808:1902:b0:573:fc:19af with SMTP id 5614622812f47-5899d7b2705mr25101201b6e.14.1798678451584;
        Wed, 30 Dec 2026 16:54:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:34 -0700
Subject: [PATCH v7 07/25] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-7-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261230_165412_537945_D74F6725 
X-CRM114-Status: GOOD (  14.27  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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


