Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB12606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWFFEvmC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcFHcZ9p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=; b=HWFFEvmCuyMlW1
	YLOqnfJQ0qYTFTcS+Zxhk9QJ0MUIqCAGr3oldM7LY/LGxANNyTaAoxF1Za+KILyzNy5QW4i3nghru
	gCB5SBH/x7SQQaYrO1l+LIJUyv7gDQhiFLDqSahswXYwMvQMGe0nuMN9FQfn+vq+ixAFe0MHCB5bz
	S9wSgt05SkZyhLbj4gTqmy08mZlNhfIIsXd2lJM/1JUBF3AlsMLndi1AsBWzNs2uYEpVYKYw6nm/D
	PN6yFWxlTt3vjF1PSuUJS13/72HMiD1Q42VKzFJbZysQILYEgZruvDp4wbWBmWNMJacgjnc37wgvt
	ZTfTHDe+tzTgMabewrlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5if-00000005YHh-3avn;
	Sun, 20 Dec 2026 01:28:13 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hf-00000005XaX-1tEk
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:12 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-86653b3fa1aso175462a34.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730030; x=1798334830; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=EcFHcZ9pfwRFfjXwGOV6Ng3c9jOm3PYt4yoILtI6671tIeCoNHVKmUjvV82At8VVkL
         50NhnRfS4wzOCKexNADEc8uRDOvwMFbY1Xwtnadt/Mxgx0nsMr6622tfm0hwdAZXygoy
         WlPMV+ehPyJAeRjqQ6YYDTKsl7RkJ0ILdMNz07XalicpOe9xXTchNnCLYQ3HQmwF4Q5y
         KCd4n956zwy9BykmznE926C5u3aNDW6mrlolYoD0RDLqY8yy8wxHGfQGqfZdMeryN+Z4
         KZtE46WSIplmc6DgVY4dw65sQ6k0hwAAXlK1Qi+Vu03b0QNy3cMkiQGtzIsEKyHHQbFg
         /C/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730030; x=1798334830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=RSqm9hK7EghnN8BHIumw6meTBDzKkY9BIyAakM/MZDjLOp5DJ7x7J6Rh8hJmKXQvmj
         iZ9Wd2rzNbC4O8xDBsDCbw1DrPs7g9edtiCPnYrbrux6Jtd2ym+X4Wg1blSTO4vRwVZ5
         RZDhQrg2Iz9oNS3V3zj56I4Mv6oHux96EVV4+WRei861+NpX0I14pyziR89Vdply2Dmj
         4NEM3TDptBkOuhYmNvUsnCi3rxGnpkqiBMlSTLuBUb61UWpsUxIb2NgtTDmVjU8V8/t+
         5GN3DHwSKTPIX/mHJiCTyhZuUxCPgp24Nbe9UEDJ5ufA8QHJLOexSD0ylkbb5j1Kj3vn
         +i/w==
X-Forwarded-Encrypted: i=1; AL+hErEUfWIeNUmndGxY8qx+VQop50ntHpB53ILLi+z0AOYN1s7IVMIUavU6A6PTmAWWuWFJJj06A0cHgyv3PRYpaMeF@lists.infradead.org
X-Gm-Message-State: AB4q+uGf7f3+IxzkGIgC8C/E1x8htAhNVI/pMznmPkFrbe9A7Eymrwro
	BfZjYOh9JDPVTSoKitsVXgFWx37im3ity2W/aJCHGV1Qoc13tbK/daSa
X-Gm-Gg: AZFdTZdvgf7xtLuCRuX+zB4lgcukazd9zpv3Mo57s8a4PZdMY492qV3KSZEXsE7fIvM
	J+pn0cvyuJGTMFniptjwSZRRK8nvmiC0oyUmRT1W/TbgoOrWRVF5z+W69E+zIVUVzh4F9bq8aUz
	YhMhYEJ5RiUF8eAb6rimumXcj/7w/guY3YFacTpbuPthRKA8aXPauksc+5+JZWPrh4gVRmQ7KeD
	ZrV4Q3MzVUdiVi2pXMHSa5E64uFq7mXP3Wt7jHzncnBt5lzv8sbH+jpRb7l07xT+/dwHIeqrsU7
	bViHZuIK3ZS1z3ZMw5SAUyNNXxig4eN7SndzrQ90iQUm/5ise7BHCCh/BW7mvwXFH2QOIJAU4Dv
	HI0hJoxluGFPu9N+/a/lCksP8iItYKrPY0qDS3HOvLMMnmT+NUmGHNM3e4CqJaoSeCQp2j+/A9i
	Lz7XWbBPzH7NwAQ5YxufItDe5+7xgZuKDV9uNGNf2eNVpOPYC3zdWlG9UdFc2Hf4Mlan/o657hg
	Px71Rn/puUXR11Zal0N8vr8TMx3kOqWi2SAZO2nFFQuQQIr1NxSOF2aCsPmerHxDzn5OMWronf5
	6k5SLfG2kgkWVTYawrH/wPU/qZoyeGhtPteS0RtwbDbyaFFrx0Jil9XQf29gbbdTxUZKGRI8veO
	W1W5XQqinYSROxjXf9hfhEy2ArVKKb6xLwNHru1yl8EuGAqxbFO5e1i+BQNdiWPazf/HTFM6Lsv
	EqBnTxx5ak786eM9uVpfMcwpz1nGmOEd0BN0FGHCC49ZkM9pWrDXNsMMj3JIThFfCRR6tR8pK/t
	wo8oKIE/JpfQKvhuo/xKiId4A==
X-Received: by 2002:a05:6820:810c:b0:727:4770:d33c with SMTP id 006d021491bc7-72edecf704dmr1903087eaf.24.1797730030353;
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:23 -0700
Subject: [PATCH v6 14/16] dmaengine: sun6i: bound allocator locking to one
 physical channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-14-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172711_542708_2336BDD6 
X-CRM114-Status: GOOD (  19.69  )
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

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and service at most one per lock
acquisition. Skip active transfers and free channels with no waiters
under the same lock, so a scan with no work takes the lock only once.

For a completed transfer, try the current owner's next descriptor before
assigning the channel to the first waiter. Keep the lock across that
decision and descriptor programming, then drop it so interrupts can run
before servicing another channel.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 103 +++++++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 2f2e80c9f695..19b0a4f5632b 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -540,67 +540,69 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
 		tasklet_schedule(&sdev->task);
 }
 
-static void sun6i_dma_tasklet(struct tasklet_struct *t)
+static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
+				    struct sun6i_pchan *pchan)
 {
-	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
-	struct sun6i_vchan *vchan;
-	struct sun6i_pchan *pchan;
-	unsigned int pchan_idx;
+	struct sun6i_vchan *vchan = pchan->vchan;
 
-	spin_lock_irq(&sdev->lock);
-	if (sdev->tasklet_shutdown) {
-		spin_unlock_irq(&sdev->lock);
-		return;
-	}
+	lockdep_assert_held(&sdev->lock);
 
-	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
+	/* Give the current owner first chance to start another transfer. */
+	if (vchan) {
 		spin_lock(&vchan->vc.lock);
-
-		pchan = vchan->phy;
-
-		if (pchan && !pchan->desc) {
-			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
-				/*
-				 * No current txd associated with this channel
-				 */
-				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
-					pchan->idx);
-
-				/* The next owner must not inherit a pause request. */
-				if (vchan->paused)
-					writel(DMA_CHAN_PAUSE_RESUME,
-					       pchan->base + DMA_CHAN_PAUSE);
-
-				/* Mark this channel free */
-				vchan->phy = NULL;
-				pchan->vchan = NULL;
-			}
+		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
+			spin_unlock(&vchan->vc.lock);
+			return;
 		}
+
+		if (vchan->paused)
+			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
+		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
+		vchan->phy = NULL;
+		pchan->vchan = NULL;
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		pchan = &sdev->pchans[pchan_idx];
+	if (list_empty(&sdev->pending))
+		return;
 
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
+	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
+	spin_lock(&vchan->vc.lock);
+	list_del_init(&vchan->node);
+	pchan->vchan = vchan;
+	vchan->phy = pchan;
+	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
+		pchan->idx, &vchan->vc);
+	sun6i_dma_start_desc(vchan);
+	spin_unlock(&vchan->vc.lock);
+}
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i = 0;
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+	while (i < sdev->num_pchans) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+		/* Let interrupts run between channel starts. */
+		do {
+			struct sun6i_pchan *pchan = &sdev->pchans[i++];
+
+			if (pchan->desc)
+				continue;
+			if (!pchan->vchan && list_empty(&sdev->pending))
+				continue;
+
+			sun6i_dma_service_pchan(sdev, pchan);
+			break;
+		} while (i < sdev->num_pchans);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -612,6 +614,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -639,6 +642,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -646,9 +650,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
+	if (completed)
+		sun6i_dma_schedule(sdev);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;

-- 
2.53.0


