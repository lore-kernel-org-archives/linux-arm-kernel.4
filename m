Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17894606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 04:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CVAehW7v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D09HJ5kx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q+Ud4RUQ8yjIYWhuM9DRm87/JK7JlsBYuM8pNHlTiWI=; b=CVAehW7vkVImToYcp7sWcz5SmT
	xG/jBL4Wb7iZX8Hwc7hlBwQXPNiMrnqJFna+YDIT/pAmAbh6Q2FUsPp94nYcWYZIcjfr6JahStBBW
	N+f+ZEDNhKmvnvKngP07Q8hup8zN1+T88ouR5Az1UQJILc+GfV3+owcfj0BjZ51FsxT4ZeT+pwgXX
	aZTiM24JwOjOc5h1wn0DI9EcUJeYFbf/Kj6kpLrzEw8kz9CqG3q52yPVK1H1NI6DFxXIuynvJTrED
	zc+Ydncw1rul8sEbbWwZdB45hcgAz4GskPT5rYbMogYfeqp3Zw0+5LQqg+q3ywlIsiQXvJs70nij9
	VA5CzyRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiljB-000000053dm-3Aeg;
	Wed, 30 Dec 2026 04:55:57 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilj8-000000053dO-1Bse
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 04:55:55 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2722866a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 20:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798606553; x=1799211353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+Ud4RUQ8yjIYWhuM9DRm87/JK7JlsBYuM8pNHlTiWI=;
        b=D09HJ5kxad0+79Yus1YLhnPx9lrRpsQbhsDm0bZYjOlQH1T50bX/9kpksoZRdRyFpy
         0Dy9FeFG28KYyz0hq8pc3bmV5A5GzqQ6ygmG1EUrJFaa+nQAeZeCMgMRODowrqQQVAQw
         1Fo4KZi/P0bwZZxJEb/NggoVQtnwDtSWRJ7yD0bOfMF8wqwMWSborCcyWvy2BU+2m1xa
         yxDlOV0Wzx88HylA3q78xXqNlw1CPk4D+RQO5i94+Gh5d6s1yRpDGw9onCB4oCu4XWJ3
         CS6J0NSIP6kOKAQbZnn6xRtzO6WYu+dSOTW7+FTVuBAQBgUY14W4nLgzUQNvXpEDF8PI
         sy9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606553; x=1799211353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+Ud4RUQ8yjIYWhuM9DRm87/JK7JlsBYuM8pNHlTiWI=;
        b=Oz66Wnenudsml5o9yYhOInQ8xjVMWNO4RJEp1i6zEwyo75Tl9tpc4jiI602HJ4pyyD
         bXERnDOWkKUmSBBonRiXGbMtUnAVPkACmcWCnbVa3XzpfePQZNmSkgEH8Utd0ELHtltg
         M1DannEhlAWJzW78MhID5yOEjolIW3mnI/cTPiE8nyX+lkSiI2OVmbOOCeTUZMlYhqz0
         HEB4xvqerxnOW96XeV3U8wnNPNcOuX55hdn1Xu24O6spQ8/ZyGcwMb8NOyr+MnOGhv75
         0yqOvy4DX8Su/zj7csjW/rmMiD1eFnz0kRW8S4BWK+5dnYxq94aoTfeucdN/YvGR9/Nb
         Y1wA==
X-Gm-Message-State: AB4q+uH0uE7q4qTVBDpN6bob1rqdnoD15LJWh2IC9qBrYtI3Z7YD7w/P
	TF69d8hbztzcNpbjSKQlqP9UIYmJ3LHWJZcNZ16aGx9sQh+yCK5dRUEkRlVFfMr0MM8=
X-Gm-Gg: AZFdTZcKvtljSKzZ9fK/p/O0UmTh2p1+7IUNbeF4lqvzlq9QeVwJTG1nTpOletYHiqy
	+eUaxBUaFN/XEds0QOgtAl8o1uSWBmQVaOSiooUw7TYIUJE6Ft3BL4d9hf2vi9xFjxDW/XLZN4j
	23KxXYp37zsiRrWwEMokn6WRRehFncfxy1xXra+YN/qoKMyoViGbkbFn1cggi7ywBDDQ02fRypz
	VizRtkRZUyiTpRWS/PNEAfN8g5U76u62c+kHv4473fOlGnk0KIJDBCzKhnXSksYahoxMHC1wd8j
	1DEh5cNYSSYQup6ELhJNgg9lEzRoLL4KkFbLCH+ZlD33YMjl57DhqbSlQ95tEaILBJfGPqWARMm
	TUwbjWiU3FddewSE5T/FiKBoKFolrmxCgMx9JzHgXzsQDFyBb1BIM8KUU0bwHmtv1IUMkA70inK
	MDFdVP0XQvqOlHP/gY//CrvDt5iQGbbIP4XuTGRtfLfrjM0VZj4rSNSSuNKJBDcXQnLbFrkvIvf
	zjuFMxnxhIm6mzp2TmDZ2KEBCHmPtPtKe7b/t2dBd73xbgqTJmPrJZZU8CNpbyXxC1tyWTqIMQK
	TQ1dRvYVYSRlynu9FbktCg6JC2teGBaf0/utF4QYTh0noiBh9tI/8rgSvQ5yXyF42FE3llWLiBd
	E
X-Received: by 2002:a17:90b:4a50:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3bbbb7c28d2mr20908855a91.49.1798606552993;
        Tue, 29 Dec 2026 20:55:52 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm29612425a91.1.2026.12.29.20.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:55:52 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Cc: linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: arm-dma350: Look up the descriptor under vc.lock in d350_irq
Date: Wed, 30 Dec 2026 12:55:48 +0800
Message-Id: <20261230045548.449338-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_205554_374759_8741A756 
X-CRM114-Status: GOOD (  13.76  )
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

d350_irq() takes the address of dch->desc->vd before it takes vc.lock,
while d350_terminate_all() moves the descriptor to desc_terminated and
clears dch->desc under the lock:

  CPU0						CPU1
  d350_irq()                d350_terminate_all()
  vd = &dch->desc->vd
							spin_lock_irqsave(&dch->vc.lock, flags);
							vchan_terminate_vdesc(&dch->desc->vd)
							 -> first list_add of the descriptor
							dch->desc = NULL
							spin_unlock_irqrestore(&dch->vc.lock, flags);
  spin_lock(&dch->vc.lock)
  vchan_cookie_complete(vd)
	-> second list_add of the descriptor

Take the lock first. If there is no descriptor any more, only clear the
status.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/arm-dma350.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -470,13 +470,21 @@ static irqreturn_t d350_irq(int irq, void *data)
 {
 	struct d350_chan *dch = data;
 	struct device *dev = dch->vc.chan.device->dev;
-	struct virt_dma_desc *vd = &dch->desc->vd;
+	struct virt_dma_desc *vd;
 	u32 ch_status;

 	ch_status = readl(dch->base + CH_STATUS);
 	if (!ch_status)
 		return IRQ_NONE;

+	spin_lock(&dch->vc.lock);
+	if (!dch->desc) {	/* d350_terminate_all() was faster */
+		writel_relaxed(ch_status, dch->base + CH_STATUS);
+		spin_unlock(&dch->vc.lock);
+		return IRQ_HANDLED;
+	}
+
+	vd = &dch->desc->vd;
 	if (ch_status & CH_STAT_INTR_ERR) {
 		u32 errinfo = readl_relaxed(dch->base + CH_ERRINFO);

@@ -493,7 +501,6 @@ static irqreturn_t d350_irq(int irq, void *data)
 	}
 	writel_relaxed(ch_status, dch->base + CH_STATUS);

-	spin_lock(&dch->vc.lock);
 	vchan_cookie_complete(vd);
 	if (ch_status & CH_STAT_INTR_DONE) {
 		dch->status = DMA_COMPLETE;
--
2.46.0

