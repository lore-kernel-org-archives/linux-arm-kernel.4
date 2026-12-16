Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B27606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NuaOSuyA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=my8JmEiT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=; b=NuaOSuyAQeuoCq
	00ODpMs2KE4wn86AkrPKbME7TMTe5L6FGaHORKqXOn3tOithOFLlWp7qGt70LvpDM5ytnWxJITugr
	jpSrmV7wnsfwlQD7w2lGoFCURxy7SpYUcI78Hq41D0lerwSyhHaP07apQRQeTuXcsgVGon8AW3i5O
	61UujS8sQpSDxQtjtl4A5vh7krA+KYv0LCkJeRyvaxmFLpttX+nI+40tEhKA7yA1ni8msdEHsoc+E
	lPSAj9Z8IDOSVls3srRUKJCB3Xm4naVKlfYhNMqOhW6wzdswePEX6sl5RbmXTlP0bPLgeOhmXlORh
	Th1JsE2pwJiDxRGncbSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZZ-0000000C1Dx-0mpo;
	Wed, 16 Dec 2026 01:12:49 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZQ-0000000C17c-0P9Z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:43 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-483c607ccb4so761866fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383559; x=1797988359; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=my8JmEiTWNQBGHCdyum6Kq4IiTGDdnFM+FJMtlTccKopBCHYRgb3S5xPb12KUmaa5Q
         vhIAkQhM0ABoXvoRU6Ne9YRWkfYZhHf7R6eVD7EhmTUerQPB3rilMNNRX4DV9rQ900BF
         DviBmhb0eEcoVKxSXulLhGFSBXy6cTgD09CPHNjfy9mKZumbxtH3DLixNnzfedrNTPEX
         MBvX1DffspN2PZZVLG0UVeDsQg6NgyP0l7rFFepEErEcfA1Mt/qRcNQvQVWum3MF9Svg
         1ZUrpnjNvb2G1sJT3L4SqUulxSJVMwF7QUPrhWAM+w/3M7Spt/TKx0h0LGV2skkCb3p2
         Ovxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383559; x=1797988359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=Zk5y0B18Srg03Af+zBQZRJTkjjqibsY/s2DR5qJWLzmrnJzjHTfQl3xS5UDQg1sJGW
         D7sg3W5PP91YoITysVRE88jaay5b6HP3pImrCtCafD+TPguTygv88frMFzAsxB7NERrU
         dEGHUfIVCq6Z9zY6eW0UaveZEM2o5DcZBRNBUXjryY4JrKF+qHjqqD7Q/bKk4Roa6OFw
         lkCdFWZ265nxGTOOsu416otY2MU7kM9ibizhtfoPATJzm3afh1aTLcOZ+zPKUczQi7Xs
         sG1jjwtDH7dSsQsH5ui29uZnNCL9ozartCDLBjP0lTiechb+Z8xKeEvN4EbyLdrcgy2B
         T21A==
X-Forwarded-Encrypted: i=1; AL+hErE2DnDZHUqUkt0POrNOSeNdAQ2KE2Qm1V0myMg639lxBID71x9kbrj+uR+fpTDI1A1OMsN/9xafZ3n7dnLf+/aB@lists.infradead.org
X-Gm-Message-State: AB4q+uHO3C0CPKUs/myPTPSLmEiALx6YdVYcrLwtXw4et7ks7Aotd8o8
	tJQJFQnHvBb7WX9MApEkz/3V72Dia75XfQujVs/L0/sblhfCK3T0y2i2
X-Gm-Gg: AZFdTZdJtWSp228zecxxL0M8Xk3bJiJ51yyoUvAHaCBjEYYeAOygWxG/PWYhUt/ETiy
	ddT9grZ5N4vqL6z7Xt+k+RQlE5lZ5uxVQOuFWtORfexK0IAus6P3zlpGBPSTS+cWm4DIEOakdiG
	U0oDjz0Gq0zf8P0HNikIhqmvYYutnOkjRW+wEsndqgEQyTopiE0a1fmsq4iMDD8Nuq7LRZ3RWFL
	geYe25CfA4+PP26wEjzvYS3y2MsupphdB1G8UgbszOHFGE0e/ZD69f8LvQZ6AnYOy58Tdvct5rt
	kKNdg2+nSUQW2zLj8/jCIwyifbxK2p5PDHnELzTQbc5uTbisqpRWL31GkxTTGmCCA/zDoZP+a1m
	YBNTIxfiW3k/yO+So4RYb2o2Td3GQlV6kyrly2qh8emE880fS0Fak7T5XtwR/6hCNn8gD1pBJL0
	lpS4mK3L/eBj500LLLVIrCc+b4tlhHlaYf3RLLVwBc06e3Myxwwa7zrH/AY+TlRFdM1FNrwCnHG
	nzk2hph7npp5r7clXgYZPumuvT8ks76yiY42JXdsmf58oGhYwCizSAzbZCStcHJX/GSJqQCIC1R
	DTS3TvHKLOw8und2AwrigF4hWFNztPasQG44Csp4+VxXm10Ptksko3FWCWCvotT4Ho5jbCPeWA7
	Wwukcev6T3DZbSvWOTyeD7SefQ9GWfX3VNj8XCrI9iz9Tc4jPIyDZB59HP2cK80+OerThBEN/bt
	NXTSgVzYxkvqVGr3JgPjIRRlgJyKo3e2lhwQHNRUCpeotNLzw/VGDrjgGT/Hn/pwEY9vu6S2mMT
	1k=
X-Received: by 2002:a05:6871:c301:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-5092264dfb0mr848783fac.25.1797383558931;
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:18 -0700
Subject: [PATCH v4 07/20] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-7-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_171241_885511_C735CA20 
X-CRM114-Status: GOOD (  14.99  )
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


