Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120EF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KmqwgRU1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6K8xz2S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=; b=KmqwgRU1rFukWc
	m4WcWjBvXC5Qwwnpg5Hk84TgyTNkvir/4WePoHQ1aArQ1S8RFE4UlyBYlGmDGfXL1Yt47sFAyd/RU
	VNlYI0+AWwM3dB+KOHBTgciHGnKnMMS+QcBKVG63RWWKjGuBpe++1bkeUSxkCwO9QfxQm11q9/9Fk
	5pXtrdfwtze34GPej1VMN6yOGra81fJIFFFyc7hF5fuX/5waLnykqBUR3IKWhzakyDo60rNvviFfP
	9jxOpvACB2gx7vRcdM2rWs1/mZ/+YbRg5UD+MyidZpNYxqMEH+UYPmfYG9kqqUKeOjxQ8tbHtbVvJ
	YkTPjTz1yIMYCGlmN55g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hZ-00000005XUB-49N3;
	Sun, 20 Dec 2026 01:27:06 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hQ-00000005XPo-2Xlr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:26:58 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-86579a5c818so1898723a34.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730015; x=1798334815; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=q6K8xz2SBrYkfZiwjTPz+IftAGpAqXvSmmnvvkwe5qkpm0RnNx4+wbK4DsoqlobsH3
         E5dclBCoLXgMQHXTgy+AyYakFZPDJUaeuChykoh76v5DsrqYKfl0qFKzLCbBWXwO3Jcd
         jE49kiOpaInuWR4OisKoMrzPglNOJ70qqo20UblQ/xcwHAKoefJbyk7CxDhsVfj56arX
         07BLxy4YLuoY4jo6JCNGzXQFhblLGSnOqDxmJ4vilpXwEfygym2H9rL59Q3xRvsApLBv
         JaHAY0cQrDMbYx3ewLTvovaWVwnSvWwWFQQm5ufNCDhKLDC/AXLcOBBV7vpdDnk2MYx+
         O2Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730015; x=1798334815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=zEFwbuLFkk0Ht8ejNicnhcISBPoC+k93IrMlHcBDKRz1Bf3ayq0FtPDAGetyM31HEm
         Gyti9pCU1cEib9zdJDOsS0IbaHEVyMm2HWjosK+CdcFEX0X+ZG+kyTLktXN0DfBTqB+Q
         AcZ40h+mavT8IieEne0T+1FmNZjq1DU6iJi9khllBWCT+c0DPurnaKcxWDIyreZzRVZm
         4gpRgWnpUBqY8u6w/0qicnjnYFpiSjuWs5djtSC02wHTEkUXERB+gcFBlH+lr8Ec4HY8
         gPWL96lyg2Bbna51ZNGScDJjvLh78U4faxYn8DjwgwbwoaMX0ESrUPBwRUncdTU6GZRD
         0LrA==
X-Forwarded-Encrypted: i=1; AL+hErH4PgvB6nZC43DSiA3RqimilPrLmr/FwXPqqDd9mcdX+uyfVF2xeLYYLo/LJ7fq1mEkKu1Vf7zGRNQtMQ4hKMUH@lists.infradead.org
X-Gm-Message-State: AB4q+uG/8yC/2po1k0jrTIBBfeg0x7CG1onF3G+Rl8WaNCf+X8ikY017
	RuuFCWEAQRdVE/ZLPbMCzm3q2DXrArkATZm4zI06631qV7HXuJb8wIMt
X-Gm-Gg: AZFdTZc/mtMmHEIu9HG7OM9yC4u+xnNrziFqB1bg9M/pthVX0DvG/rNVlD986mK+Rnc
	ameBGknHnQ62a9DIIrM9jR8j0nRYflWpzJWZJYeV/U9+cwx2mUalE2KrEU5lj0cytCObyX2KHGF
	W+zT5zjbWYOh+6R6V+U7L7xIRD+57eDQDLTtgu04NuPnQjc73OCiqDPnwwfHrg9LmiiYTjKw8Fd
	VureS/o1+MkN1w5DCjHu/oRlV3HA/Xp1a9k3YCcCzS3p/c3Tg+BR4RGjbTSo4sJKnQsuy71S5pU
	ti0JBgOmLY+yqcjzPupZty2LgVPF0ee+Rxrnv57oQabFaoKLHIg6Vpb3r5sIsuLEdsO/mucs37w
	u6Fs4AHZ1iM3honhiMei1QQZWH46oGpuaohwLAyS9ojIXB0wJcznv7d8n5vrgVL4uNJOeSMv+Kc
	JMhi+4noj62t92WMamYduPAtHhU4Q2nYHggeF//ZHNEIGRecDx/z4bSjGJo4dL5fUDJQoWSThUw
	AJkAX+np7c4Rq5PnpgybEdlC0WzwWndAGB1YqIrPVf2ZobgYjJt7OFGDGPlvu0tX81RDhe675qt
	DrLtoCKwNBauoHFEfOSsAtmlnKxNwxFOt34i6hb5N5+eU1Reqqp/G+FR8qDtbHZmNKnpa599qbD
	oAYVTjaiPcYpn2qELus2pIUZKxdxo+rBLHi/UAHv/bISjB37GCSmk+XW6FkLdSeCp1wubS4DFY7
	/5BRyxqAp2pDHt5dZgOfaw/fF3kMnSo/41aTIMK3OyICFA4weoj+K9PCsjg2r1073KQjCgpvutd
	xwm
X-Received: by 2002:a05:6820:a1a6:b0:71d:d780:c58c with SMTP id 006d021491bc7-72ee231aeccmr1570635eaf.85.1797730015346;
        Sat, 19 Dec 2026 17:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:10 -0700
Subject: [PATCH v6 01/16] dmaengine: sun6i: Fix potential deadlock on
 &sdev->lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-1-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172656_767203_5E8A2A00 
X-CRM114-Status: GOOD (  15.30  )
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

From: Chengfeng Ye <dg573847474@gmail.com>

As &sdev->lock is taken by the tasklet sun6i_dma_tasklet() in softirq
context, other users of the lock in process context should disable
interrupts, otherwise the tasklet can preempt a holder of the lock on
the same CPU and deadlock. sun6i_dma_terminate_all() and
sun6i_dma_pause() take it without disabling interrupts.

This was found by an experimental static analysis tool for irq-related
deadlocks. Lockdep reports it too on an Allwinner T113, where the lock
is also taken inside the HARDIRQ-safe vc->lock:

  [  299.389380] WARNING: possible irq lock inversion dependency detected
  [  299.411196] c7109568 (&sdc->lock){+.-.}-{3:3}, at: sun6i_dma_terminate_all+0x40/0x2c4
  [  299.419137] but this lock was taken by another, HARDIRQ-safe lock in the past:
  [  299.426398]  (&vc->lock){-.-.}-{3:3}

Use spin_lock_irqsave() in both places, as
sun6i_dma_free_chan_resources() already does.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <dg573847474@gmail.com>
[tien: rebased, added the lockdep report from a T113, Fixes and Cc stable]
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Nguyen Minh Tien's notes from v3:

I ran into this on a MangoPi MQ-Dual (Allwinner T113-S3): with lockdep
on, stopping dmatest set off the report above in
sun6i_dma_terminate_all(), and a small test module set it off in
sun6i_dma_pause(). While looking for a fix I found Chengfeng's v2 from
2023. It never got a review and no longer applies, so I rebased it on
dmaengine next and added the lockdep report, a Fixes tag and Cc stable.
Chengfeng, I hope you don't mind me picking it up.

With it, lockdep stays quiet on both paths on 7.3-rc4, and dmatest on
four channels passes while another channel is paused, resumed and
terminated in a loop.

v2: https://lore.kernel.org/20230726051727.64088-1-dg573847474@gmail.com
---
 drivers/dma/sun6i-dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cf06cd9bb385..495bf2e239de 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -932,6 +932,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan = vchan->phy;
+	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
@@ -939,9 +940,9 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock(&sdev->lock);
+		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock(&sdev->lock);
+		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
 
 	return 0;
@@ -980,9 +981,9 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	unsigned long flags;
 	LIST_HEAD(head);
 
-	spin_lock(&sdev->lock);
+	spin_lock_irqsave(&sdev->lock, flags);
 	list_del_init(&vchan->node);
-	spin_unlock(&sdev->lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 

-- 
2.53.0


