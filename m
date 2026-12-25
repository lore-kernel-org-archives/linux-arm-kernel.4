Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC48606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 14:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ezFJb24E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YST7IkdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=; b=ezFJb24Eeff4+th/X1HD9H8YIR
	oPv8q+yUHfM8bCBG+FaqUwmPjwOBV4A8+VaF3sNKIYCgLqE7pbK1gRUDU4fz6GkW7bec/tbIYx5t+
	hsp1enM+cszaN/i9mDr6u9wxPajCn5tT8/a0o/EQ8qhz3vZj3Ya56pAldjlStshI5vJk7kQK3K63i
	+USmLzveUITg/1/CsSEWBdNdCAa0U0aWQMMvgHnUd7xyESzxv3KmXM+MIFEQMxiCp+VzgwUwtZ55A
	RlESISzJfbJLKr2iW5WKtoDUwsvAJFRVMfABwcZcds1zl8wOoP+Ugj0NJXJeMiBS0V85pCbaoco0F
	3QsOYW3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6LK-0000000GS3F-1LDp;
	Fri, 25 Dec 2026 14:32:26 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6LH-0000000GS2s-3zVT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 14:32:25 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8f23e273f34so1722753b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 06:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209143; x=1798813943; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
        b=YST7IkdFfb78TDWEBl0sEbJtkAIkGpWiXcIetaR1qHTA+hNlQWqqpW/1EsqHGFTnxn
         rkX+Y98Dexns5qPfztuXSiV/YxJznBOb5ORTzeckEvxb93JUDUE2MLrRZ1BDJCCJ3pG7
         2sqKm7o4dyf6alMeBfHaJF08mFLCWqKP6ooFRzZBYLBpa6tTwT4+jWjQGaxojKQKi2N7
         JCR/BFh2bWUAbwK1vG/1fx0DtCTQGVchphqlAlaCLMgT5k3UtuwhkV1t2hdtuX/7cIeH
         UbvNUV7vUTvLrURjHRfDHcBmHgjlrxXVldUW5u5yMx2+1F64azG3Ltf4bmGfxEIoW/ln
         AW+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209143; x=1798813943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
        b=1SmqeXRXhLQPrAJA1aFhEL2Cbk86DbWxPpKB/4FnhkQGhuyO/xcU0Q0QrmQrAk/cuH
         ItPO//sDE742JxBARcetLkwdz5tpVfgmO6cBlxwOmZmPZbpYZ2J9FKz3zEOPkRIc7V3N
         BOiA8BzorCrAe3Ubl+5dBRr7vEBcdJiJcERELQjRZBJkMUxrdtwRGbHJT4gdOam8r+wZ
         Je4+PIC5KqRZ4+i4JLqlJ9xXpg26OhhPxN3CRinr1X1qK36NSRViC0bKbUlCEMnmzV8R
         btzquXSBlFnBtP+NEivcp9DfREBEFxUwMqQ1G/FDKIhzRdfARHXwtLjYVXsmQPJj9x9A
         b1gw==
X-Forwarded-Encrypted: i=1; AL+hErEw6Eol6AMBqsbtLgSjsaXqVHVJH7ri9ka951z/BEDSu4ASuZIdB4y8Ajo1bSPFUp6NCZHVfy7uckhmIkVkK2L0@lists.infradead.org
X-Gm-Message-State: AB4q+uEDQUAFbjJ4KoXy1ZW1TjQUg25k2t5ExR9CDM7U/TCUDIQMMon9
	n7baS1KnlbkemSJzZAtUoUzl3mOHxDc0vK4svihO6wqoGNM4OnpTNN/I
X-Gm-Gg: AZFdTZemWlmcBu9b7xbJVCHMSWRNNz6Dh0LY/F6UtdH2nLDkyb4dDndYs9QlJcNlv/X
	Hncm0B2KPpoUjsoCdUr6PzD+CXpY7txhfeZjConzEB5VrNMcQgZeDj/ppvtfFWPITJSMepYvI9/
	Y0/Vto3j+aKB5vXBgdWydfdc4Dwk5pOcB1In3klSLcQNV+oofWeoy+Zz20/Y7h+I8lrLJy3hni8
	Fcqq8Q1jqNrAXnDZqSmZXewtDLkLuedBFKcXIaOt/Tch7eKDbH/I/7zL3nIUF82fQ52PDv3zb+a
	/i+jpVejP8Q5naO61h4eOrh7LnT1CjTENhnDD+hUg4+eGGTKEfCXmek7Tvz1oRMeTRgNO9ccM/D
	iWzUpRBV+DJaT62fI3jsmerE/z4Q5unC43MZPrLuzXjyJJpuZ1HOVYJ20g3NysijfFPWW8FW5bu
	7Ip5mJgKF5n7MNvbukXKHPOkZp424X57dhqPl364iYH9MbN3zhwPzzNe4CDaToOi26EpruhPF6J
	o9NMG7Z+5OdB2rVXHO3P6N8ke9Cg7td7CGCaP2O5XV54CnXh0fp38lfURfLFq5eorWQkDBvdJJ/
	zWxvy5BmT7/Zd/m3aHlibffgnj3ETHy1pR22r2w9FghZIw==
X-Received: by 2002:a05:6a00:408b:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f274c64bbamr9981196b3a.14.1798209142683;
        Fri, 25 Dec 2026 06:32:22 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm15175144b3a.27.2026.12.25.06.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:32:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: lpc32xx_udc: free IRQs and drain pullup_job on teardown
Date: Fri, 25 Dec 2026 21:32:16 +0700
Message-Id: <20261225143216.1217393-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_063224_015730_673FFC3E 
X-CRM114-Status: GOOD (  10.58  )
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

lpc32xx_udc_probe() registers four IRQs with devm_request_irq() and
devm_request_threaded_irq(), and both lpc32xx_usb_vbus_irq() and
pullup() schedule udc->pullup_job. Neither lpc32xx_udc_remove() nor the
probe error paths free these IRQs or drain pullup_job before destroying
DMA pools, disabling the clock, and dropping the ISP1301 I2C client
reference.

Free the IRQs and flush/cancel pullup_job before tearing down DMA,
clock, and I2C resources on remove and probe error.

Fixes: c67d4262f617 ("usb: gadget: udc: lpc32xx: rework interrupt handling")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/lpc32xx_udc.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
index f692ee46f828..df97665de349 100644
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -3117,7 +3117,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "HP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_HP]);
-		goto err_destroy_pool;
+		goto err_free_lp_irq;
 	}
 
 	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA],
@@ -3125,7 +3125,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "DEV request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_DEVDMA]);
-		goto err_destroy_pool;
+		goto err_free_hp_irq;
 	}
 
 	/* The transceiver interrupt is used for VBUS detection and will
@@ -3136,7 +3136,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "VBUS request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_ATX]);
-		goto err_destroy_pool;
+		goto err_free_dma_irq;
 	}
 
 	/* Initialize wait queue */
@@ -3145,7 +3145,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 
 	retval = usb_add_gadget_udc(dev, &udc->gadget);
 	if (retval < 0)
-		goto err_destroy_pool;
+		goto err_free_atx_irq;
 
 	dev_set_drvdata(dev, udc);
 	device_init_wakeup(dev, 1);
@@ -3157,6 +3157,15 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 
+err_free_atx_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_ATX], udc);
+	cancel_work_sync(&udc->pullup_job);
+err_free_dma_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
+err_free_hp_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_HP], udc);
+err_free_lp_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_LP], udc);
 err_destroy_pool:
 	dma_pool_destroy(udc->dd_cache);
 err_free_dma:
@@ -3183,9 +3192,15 @@ static void lpc32xx_udc_remove(struct platform_device *pdev)
 		return;
 	}
 
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_ATX], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_HP], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_LP], udc);
+
 	udc_clk_set(udc, 1);
 	udc_disable(udc);
 	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 
 	device_init_wakeup(&pdev->dev, 0);
 	remove_debug_file(udc);
-- 
2.25.1


