Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1A6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 17:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z8T/ZStv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lrg3C7d8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=; b=Z8T/ZStvti2wIHnr5YTGDQW4Gy
	lt8IHWUj1eaILYRrfNqDoy/PVv0zJi2sYfcR9bLT6Sz/55Bjb8ERji41LRmissJOu5oOtdx7XaAgb
	OPY7fkpsOUxAY0B7jiduKZELi6WRamv4tHRlSDy2fSUQypl3rMgL3BxHmJktDGPLMteU4WS4zKU15
	c9hRoB3VCetg8c3btvM+2+utsdOLYvStlGEvz+8MvVqO1VAwKm4JQjNUG0VfW5GXwDC5zwve18dZ2
	4UPrxtlP1n7h7SF2V5jv2ubMmd0iiWChFKJGh7jF4S0zRHjqEk2+Se4QX6pfWnvGbujT5Lq4kKODw
	qz8ntESg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixqa-00000006AI7-0mTg;
	Wed, 30 Dec 2026 17:52:24 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixqU-00000006AHX-1p0w
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 17:52:22 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso2984522a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 09:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653137; x=1799257937; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
        b=Lrg3C7d8Pk1/M5w1o+ZyGfee4SOJhamajj3QvQL4N7O+a2N+5O1GADbsaFERYIU2yf
         f8Tx6mCU9f57piReTcalQUOfXpBcMS/AQahxEDFaqTJhIN0iBDps3/vc3pf3FZFTTsHJ
         /LUre9tsERg/Fl+whopSJnmijsEvCFOte/PbFByl24LtbyhqTQZZfabBigIoKkuHLl2u
         I2LHCHeWjKswLt5Ohyh1eY+KtbIBEZ3CzdG4Mh2WaeUYRWreTDrSlda56STKsZ/RUplW
         xnqJPV8DHvf0reADFQKeHr+YFw1Yd22ztmQn30oPI0dl+bBbTZZLKPfJ/p6Gx+QxZDu8
         k8Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653137; x=1799257937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
        b=sXpznyqFurXi+Hi4Q42CiKlz1dg0MCoYk5LCPO6qVkK/LHtj7DS37+IcdAdXJ8NGmg
         m2PgLUNoCLO+Nj4575xsHRMYCbVJRhEd8uOZijBmM14o6bRc8p+VU+A8Oroh8WovzcvE
         v+gze56+p6GFHIx6LHhUMDci+thCz5XAu/WyU4xCLpmgfXxKS9+C9eZMf4GuenWFvG4f
         Z7Y59ldpjbkb97cY2f7l5bMLQtK6Ow7MQ2L4qqd6aXjgVCuIGfBV8tU1hZmfQd4/foTi
         RUKpC4vBBvQ5HBQh+GW+a1QHpgV5cB9Wrx2wW4c42VSLZC6G9tyPIAbN5ScYzEjQOUvK
         iJTw==
X-Forwarded-Encrypted: i=1; AL+hErF8AIwT+fCvs+iAMK5uLO0JBUB3y5SgY9PWglIsLclnRYv3B+YAHpOI68egG60YZFVm/Z/h5JQWMKq78RsjK+J7@lists.infradead.org
X-Gm-Message-State: AB4q+uEJaH1S6o0ADBKNVZ80pSLRAxzdwuV0o6jLNtjbD1qtavSqOyyB
	aw6Y+ElbxBVveKylhjDqfQ/9xu9cR8q5UdbpzkF4ItmjINSeFh0MqCGK
X-Gm-Gg: AZFdTZelY3CW7VnCSx5kdbZijBV8T+s0+LZukdzP9AZdjA66g/TdRo7b5Ow3qaYSeEv
	LjxoEsVqN2zsoi7XBBGpHwM8zlssYEtVHMZ4AbbMyMvn+aEiJJvEjkHBlehWqt56NXyYnA6lGPy
	KUhpgdvGSsnTMCvdRy5aLCvnRBVQrwQujh+bWKt4PGeiiEuNrrQOz5uovfD7ERC2OlKQXDhUOT9
	txjyYbzDWnmiJ/GJv1/kriZhNY7JlOdvc8TNoQ62MQr79QaaVNrSkek9tlzfhlP5V/2/VZumNFK
	w48fbPgZpBUWR0Kg0XKb2V0LzaBttZ/vDVDnR2iWaa+QkzhAEc0Ls3Sg3o6X7rdv7FAXGOnMKSz
	kuDhx6J7ZUfmbdCv82ab2OiSUPypxp3CCpOdlv/uv+B9f08TTzY+zSnGQUAWErzgC0VcygGX6g/
	CZOr3ciZJbIFCoRnTWiEtUQM9kLWxJOFA/tHBbSAv1qcuZqzU5BtvU0H9QwRf46CG7h9qkNItzJ
	CzSmvVx0mqaLCrAIvfQGyCUP9qNsNxzJsYcHHCzNyEz5GW77XOHc9ZNeg5bR0mic3HF8vnOC3MF
	zp3H+3EM+eonQzSF/UnX2FjsyCz/Y/FQwGzq7fHEfcBkJbeb8R6GZCKc
X-Received: by 2002:a17:90b:4407:b0:3bb:73bb:766b with SMTP id 98e67ed59e1d1-3bbbb7ca330mr20657840a91.65.1798653137266;
        Wed, 30 Dec 2026 09:52:17 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm55274422a91.17.2026.12.30.09.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:52:16 -0800 (PST)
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
Subject: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 01:52:10 +0800
Message-ID: <20261230175210.1827302-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_095218_497201_058DEE8B 
X-CRM114-Status: GOOD (  15.23  )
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

Mask and acknowledge interrupts and free the devm-managed IRQ (storing
vhub->irq only after devm_request_irq() succeeds so earlier probe
failures stay balanced) before removing port devices and draining
wake_work, and move clk_disable_unprepare() and reset_control_assert()
outside vhub->lock.

Fixes: 7ecca2a4080c ("usb/gadget: Add driver for Aspeed SoC virtual hub")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_USB_ASPEED_VHUB=y/m, make W=1, 0 warnings). Reproduced both
  the sleeping-in-atomic-context bug in ast_vhub_remove() and KASAN
  use-after-free in __ast_vhub_simple_reply(), and verified 10/10 clean
  iterations post-fix in QEMU with a DT-overlay harness; not tested on
  physical hardware.

 drivers/usb/gadget/udc/aspeed-vhub/core.c | 28 +++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadget/udc/aspeed-vhub/core.c
index c8a6989..46ff985 100644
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
+		devm_free_irq(&pdev->dev, vhub->irq, vhub);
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
@@ -375,15 +378,16 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
 
 	/* Find interrupt and install handler */
-	vhub->irq = platform_get_irq(pdev, 0);
-	if (vhub->irq < 0) {
-		rc = vhub->irq;
+	i = platform_get_irq(pdev, 0);
+	if (i < 0) {
+		rc = i;
 		goto err;
 	}
-	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
+	rc = devm_request_irq(&pdev->dev, i, ast_vhub_irq, 0,
 			      KBUILD_MODNAME, vhub);
 	if (rc)
 		goto err;
+	vhub->irq = i;
 
 	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
 	if (dma_mask_ptr) {
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


