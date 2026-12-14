Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631EA606B407
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VQAbR4X7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9qrSyRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=; b=VQAbR4X7BrMY06
	NBcPoSv+hf3WIX1PQJzrRSeSJnpTXVSwqREw6PIkch7y5le+Kya49KDP2hY1xfE2KMLks6J11Dhou
	01JshoXLrnnjlgYxfN6M354LB/upK+k2YwKaMF+7PAt73JiY/1Mn213UWRv3NGCNavW9/hTyCidYi
	T00nv/jCPQijaF5CjA+CC8J7XEpvbVVIJmmZSkVpf3VgZZgWe6gEBjGhsxWUyk3k4Y/QwlZoLUKWZ
	9wfc4N9g2UJRz/z2nI8B5gqDXGfz/lLaeRLyUpITuawUj2J8HjB4pZ1DqnMH363/U0gnCOFuo+Dq7
	304vMbFlsYR2yeWMBqkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdF-000000060pP-1Qmh;
	Mon, 14 Dec 2026 02:17:41 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdB-000000060mC-3Vd7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:39 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-4b28d9537bcso1825416b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214657; x=1797819457; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=e9qrSyRqoOrV3sFbdn649sZf3YgaGQ8vxy5iMQ92iUbiLo45B+mp7MNKVCMud6SNRD
         lm/xTKibzWpcy2X9gC0pAdTBaiFcIhk6MArE968yyeAJ2o2dd1aAL/Bu36HyeS3vTeUK
         8wpbtSQRT4KMBu2zSOF66Jaxfdjflks3QvvbVUxrRtGQAS3wgZh8TofDgE4KnwVTCkD6
         ZnmwcNS/P7GeCWATogbL+wBCZEeSimFrPc4Mc6EYIaEUJAZBd2XoMnU1s460aSUeo/JQ
         6P1U5e1eR147j2zcxAvoRyGtjKsfGjhD4NwPVf0gsiUXcMksUJ6lh/ravLq5YZRkJYYi
         QIsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214657; x=1797819457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=OzVXoN7DX5Zk5gvAxCirfS4+1sujcy/xYAjvX6galcPJ4x7f20ESJbm6gHjZaer1h6
         OZGjDEyCC0Y5YmlTzYMrpMRmZF18BckYRtytQltCXYjSSTES6vwoLMofpGLzMfJx8JO/
         oGfwIXt4Q2aDwmiDQGh9pz2A5hp2PMSrt9F1uOGL/xXJBrO5khoEeDwIPnrvKcYxTTCC
         fQMtRjF+5ykIkyecJvFTbC05NpYKiyMo6y5bq/E36wAtH4Sx2hg5oYKQyDvn9am27Yld
         UDd/3wMB8P8MPdMzY5R6WoaAMBdkBuYM+7OE4MlFCyhKRL1pbjJkOsov1pNf0sCu6XP2
         6B0A==
X-Forwarded-Encrypted: i=1; AL+hErHgSKGiS8r1FY7/NqoPDM02xtcBbP4R8Wpu6MgRjYiHwwKbCM81jbyPjiNC6SCw2aMNxJEQotBdIX5khr5GcpMD@lists.infradead.org
X-Gm-Message-State: APuU4Z9sDyPJUuPO95r36u7xvXmXSwLUtIOjMPVHO85Ky6HeCu+t7tbx
	UMI55EWZ1GuwGqbpReCs2FNyELTAFcqoAVGAFt61AIIQOXt9UUVWWUKrXzj+T9EJ
X-Gm-Gg: AZFdTZe9FgxMsq1DdKthgbERNZMeJK7qX42rBAfrA6564cVVwkOY72KWHAfrsaHmRd9
	AswoMw1UdwEeC5XGwSDj9PZ5tzAdiOsnvvK+ebESvLFBmKxJ2CqkcGz8C/N1GsMpIbF+hPRZJa/
	/bEn+4w2qkbROdHqhEV6EFsQzzfIhPJ5iCMscNxoNHhI4bbBojpGnDRqJ2+4hrifNrT4fN5UyNz
	9MbB44ljvtkazEgmNkc81ArN6HxoM5e7y+cqRF/Kz89h7wQcWKsphkCOkgQ8n/bvaW1OhiPFgzn
	zOG9JkoR8ui9y5rquWb1Pc/Rx1z+K7LccKCvY3nzQyw7I03EdXAt8cIKbyFhDjWKV2BJquCm9/C
	2HXPk01Ys3dAVyf9zpO2RhMh8riu/HrPmUiACZHQ+WfQukSKf3xag6CpdmSie1iSWRiW6cDMCtl
	h9zVfoBUG3MCqXQyIPb7chSUHQB7ET/zhLlPyE/JGXD+TMe6jy8E2D6XsqoMiWcpgnxVEYeJVw8
	x0LuEZFASvsEiQS8BKwDvGY1y1C/yJS1HBQ20ueE0tew+s5u+Y9ZEVj/CSpZFyeeClI15gSWvDF
	6HUz3r0eZEzGoqc39BCENAHVBlgw1s5u+KYvKO5hk9ExbaHSLoLgfJ7NktLBgKKoqV+JkHue9qc
	od7NxpA7VRg5J3KklQL18MmtLXY2SjCpRQ3thhn6UCZRACyorB/jsMvCnYghkt9y7RZlpyVttMn
	gQqjxJKlKWGWspfzmQurZFCtV7YqbK8gE1PSoXYNb5wIo/k0AFvgyvqhBg/23vYEgsCsSABt/gl
	b0=
X-Received: by 2002:a05:6808:660e:b0:56a:dc07:f21a with SMTP id 5614622812f47-57fe1d85469mr6550155b6e.30.1797214656733;
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:06 -0700
Subject: [PATCH v3 07/19] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-7-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181737_894733_A3316B5F 
X-CRM114-Status: GOOD (  14.58  )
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


