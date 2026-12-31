Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7436D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YFbUKzk6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etwjBVDF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CUlaoVXAUYquNvZop7c24v7qxJK/djyEVK190oyhXIM=; b=YFbUKzk6uvVAwPjvv5qjiFIEDt
	cYc4D2sQIAJpYsyZ1Bw22Z2sCN00/HNocrx5ydFiSxH+qOVNUW3XeOpkOjT21zof9YYksSVHtjdgZ
	2MB/qKeAIIbESrgMVhkL6QjSMaiWSnAz3PhhC72ioVh/es89P4NMGYpHIcR3WrOc7BisKZIFSBvbX
	AAijWKEXki71oH3ToE5BpAzoa8qKI2/CkSPixPtpf1i1GxgbX6iSXwgPzp8xnn5EBjctKu8tLdsXb
	azYumeC8lS/K5PRDSF5nmJv7eW81zFFvEWNGfox0t6eTz6FOL3ZYMeCVXtGhvpET21x7kkggo9lbk
	ikMaxS+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj96b-00000006vpy-3yyF;
	Thu, 31 Dec 2026 05:53:41 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj96Y-00000006voN-45yQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:53:40 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-386bd881d39so12930291eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696418; x=1799301218; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CUlaoVXAUYquNvZop7c24v7qxJK/djyEVK190oyhXIM=;
        b=etwjBVDFqJtZzWkRQjm6+SqYAVTBaG6rrnyJO7l4d7Bkn1hYH64MqBT342+FLqgtdz
         ZgHnhLcRLwLsIEOiTHIQNLGA0OeaRkruCQPruWio6Oqoo2aSlRMNX5r5JZ+DA7rPj4Lu
         I+O/THCSE4cr88gUF1i9xUsKb6l5pEdLnwOGovhcwvlfSQZvth5H2tkuTlltxPqFySyj
         bLSdwSPK1mG/SIHs93vb2ol2E5KYlSpm4XIoroQQ14TmNejcX4a+MeL4/5xsck3HtRcN
         F06oQNO+gNfOJV7Yn4Y5A1SaA8RfdE5sp9gAvCPT0ltHXixyiGierMzBeip8OGnvswRA
         zdkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696418; x=1799301218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CUlaoVXAUYquNvZop7c24v7qxJK/djyEVK190oyhXIM=;
        b=WXH8pSPNoRdzgXHpTOjX/hU+skvd3ywva6GvEqgHtxnkRimFJi2BaujL9OblERMqcE
         92cL/iu6voRmHhdsMHj1bfy/Bues7Iipu5mNmb+YcmKdTocYNGBRx4bcB2nVowCfRFEH
         TI+PEgn+hJonJk1ByV9i0Y6lQVk8j7Fyg1KgZzBZllS3s6mTvyZuk9LZbk2vvphdGHrZ
         h4FtYpA3sHfsOispHIijSHQiirK5yGl6WXhLBY7yoyGYiAyhqE7T9OcZO7OSukVFm3F+
         CGurWy46qfpM89llgX/gnY7h02vAhpRl02YjPYbA4l45E+It1j7vybA0UzNzq6NpyrMH
         qSQg==
X-Forwarded-Encrypted: i=1; AL+hErEfp82ghrkpL5zCWLVGLJiIib7aLbwMm7d3qnQvv8I0ChqkE8d7HiOTi2RGwnjFEYzMv+7IQD8heSfMemgGZ2G/@lists.infradead.org
X-Gm-Message-State: AB4q+uEoczU8bNnzKsJ9r8NDhZu4Ah5Q+UqxC3hheYcWpxhqxUhfKaWW
	1myVgWaIVUTUeZ+NEANNtwUVL56xXQTDjUa6RJqifVJSE94o/3K1oJ8S
X-Gm-Gg: AZFdTZf+wfEjfTEJ3ddcrksjfkuf2+7HPj75KbduqfsLuuoOCSaGsl+J4gB4k6iwPS/
	a0wYiQRLgQDqBEjye65PPkSH8kZmH4bBCg9VxCvfTqmY7ngUuda4KDNKuNPLOJvR+99v3P0iiPN
	XlsbR5xdmhJdI44Iqon3hOzhk9t7fqoaTt67hGrNdudcnsbTDzgy0387pxP/dza7kiJpUA36A9S
	1DQEMSRA29x0U4YjUkMGzc+dFyHr680/LwPdDuYKgXfe84RSUkeolh64kKjcWl+Kb7kJ/4Ej1I3
	n3nUmzsG/pfgGPjNA2Yc/TjFPiuc31rQih0Us1Tjyt3WfEVSHxUlTTwAeT5EAgf2c68OpWHgxWx
	CxtkxM6NuAwUMmO/Sigt/eGaSY5TCiNjKOGRha8XRvv3Hyece5+UbJlbUdhfdRddDRde4imCfIN
	NtLx93NjUF5eK6cDK4iGai0mY7dpYZqxa+NEd3CiD8vcLOk9sBflFyM6DrGKXFKh0NBy0C1BlR1
	BX+LAM3XHIZw2F0dgdb4FVHsWe4xbDFFSMtIvIb7lktrpw4vSacU2SgjNR1Y+4RCydxaj6lqhHx
	r9gOAN67lDTupS+vVaR/uy35MSaccKRylRI=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr44388594eec.32.1798696417945;
        Wed, 30 Dec 2026 21:53:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm60034802eec.26.2026.12.30.21.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 13:53:30 +0800
Message-ID: <20261231055330.2177840-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215339_027909_BD0FC85D 
X-CRM114-Status: GOOD (  20.25  )
X-Spam-Score: -2.1 (--)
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

ast_vhub_remove() calls clk_disable_unprepare() and
reset_control_assert() while holding spin_lock_irqsave(&vhub->lock,
flags). Because clk_unprepare() acquires prepare_lock and may sleep,
this triggers a sleeping-in-atomic-context bug on unbind or probe error
rollback.

ast_vhub_remove() also removes port devices (freeing d->epns), disables
the clock, asserts reset, and frees vhub->ep0_bufs without freeing or
synchronizing the devm-managed ast_vhub_irq() handler. ast_vhub_irq()
checks vhub->ep0_bufs outside vhub->lock and vhub->ep0_bufs is cleared
only after dma_free_coherent(), so an in-flight interrupt can run on
clock-gated or reset hardware and race with buffer teardown.

In addition, ast_vhub_probe() jumps to ast_vhub_remove() when
devm_clk_get(), clk_prepare_enable(),
devm_reset_control_get_optional_shared(), or reset_control_deassert()
fails, accessing vHub MMIO registers while the controller is still
clock-gated or held in reset and passing unacquired or unbalanced clock
and reset handles into ast_vhub_remove().

Handle early clock, reset, IRQ, and EP0 DMA setup failures directly in
ast_vhub_probe() without calling ast_vhub_remove(), switch to plain
request_irq() and free_irq(), mask and acknowledge interrupts and free
the IRQ before removing port devices and draining wake_work, and move
clk_disable_unprepare() and reset_control_assert() outside vhub->lock.

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: 7ecca2a4080c ("usb/gadget: Add driver for Aspeed SoC virtual hub")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Handle early clock, reset, IRQ, and EP0 DMA setup failures directly
  in ast_vhub_probe() without calling ast_vhub_remove(), avoiding
  unclocked/in-reset MMIO writes, unbalanced or ERR_PTR clock/reset
  cleanup, and ast_vhub_del_dev() calls on uninitialized ports.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq() since every subsequent exit path frees the
  IRQ explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230175210.1827302-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_USB_ASPEED_VHUB=y/m, make W=1, 0 warnings). Reproduced both
  the sleeping-in-atomic-context bug in ast_vhub_remove() and KASAN
  use-after-free in __ast_vhub_simple_reply(), and verified 10/10 clean
  iterations with v2 in QEMU with a DT-overlay harness; not tested on
  physical hardware.

 drivers/usb/gadget/udc/aspeed-vhub/core.c | 52 +++++++++++++----------
 1 file changed, 30 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadget/udc/aspeed-vhub/core.c
index c8a6989..32f13ee 100644
--- a/drivers/usb/gadget/udc/aspeed-vhub/core.c
+++ b/drivers/usb/gadget/udc/aspeed-vhub/core.c
@@ -263,6 +263,15 @@ static void ast_vhub_remove(struct platform_device *pdev)
 	if (!vhub || !vhub->regs)
 		return;
 
+	/* Mask & ack all interrupts before tearing down devices and clocks */
+	spin_lock_irqsave(&vhub->lock, flags);
+	writel(0, vhub->regs + AST_VHUB_IER);
+	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
+	spin_unlock_irqrestore(&vhub->lock, flags);
+
+	if (vhub->irq > 0)
+		free_irq(vhub->irq, vhub);
+
 	/* Remove devices */
 	for (i = 0; i < vhub->max_ports; i++)
 		ast_vhub_del_dev(&vhub->ports[i].dev);
@@ -270,24 +279,18 @@ static void ast_vhub_remove(struct platform_device *pdev)
 	/* Final drain; the worker takes vhub->lock, so stay outside of it */
 	cancel_work_sync(&vhub->wake_work);
 
-	spin_lock_irqsave(&vhub->lock, flags);
-
-	/* Mask & ack all interrupts  */
-	writel(0, vhub->regs + AST_VHUB_IER);
-	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
-
 	/* Pull device, leave PHY enabled */
+	spin_lock_irqsave(&vhub->lock, flags);
 	writel(VHUB_CTRL_PHY_CLK |
 	       VHUB_CTRL_PHY_RESET_DIS,
 	       vhub->regs + AST_VHUB_CTRL);
+	spin_unlock_irqrestore(&vhub->lock, flags);
 
 	if (vhub->clk)
 		clk_disable_unprepare(vhub->clk);
 
 	reset_control_assert(vhub->rst);
 
-	spin_unlock_irqrestore(&vhub->lock, flags);
-
 	if (vhub->ep0_bufs)
 		dma_free_coherent(&pdev->dev,
 				  AST_VHUB_EP0_MAX_PACKET *
@@ -345,25 +348,24 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, vhub);
 
 	vhub->clk = devm_clk_get(&pdev->dev, NULL);
-	if (IS_ERR(vhub->clk)) {
-		rc = PTR_ERR(vhub->clk);
-		goto err;
-	}
+	if (IS_ERR(vhub->clk))
+		return PTR_ERR(vhub->clk);
+
 	rc = clk_prepare_enable(vhub->clk);
 	if (rc) {
 		dev_err(&pdev->dev, "Error couldn't enable clock (%d)\n", rc);
-		goto err;
+		return rc;
 	}
 
 	vhub->rst = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
 	if (IS_ERR(vhub->rst)) {
 		rc = PTR_ERR(vhub->rst);
-		goto err;
+		goto err_clk;
 	}
 
 	rc = reset_control_deassert(vhub->rst);
 	if (rc)
-		goto err;
+		goto err_clk;
 
 	/* Check if we need to limit the HW to USB1 */
 	max_speed = usb_get_maximum_speed(&pdev->dev);
@@ -378,18 +380,17 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	vhub->irq = platform_get_irq(pdev, 0);
 	if (vhub->irq < 0) {
 		rc = vhub->irq;
-		goto err;
+		goto err_rst;
 	}
-	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
-			      KBUILD_MODNAME, vhub);
+	rc = request_irq(vhub->irq, ast_vhub_irq, 0, KBUILD_MODNAME, vhub);
 	if (rc)
-		goto err;
+		goto err_rst;
 
 	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
 	if (dma_mask_ptr) {
 		rc = dma_coerce_mask_and_coherent(&pdev->dev, *dma_mask_ptr);
 		if (rc)
-			goto err;
+			goto err_irq;
 	}
 	/*
 	 * Allocate DMA buffers for all EP0s in one chunk,
@@ -402,7 +403,7 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	if (!vhub->ep0_bufs) {
 		dev_err(&pdev->dev, "Failed to allocate EP0 DMA buffers\n");
 		rc = -ENOMEM;
-		goto err;
+		goto err_irq;
 	}
 	UDCVDBG(vhub, "EP0 DMA buffers @%p (DMA 0x%08x)\n",
 		vhub->ep0_bufs, (u32)vhub->ep0_bufs_dma);
@@ -428,9 +429,16 @@ static int ast_vhub_probe(struct platform_device *pdev)
 		 vhub->force_usb1 ? 1 : 2);
 
 	return 0;
- err:
+err:
 	ast_vhub_remove(pdev);
 	return rc;
+err_irq:
+	free_irq(vhub->irq, vhub);
+err_rst:
+	reset_control_assert(vhub->rst);
+err_clk:
+	clk_disable_unprepare(vhub->clk);
+	return rc;
 }
 
 static const u64 dma_mask_32 =	DMA_BIT_MASK(32);
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


