Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAFC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yU52+NJ/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SugV6sqp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A39fOGXZ+cdLlEFHrAKDjhiZwyrJwURCxJ/+bX+wYb8=; b=yU52+NJ/Z1PJnv
	9Ae0coSF8p+gp3sqU/h+1199wShV+aEt9bsfgaAFutG0CwDQLeu+ayFpm7vCfz6Qhs2XEUcZQO7e5
	N1lA27honRFL3k8rCEJesDiVfBnC4A1uCPif4joIEOw4MhEWstszHfmsQEfr4Ddq8/AyoRRCAjtw/
	CRQTt941gw3tU3f9gOiyieQPSNBjIbeFKBpgtxiHs512QBaZ7sv0E+ofhzREYiwirNVI4C3U8jWOk
	D+Je3Ke4760vfRTHvyCzyD1kmRuiZKdTSKUilhtd4TAZpSWO5+GX7rSgnzWzES3/mn3FaiSZwQHh6
	TAC2Uso88N2PlqKxj4rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmM-000000047DU-2Pj0;
	Tue, 29 Dec 2026 15:06:22 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmF-000000047Br-1GjO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:06:20 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3366520a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556775; x=1799161575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A39fOGXZ+cdLlEFHrAKDjhiZwyrJwURCxJ/+bX+wYb8=;
        b=SugV6sqpUZcPSQ9zMWy1em3toO+FQJNdRRhaYPGDaynFdLMlDuY0XrIygncHQydrX/
         LXblZkehoP4c228bUHLSl5fYI+d96U5zykf0oQUhEtpR2vQQ+mk6l+P1UoNrLFJXnbdY
         YOxSrO/ivKjfz8RAv/AFAk7uJZSNF9sFSOB4mOacK6084ide8bXiLHgxfAbQxqdZvkBS
         0p2DCLFf7JAyXtcNIgdz/WxFlJIfFDSPuMK5WetS9+M34lVFl0a5kNpJgISI/VQxn0pa
         mUciprH3m3o9oQIkUOVsx/RgTBXvfoDDZ/B3Gub1dgutM6nt/ucVXFuD8xbzm2XJBS18
         XGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556775; x=1799161575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A39fOGXZ+cdLlEFHrAKDjhiZwyrJwURCxJ/+bX+wYb8=;
        b=y0rulzA4ilh2JRqaezWvNq9Dcm21VLGvHJrTrlKB0PXUmi7c9ce9sqan+RMusc9yzZ
         usZA7jqJgPZKiap2lkXfghbHO8h1MUO8YHGPhHaKinZ6LE+zb9VqxSlmuKM4SRwnwVaD
         OgwXpYoxJqU7HvFGL82CAzZxNsIeydxrwnZvVXeKz+Cpuy5u024RL4OzI4Pd/awM02BT
         pqnvy8NkmeIVBHSfDs5Jc5wwLpcBE4lzUbLf13aJ2YeglXx2wW/lKjvPK6Toz8AesyJ+
         2yYq2L5tQM7V15mWDKbg8npCie9id/sIcz/pl5bINbBha29aj2Ri9yJ26t9nl6671sut
         6BPA==
X-Forwarded-Encrypted: i=1; AL+hErHD8ZUuoRJFr7Reos5C5Cp5vfT5pgMPHgdmUmjwmXAA2DguaZec5rhLXtrIWvHth82Ztx9kS9cDwCdq83btIisc@lists.infradead.org
X-Gm-Message-State: AB4q+uFzxQ9iS4u6rr9R9KmC/Bi9Kkon44qxk3PDg0Csz838FpsRhiR2
	PIubpcvrZldNt2Y1S+J+ZDHVYPNGnt7VYq1BajFaqvel/9LqWxH7U5el
X-Gm-Gg: AZFdTZfLWrUic8Ju6xHHaTvpXjm9+EOMTWVRQfC8mgGzK/hzYqvgKkIq+6fHatN1HQq
	K6obgKUbqP/kZK/JK2uah9MaSBN2S1NEtLmtDLNSCzuxMSCFWoh5rSNU2k6UatMcLRQC5r6pAZU
	+m1+8STGpigdqnP6m2QIz40SnsVXAhNHiDKV6h9TnLx0FpJ2pmK7x6lPrfmtoYSGtfyWaLHyajB
	osSoSBi7PZQ9lZDWGNnFJjqKJ2I6ccQyGjp9LvwM+LF8+rIVR/rYy/CqYZUC0Hz/S122mYeTHYx
	hdoytaLQUfoFme8IqthlB9+dwgFPrDmQRDf4Gh1YK5imhvpyXC08qRJe7lBNG4LofWnqlVz/kB0
	W1MhG+sAUrL9XJ6AhqIMOdBIG8h5l0DPWfjD5+reF+ssPf8Kd1NXMZK+X9VkpXHXvihz+r4kax7
	56BdFsUW/VdZHHJ38svrbTKatuf8+Bnc4VEbOhScv3lTkaeUv4KyQlQBokL2CmDuJ4bwxpr5ehC
	h3a59uxt86e7cc49QLnFv9d1tFXoGdwBYmIRPf0sATNsUl4qMDUkHYdCqrsusoVe4PgpHRCJdmK
	lwCNC6iMpvH+UqppBHS2QX1Z9cvOCZ+UE/6vjRPvSJ6yy2jBBlw=
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr17295792a91.19.1798556774534;
        Tue, 29 Dec 2026 07:06:14 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:14 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 18/29] dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:50 -0800
Message-ID: <f68dbe6bf5ef77511414b43dd9edd9cf3efe3464.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070615_369506_CCDBE254 
X-CRM114-Status: GOOD (  14.10  )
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ste_dma40.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 20803432eb0f1..c36d5d072c7d2 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -462,13 +462,11 @@ struct d40_base;
  * @lock: A spinlock to protect this struct.
  * @log_num: The logical number, if any of this channel.
  * @pending_tx: The number of pending transfers. Used between interrupt handler
- * and tasklet.
+ * and bottom half.
  * @busy: Set to true when transfer is ongoing on this channel.
  * @phy_chan: Pointer to physical channel which this instance runs on. If this
  * point is NULL, then the channel is not allocated.
  * @chan: DMA engine handle.
- * @tasklet: Tasklet that gets scheduled from interrupt context to complete a
- * transfer and call client callback.
  * @client: Cliented owned descriptor list.
  * @pending_queue: Submitted jobs, to be issued by issue_pending()
  * @active: Active descriptor.
@@ -495,7 +493,6 @@ struct d40_chan {
 	bool				 busy;
 	struct d40_phy_res		*phy_chan;
 	struct dma_chan			 chan;
-	struct tasklet_struct		 tasklet;
 	struct list_head		 client;
 	struct list_head		 pending_queue;
 	struct list_head		 active;
@@ -1659,7 +1656,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 					d40c->pending_tx++;
 					d40d = d40_first_queued(d40c);
 				} while (d40d);
-				tasklet_schedule(&d40c->tasklet);
+				dmaengine_schedule_bh(&d40c->chan);
 				return ERR_PTR(err);
 			}
 			d40c->busy = true;
@@ -1683,7 +1680,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 			d40c->pending_tx++;
 			d40c->busy = false;
 			d40_transfer_runtime_put(d40c->base);
-			tasklet_schedule(&d40c->tasklet);
+			dmaengine_schedule_bh(&d40c->chan);
 			return ERR_PTR(err);
 		}
 	}
@@ -1743,13 +1740,13 @@ static void dma_tc_handle(struct d40_chan *d40c)
 	}
 
 	d40c->pending_tx += callbacks;
-	tasklet_schedule(&d40c->tasklet);
+	dmaengine_schedule_bh(&d40c->chan);
 
 }
 
-static void dma_tasklet(struct tasklet_struct *t)
+static void dma_tasklet(struct dma_chan *chan)
 {
-	struct d40_chan *d40c = from_tasklet(d40c, t, tasklet);
+	struct d40_chan *d40c = container_of(chan, struct d40_chan, chan);
 	struct d40_desc *d40d;
 	unsigned long flags;
 	bool callback_active;
@@ -1799,7 +1796,7 @@ static void dma_tasklet(struct tasklet_struct *t)
 	d40c->pending_tx--;
 
 	if (d40c->pending_tx)
-		tasklet_schedule(&d40c->tasklet);
+		dmaengine_schedule_bh(&d40c->chan);
 
 	spin_unlock_irqrestore(&d40c->lock, flags);
 
@@ -3105,14 +3102,14 @@ static void d40_chan_init(struct d40_base *base, struct dma_device *dma,
 		INIT_LIST_HEAD(&d40c->client);
 		INIT_LIST_HEAD(&d40c->prepare_queue);
 
-		tasklet_setup(&d40c->tasklet, dma_tasklet);
+		dmaengine_init_bh(&d40c->chan, dma_tasklet);
 
 		list_add_tail(&d40c->chan.device_node,
 			      &dma->channels);
 	}
 }
 
-static void d40_kill_tasklets(void *data)
+static void d40_kill_bh(void *data)
 {
 	struct dma_device *dma = data;
 	struct d40_chan *d40c;
@@ -3120,7 +3117,7 @@ static void d40_kill_tasklets(void *data)
 
 	list_for_each_entry(chan, &dma->channels, device_node) {
 		d40c = container_of(chan, struct d40_chan, chan);
-		tasklet_kill(&d40c->tasklet);
+		dmaengine_kill_bh(&d40c->chan);
 	}
 }
 
@@ -3170,7 +3167,7 @@ static int d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_slave);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_slave);
 	if (err)
 		goto exit;
@@ -3190,7 +3187,7 @@ static int d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_memcpy);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_memcpy);
 	if (err)
 		goto exit;
@@ -3213,7 +3210,7 @@ static int d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_both);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_both);
 	if (err)
 		goto exit;
-- 
2.43.0


