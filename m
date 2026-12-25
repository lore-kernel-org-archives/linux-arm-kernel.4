Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC43D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 07:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=38UpnjsH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PW08fhE0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=giQkJAoILGWVg4mFAg61tJEZK21SVb53Qeq4LapG6Wc=; b=38UpnjsHGocgAvZuRgkIUDknye
	FB69Nw+bai+kCuMOmPb25bYmY1ZKa2j66ttp1WoZG/CSrV9ZwIGuF2Oe8OGaMMb4sjs85K4by29kE
	brKQkk2c1dzxLz5w40eKuNfMlqWXz8MQjUokGZw5al++bxOnPVX7C6qCtqwjd9KytsMvAazOwPRcx
	H/GnJwFajIQzLZ/XfBa2w38oTn7i1GR9o+JCzpuXczufe6M899QYv0+pFDKYYUwGTW7qtrWnFMG0I
	oIZuqGcplQtUxWAzTRwBSqIJHMFjkFWRCCZiljYglK23bb0suSJ0Mg4fxlxR/lVy+MnN0nO32Fucg
	DZCk+XvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgzam-0000000G5i5-2ui2;
	Fri, 25 Dec 2026 07:19:56 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgzak-0000000G5hl-20ED
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 07:19:55 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso2135496a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183193; x=1798787993; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=giQkJAoILGWVg4mFAg61tJEZK21SVb53Qeq4LapG6Wc=;
        b=PW08fhE0n8OnuHDMSWQsRiEg/ND5+B4vAYPczUyxsWx4rfaS/e66ksYAP/7wE53mKs
         Bh5XHntzqzm74/iPhK4FvEQyC4la+qxv7Wpw0J8rRql2mHhiaM+uD6TmDIeo/3ZkSipN
         E02NdOrz3Frf5io2Hs/Nr5sj6AiGQC+fv3U3GJZTzP0SDJI6nELvHXM/w5zbh+P/Hjd/
         behw6OAQoTqs6QbQScWmVRuoZrUzWBCS1OSwWA/o5k0TS9Q9wIbJ2RrDQmACk5OidPuj
         Ip6UHRHNuhfCzgxscyX7z2J486MvnKVEQLqYgG7zXOH8xJrOQFblr7r0JrJD4rf2n2he
         A89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183193; x=1798787993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giQkJAoILGWVg4mFAg61tJEZK21SVb53Qeq4LapG6Wc=;
        b=E+/gNI5oHzMfXzVpKngLGjunyLt3nnqpwRtFuPNK4CfQXwu5l80KBSIDgGgSp7JEo0
         LzOOvoG7ny9dpU2H1mB8knfXDYONuUpjj0LkGnKE3dqeC+b+0WTO3rIPZPJqp5QP/Ez+
         fc1dtj0C+6OpNjIAYkwifIoO8lncDy9BgYXs+TMejKsWIwD1AtT7gMf0A5BKPZJpCtwP
         hKOzG/2w23pWeeapseCJZe3Uba9Jv15N/1erSGzpBHUeyEP+IN17p+Dy/oLu9+HN6Q+8
         /KDoVUKvxYDB0hh/QRk1jckp1WxKd68m7Bpl7GleXknPE2HrOCr9HnuiEqe2GIbFm/ZO
         eeHQ==
X-Forwarded-Encrypted: i=1; AL+hErGw/6ciK3xFNgy5y24e27JgUD8pB9bmS8eS6V3JFKaKtTblrqLReAfLDUlzhWvDfhPbO1UAMgNK+RvE0J/P/FRM@lists.infradead.org
X-Gm-Message-State: AB4q+uHszq7Ihd1PRX47RnVXzZMa7YopYKgYQcbzAG43ATYtbHUubTXC
	x/5jKoXLTZGPt2jqHKYX9ljICH3GkoIn2AIOa5d9iJi7pDdNfc1SCS//
X-Gm-Gg: AZFdTZe/Tt343Gk2K3RJCOEGpVO6RQazD93YBUE2wznfG4dTtj2zf6htQ8BwhAH6k9c
	qPV/TDyCIyok6WLPrBEojTMu4Rpyn9QAQB5cuM2ZY1nngkRID8u4qIU1gexTv0ount9WYukAmK8
	Sam8wdlYFrtBxvUowIQy90aw9I2pGanjIRVX4d3xkpsUG5gIBLvwgVo4guktrd70P6rD9NxbYrL
	Icxfv2oC87/MYTAj4iK9NaXjdJWuJov4c2lNOLJCgVTW97syt8uDL8seLTLmiBr3l3IKEhsNgSS
	/hclEt5rzSi73EbrYFVt9w+vvYUoDoYrI/UYLEcKLeRZN53CYPZTMtHLanFdC+zxMqs07E97oFF
	TxncXA4ldX9SbVQeHZW/TLJwilH8JS4s9PGPsEcA7NcfIhkPYv/jpPT8/Bfytd3hDYuFZi2/8lo
	VxqA5rh0SXhqlbfdOLHugPKI5qKv/UEW8rs2tRFxyBwdUovcmGG27rm8Reiz8Ui0NN6BKIiE3cP
	3S3C7+R/czV4cj93jF8vBBukv+mx8S3Yx6lIlaHz1lIThMZG6vWjQt+66FQK7hqd5QYfxiIMr3G
	JEKcv922fEGKxyuH2s0gCyO6tMQDVJIjUUepQKFfjYlhf01L4/nYzzPwPnqCNW1fnRs1Z3cdhFE
	4ttEEplM=
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr1955707a91.30.1798183193132;
        Thu, 24 Dec 2026 23:19:53 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm32481794a91.3.2026.12.24.23.19.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:19:52 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: vz@mleia.com,
	piotr.wojtaszczyk@timesys.com
Cc: linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] usb: gadget: lpc32xx_udc: Disable interrupts in lpc32xx_stop()
Date: Fri, 25 Dec 2026 15:19:51 +0800
Message-ID: <20261225071951.34237-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_231954_520935_AB4CC489 
X-CRM114-Status: GOOD (  10.67  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lpc32xx_stop() runs in process context and takes udc->lock with interrupts
enabled, while the LP, HP, and DMA hard-IRQ handlers take the same lock.
This creates an IRQ-unsafe lock context. On an SMP build, an interrupt
delivered to a CPU holding udc->lock in lpc32xx_stop() spins forever.

Take udc->lock with spin_lock_irqsave() in both critical sections and
release it with spin_unlock_irqrestore(), matching the other
process-context users of udc->lock in the driver.

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: 24a28e428351 ("USB: gadget driver for LPC32xx")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/usb/gadget/udc/lpc32xx_udc.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -2910,6 +2910,7 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
 static int lpc32xx_stop(struct usb_gadget *gadget)
 {
 	struct lpc32xx_udc *udc = to_udc(gadget);
+	unsigned long flags;
 
 	i2c_smbus_write_byte_data(udc->isp1301_i2c_client,
 		ISP1301_I2C_INTERRUPT_FALLING | ISP1301_I2C_REG_CLEAR_ADDR, ~0);
@@ -2919,6 +2920,6 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
 	if (udc->clocked) {
-		spin_lock(&udc->lock);
+		spin_lock_irqsave(&udc->lock, flags);
 		stop_activity(udc);
-		spin_unlock(&udc->lock);
+		spin_unlock_irqrestore(&udc->lock, flags);
 
 		/*
@@ -2929,9 +2930,9 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
 		if (atomic_read(&udc->enabled_ep_cnt))
 			wait_event_interruptible(udc->ep_disable_wait_queue,
 				(atomic_read(&udc->enabled_ep_cnt) == 0));
 
-		spin_lock(&udc->lock);
+		spin_lock_irqsave(&udc->lock, flags);
 		udc_clk_set(udc, 0);
-		spin_unlock(&udc->lock);
+		spin_unlock_irqrestore(&udc->lock, flags);
 	}
 
-- 
2.46.0


