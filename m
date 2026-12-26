Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512AC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 05:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TUHDS9UB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8SI1MZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=; b=TUHDS9UB5AHcoOFR9ZZCZJ0D1s
	OVgx9gqfT6fS5JpzhqlrS1PiQsMVG+ak8RuR/er9d9BSO/YhetWT7LdsvGSIMR35I69oTFgQF+Swe
	iGRMymFU61pNwiB10EB6tL9cPtUyCmAZW56Tl0vlv6q89shvmuhP2Gr+h/FF2s96hWYVcD1xuYDV6
	DvmpHvoHcJg5+0QCYAvKiPDLuY1vMxZfJ17O2t1+8QOPAqKI7TnGxTo7U5Qeey1WthDuTFH4z0RCM
	eIyatUhpXsnepONv9r5D4fEqnAAQOhUU/hECrKyQHPsuEG+FSUEyjXhavBMvoqoCufivqwnzikZQ+
	p9L8tUMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKSx-0000000H3AB-2fQD;
	Sat, 26 Dec 2026 05:37:15 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKSu-0000000H39o-1w5r
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 05:37:13 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7498977eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 21:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263431; x=1798868231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
        b=g8SI1MZoWDkg7WENrjniSSuLblXDpsKpfsdYVUUXMF5GTMEZI+vGZ5Id+uknihmm8X
         ILnr3rhIIPLNrHPupuvdpk5GDHIsGJWss2CcrgxLNsMCkxj1xYCnk/gbF+CTFGvIB0EE
         ZRwaWVbn+iWY0MkAaST2e1r181aKU0HqZhsJd/bcUZJFF3zHDcn8cK30fXTGOfxo/DVo
         MyB+BccrEu5MVcWoz1be+V3A+mXHfkYY6hKyvi0htsmIvX5FwFqW4gk4ucEPS/MCLdzj
         ba2x33MyDGUvGkQDnpYVVVkaK/ccSgOk8QbLVtUpTx0flf4FdmUEkusUA/8bWnQ8W8jY
         QweQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263431; x=1798868231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
        b=wiv+xGVFU5LVe8JpHjSVBMdJOro4kScClmLPrQZfIhVQ6zGnDOls6OjDQztAanAX7X
         pYAZcUUifbxiZi3fenhG96Bchf4yNang2HTBUj3yQYCuS3NK+iaVAbB/4FJ/HLdfUMPI
         nGs/aikepB4pDdb6nm0ujzpgXoQT6PuO6SndR7haboP7m/GW/zrksBIOEvI5/iD3ZoZr
         /1UrZOD80Z0ZzRN2zIRhhaYnrGuje3s46TXhYS4qaUL1ALhOedCpWSW3enbZu96KRxtI
         M0hrYPFaYQlDHGSCaWU+NNg/FBJRqhiqXl/qoPfjKt1dZYMhRReCgbZcJGxILGie2W6u
         Kcig==
X-Forwarded-Encrypted: i=1; AL+hErF6vMLY682Xf0pBWjD9frtjepAhFQ+uv78kAZjKBX5kYc8kaaegsbLJ49tUVUpPVdaMwQqlaAa1irJAbn/YmjCH@lists.infradead.org
X-Gm-Message-State: AB4q+uFmR+NcqP5Dk6SzGQj7UTi/31dqGhIYgjj86q5NK8BRLD5BzOR1
	WFkt3tYzBxlPYZN51gv7k1boPThwzKVfQrr/Bh9gDmeGWwmDjQ4VlxjD
X-Gm-Gg: AZFdTZfrf6NTcxz98RIbToS92l9k+Gc8q/PjT6Hby72GEc3xP/4EuMO/6lcQTTT2Ikj
	jRYmWVbWzlwkrHbIBo02TpfZFBr9hqcb0bJX6sJU36t7Vf/uSOJPJTn6IrJg/j4iCl5MfU11n7z
	9tOLCBzkq7R8srUP5he7y1gepmGJweNFat/q+gV7h24CVHB2btdHF8yDlAeORkS2Ko37McEzpy5
	7C+gLNhrSi+cdszsMaLDVj4JjSyQJNiR+Cg2VNnyVeRoxqHjB9CTysI1Ro7kbi80kSFm1Sp/gV4
	vGqf3ZOQADzaSH/3AOoSjuCoXKy7Pm7Qr2bNOFoqR5FJuFRfV9p6+eIn6RvaNsRYyDsBG4E/6dC
	p0/rriG/Nylctvh/11no3Se7EZTucvuvuz+Sv74/ygZQH+ic/utjC9V1W8ePsTUI/+AltxyaOEs
	htFN7cCREgfgH76Pw+yHEcDYrPQnvUVLDOJotwpudXdVxWp1rpFlvBKcMTxoZ+DKGdWSUG91w2t
	LBqXaowWrn6cV+vAvG4typ6x5X+95/gbWtCjzd3vZaK9e2+02kcQy58xmlk8mU5aH9PDVCJDibT
	b6EJD5rynOMTJGbfAQ3+qW3LyBbAg91tmbZtfZtIlEWcgw==
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr11071656eec.23.1798263431340;
        Fri, 25 Dec 2026 21:37:11 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm25948702eec.5.2026.12.25.21.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:37:10 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: gadget: lpc32xx_udc: free IRQs and flush pullup_job on teardown
Date: Sat, 26 Dec 2026 12:37:05 +0700
Message-Id: <20261226053705.3919638-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_213712_531531_F6A35DE7 
X-CRM114-Status: GOOD (  12.98  )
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
devm_request_threaded_irq(), while lpc32xx_usb_vbus_irq(),
lpc32xx_usb_lp_irq(), and pullup() schedule udc->pullup_job. Neither
lpc32xx_udc_remove() nor the probe error paths free these IRQs or drain
pullup_job before destroying DMA pools, disabling the clock, and
dropping the ISP1301 I2C client reference.

Switch to non-devm request_irq()/request_threaded_irq() so all four IRQs
are freed before teardown on probe error and remove, and call
pullup(udc, 0) + flush_work(&udc->pullup_job) after freeing all IRQs.

Fixes: 408b56ca5c8e ("usb: gadget: udc: lpc32xx: simplify probe")
Fixes: 24a28e428351 ("USB: gadget driver for LPC32xx")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Switch to non-devm request_irq()/request_threaded_irq() and free_irq()
  instead of devm_request_*irq() + manual devm_free_irq().
- Drain pullup_job with pullup(udc, 0) + flush_work() after freeing all
  four IRQs (including IRQ_USB_LP) on probe error.
- Update Fixes tags and mention lpc32xx_usb_lp_irq() in commit message.

 drivers/usb/gadget/udc/lpc32xx_udc.c | 42 +++++++++++++++++++---------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
index f692ee46f828..cb8e19bb2c4c 100644
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -3105,38 +3105,38 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 
 	/* Request IRQs - low and high priority USB device IRQs are routed to
 	 * the same handler, while the DMA interrupt is routed elsewhere */
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_LP],
-				  lpc32xx_usb_lp_irq, 0, "udc_lp", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_LP],
+			     lpc32xx_usb_lp_irq, 0, "udc_lp", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "LP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_LP]);
 		goto err_destroy_pool;
 	}
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_HP],
-				  lpc32xx_usb_hp_irq, 0, "udc_hp", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_HP],
+			     lpc32xx_usb_hp_irq, 0, "udc_hp", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "HP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_HP]);
-		goto err_destroy_pool;
+		goto err_free_lp_irq;
 	}
 
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA],
-				  lpc32xx_usb_devdma_irq, 0, "udc_dma", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_DEVDMA],
+			     lpc32xx_usb_devdma_irq, 0, "udc_dma", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "DEV request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_DEVDMA]);
-		goto err_destroy_pool;
+		goto err_free_hp_irq;
 	}
 
 	/* The transceiver interrupt is used for VBUS detection and will
 	   kick off the VBUS handler function */
-	retval = devm_request_threaded_irq(dev, udc->udp_irq[IRQ_USB_ATX], NULL,
-					   lpc32xx_usb_vbus_irq, IRQF_ONESHOT,
-					   "udc_otg", udc);
+	retval = request_threaded_irq(udc->udp_irq[IRQ_USB_ATX], NULL,
+				      lpc32xx_usb_vbus_irq, IRQF_ONESHOT,
+				      "udc_otg", udc);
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
@@ -3157,6 +3157,16 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 
+err_free_atx_irq:
+	free_irq(udc->udp_irq[IRQ_USB_ATX], udc);
+err_free_dma_irq:
+	free_irq(udc->udp_irq[IRQ_USB_DEVDMA], udc);
+err_free_hp_irq:
+	free_irq(udc->udp_irq[IRQ_USB_HP], udc);
+err_free_lp_irq:
+	free_irq(udc->udp_irq[IRQ_USB_LP], udc);
+	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 err_destroy_pool:
 	dma_pool_destroy(udc->dd_cache);
 err_free_dma:
@@ -3183,9 +3193,15 @@ static void lpc32xx_udc_remove(struct platform_device *pdev)
 		return;
 	}
 
+	free_irq(udc->udp_irq[IRQ_USB_ATX], udc);
+	free_irq(udc->udp_irq[IRQ_USB_DEVDMA], udc);
+	free_irq(udc->udp_irq[IRQ_USB_HP], udc);
+	free_irq(udc->udp_irq[IRQ_USB_LP], udc);
+
 	udc_clk_set(udc, 1);
 	udc_disable(udc);
 	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 
 	device_init_wakeup(&pdev->dev, 0);
 	remove_debug_file(udc);
-- 
2.25.1


