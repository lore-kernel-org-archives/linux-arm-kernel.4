Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2E8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOJaAWq2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIRDpxOP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=; b=KOJaAWq2RIEwyg
	uj9YPs4gcd9w3vaeHefB2B9G4aAxi5vQTLuu4ptzjFowoNXFhu1emFz75dhBmtSSyG5O/Y+gDFV+h
	y2J6VuiBP5SH+akm1kS8MOuQOUGHac8fxDfU+/hE9geIHFbqk4yflUiJixxjNXJJ6iojr+cySgNgx
	gKIWL1AqeZOtusG3YKD72Zl/cyIBruoyrCdGL/+u+KzY4WfaPXgqzaNLznGbfZnfsBquJSsV1sP18
	yQ3OHrTz3/KntEpV29JxVqgqsPikkEuHoAXZGch6SJafB/iNxAaRdEGFGcvLDRTLXY2S51jVjjejm
	15VsIrxs4fgtdAsVnD/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuU-0000000Cdhf-1VOI;
	Wed, 16 Dec 2026 05:50:42 +0000
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuG-0000000CdWY-1Ert
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:30 +0000
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-451a49abd8aso988855fac.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400227; x=1798005027; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=LIRDpxOPxI/Gm8hee9jaF3vmPy1Cz8TGSrziGkKTPNT0cJqM8BhWHCkY/bFcDs6gKk
         iopjlPz6SoNHtaFXIwTWK8NtNEQMmIFGe6bPem62vjE0KjhlEe2dh65ZxTKlRFLa81rh
         e3wopcRBLtbO59ZHjPt8+P5MQNx/245HGbCcC0tAqDAWFB94LctVLaimEjQZDcPodVo9
         QkHgxod5HD+TGmUBmdQo1lXodH5nvnklbWYNGKfLkVhkTGUHmLqSJyqetqK7yx6NWJ0i
         R8m+qPt8o74ZVsHOwQFSqueS5Pn46vOzLg1ORhXuJA/VoLvzGyfvmhb9Kvjk7TC3FSrB
         33rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400227; x=1798005027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=AGXd2bQSKUgDXS8CRfYn7PjKEp/RhBzPesLXSLaUW/ui6OnguC9rXbaWZK57oVZUMw
         BUZj7f5vrndg6qsTuEKV4yHKw3NAxnjzkAWR+KrHNvXXPAOdjxHYEeUeQ8wNihgVNZUl
         zy2VSgM3EcCb8W3eZKphlfiRMzvdLDQSgKFlnkp+no0Jxgv7NSHXaLrjYg/89Ps1q+Hp
         7adxX2NMerd9jc6HR+qp/FLzdNeXxEYb+tySzn41CSAyH4ot1Fz6dd9GEOC6deWenYgf
         0iATVzD15lae6tAxsAiHK46UKVCa1SvMUvghfN6v5VoKQTwuw5T62DsdXtBBBGR4wgfW
         +18A==
X-Forwarded-Encrypted: i=1; AL+hErEpn8ljr6Ko7LfsALbtnNFZU2a/gF+MvXo/WL02lG8OxkUOQMEbVq9BW8GZFEvYG4tjE2kZoxhaYg8lK44t6VF7@lists.infradead.org
X-Gm-Message-State: AB4q+uGKGELSCfjJEaraZ9DaH+Z8KthjHEI4BVwS9t6yIOcLWXm9+BBF
	FGtcDw0HjD0Dxiq3B0gmn7mt5royeuppbLomqIKcVUs5eEKxhfwXrKUf
X-Gm-Gg: AZFdTZc9I4hTcC4KFA62N4gzJbKRMMyrudTdcF8Y/SQ90Gm0WVrQFN+5NXe4Vwr/tbZ
	5stYDHccPis+1jZKvT31lGI73D1OO4wWcdXdU5UoZLiITipCmex1F6r/29JOZzNgFcffEphVg4z
	QF+amyMOZ/aWTaNmuC8waPUXvkeEf9HEJOa6Kr8kxgHGLfBJ1TWA3dGz28oTAVr6vN6d8NK1RaX
	fbVaxFYP906LsmI9hmQS3KxcejXgO/iswHzE04zwIFsvuUHOThnXhnfsE7lt/p4epE4RUkFapSe
	W7+MtLtZBpPdq+iN8wHmyzPtWQgpvjOlCTsUGolQAvf5iZZLGZxuBWWU9AdMdm3bTNnYR8sO1YB
	LatoL/ck3dpxk2pWNf23quUugYdKMs1t+d78waF3sNLM5tKdxz4h1AxcyTmj2E8fn6snQs0+BH8
	/lwlbL0BGKC250+e4ibqDewaebeH12JzHY5+WnAVnrtAoOgtrNORUCwSff78BcOsDPrBY771ajT
	67MIK6uBKr8ApIH2eTvb+KNK2HJ1YwLrp6yOA+TGn0YOe6TK/ug3ylMHE1t6nAhDmRY9CFGCcnN
	RtwjsEvNT6U6F++0RZhMwoWcwyYjA8dOlR4xowtY7n5seiWmkD42VmMgBQ79/tMaJ8YMKlERQbH
	c/jMYZRih465gGlv5XDCS/1dDqe92IYku2aPvdBOLww+mu00FUfQeyCGeQZJSw7y6YtC5XKqFC7
	aopreWK8ij7QlPn2IlyyVPmfUNBxYfmav1U+qdmfbaEL69m/pB7dV7AZNZZddk3QHV3pfITtSSm
	t0=
X-Received: by 2002:a05:6870:d40c:b0:4a7:4a7a:1e27 with SMTP id 586e51a60fabf-509288cd091mr1431151fac.48.1797400227084;
        Tue, 15 Dec 2026 21:50:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:13 -0700
Subject: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215028_460673_7E173886 
X-CRM114-Status: GOOD (  14.06  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A pending UART interrupt can restart RX DMA after the final flush or
restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

Check the existing DMA shutdown gate under the port lock in the IRQ
handler so a queued interrupt cannot restart receive processing after
the final flush.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 818524da0d7c..6bc147769682 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -789,8 +789,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -804,8 +802,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -1302,6 +1304,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0


