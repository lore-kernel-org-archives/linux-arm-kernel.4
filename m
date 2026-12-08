Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF950606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wvAInkY0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7KHV9xI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=; b=wvAInkY0J49W0o
	n2jOMUiSzvtAGjqYGO+Et0PZJhaBumSemUJAeYkGbR/9ZzGNuSrTRRPJQWQAI2iDANZaN4RyyOcF4
	+TOMI27dYrjlyEckjI+4z76MeCguBHViwBXTdGuf380w13gzjpmezsI0MjfqmDyWf7MPJG/36BUHn
	c1bYuFW/G3MCtqNqS0S6jft1E1eg6uTdEyuNX0RbK6zcStucp5dATNhnbNsNBye2TOPmmtMhkubx+
	3/tY9kyhIKX3+Ff3lbnBdn6ipZn+7UEjjwsIDW1UJxkTW3qVIUqUc1BBxLuO7FQzxRP7LnCu5mGEC
	MT/ojVdW3kmdwneul+cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1Q-00000009NaL-2AG3;
	Tue, 08 Dec 2026 15:22:28 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1M-00000009NX8-25M3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:22:27 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2853974a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743343; x=1797348143; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
        b=b7KHV9xII5YQYy+65gPsHoGu9U5aCk0Rdci4jqjzA1RolAZFHYLVT+I/qhP26MiUHe
         QCzjrcuonVAhlJW+T95CGg4plBJeoPDoiqAcLqacC50598m7SegDzsL2ZIFh9NIJRiw5
         /sq9Toye8SIHtPE9B+oDN8PY0XjP0/tsp/HF8MmkzS/8KRfqDt62feYMTFCWc/IES047
         48VfA/vGk+ofWAhigyKo4aRF/ePajj07RXIJmnjyJa0rtxJnwBZEU80HqIkuN+YM7/8y
         lFEDYgMrKifcoilUhlyWhr3LL3QQQt1nJU0PugDZZKQBHpWrfqAz+D8l2UlpXdPqRcHU
         Hj+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743343; x=1797348143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
        b=iZxsNlKExFeY/cKoUdxJEWmbOnAYQzdf/8q9YuM9ZaQIQloDWpEetsZRnAsr8B1iLe
         GunlTKcJ4SjUHMnotkRrXXuqbv1JDfgKFit2Ay08aBeGgLtvTEMLpru7xVlrb8fvgces
         Srfs/qSWyWB+YdiBFkaV+yMLf6oK+exFWAHF9B4oclecVexO4woBT4Nsbny1sJTtyuuB
         LSBtLG8uUQwchy8DZ6C46/hF/8vdXLwT4q4fsvKzmORXT35tR090p4i/ng8FHGtJv2gQ
         aqLnS+YLFeC/m0qgJz0C9cHhT87IIsAIDLOvXpuhk7lK9tdjXGSOMcLX08yQDwEahM7x
         1MEw==
X-Forwarded-Encrypted: i=1; AL+hErH9yDqVWT/n04Wnug68gZ8rbvcIwmD8iOlDDXWPvTTYdunc1Ow00+e+g37VJ5V49DTmKCLXpNG5tfDlS6JPgCbn@lists.infradead.org
X-Gm-Message-State: AB4q+uFQWMCsgFAi/K298s7ivfgsOpVP40RgO1/tBYtf/k7152Xr6FMA
	tIrWhJAESB70FljwBesqtt2n+ioT7FH36HaFd2TUNPmJ6732Ec851Bgu
X-Gm-Gg: AZFdTZeVcnfft3+SNzkMzzWkQDvrWufRROriDuwf0IMIV3D5Y55X2dVl7XAYC88fyVb
	sJO1ekMqAXyVMPvV1bBeZOlQ/JtPpSfyIpr9VyxyfVJ1JtmffNr0ZbrrSXmQ4ko7KEgFcGdl8ja
	c5JdP5sDV0G6neaCzxedLEKsRl5McR8oRDKeCFFEQ3C91t+eyGC6lQB8DZ0Yt2y0EGev/iWUc58
	FNcjT2Llnwm2byQckMUjCE9xbKVgf9rs9qAqMXonLr517dr0fmLf2bdknZbXdf90xL22kdoPjiy
	9cY+9NVdDTj4XmUcH695TiogHN1K/8gpB7CGzyy4JJVmKklLg4y9D4LUvj0Pmcn5xE5Yl7UXv76
	o9KuUrlAgkzlJKBKqn2MhwL8lZ8Yn12mfq58uqyeDE40TvBsQxnqitD1yHOPUKSzLDFqvGErqqK
	h3tHUhj2v+lM4gG4iEayiAKbzlfQBINBf2E1++MItYbHH8P1bpGaph6JQzi9KxkhmMXckoExBg5
	LpQfTIyrSN3m1BskP9JBPzKBGBUPObxn4HNx9cmyFC58TWxsSTxT8pzEsTrRO+QC1gP8kbctt0q
	D6vfwKGfpBlt78QRt7nAzSTDyXmfuHw=
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr12571194a91.4.1796743343490;
        Tue, 08 Dec 2026 07:22:23 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:23 -0800 (PST)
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
Subject: [PATCH v5 18/30] dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:35 -0800
Message-ID: <faa72e707ef94830f227b898bcfdce81fe5e391c.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072226_363509_F56D1A64 
X-CRM114-Status: GOOD (  14.22  )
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
index 74dd4cbdc3c0e..b246878d1834a 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -461,13 +461,11 @@ struct d40_base;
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
@@ -494,7 +492,6 @@ struct d40_chan {
 	bool				 busy;
 	struct d40_phy_res		*phy_chan;
 	struct dma_chan			 chan;
-	struct tasklet_struct		 tasklet;
 	struct list_head		 client;
 	struct list_head		 pending_queue;
 	struct list_head		 active;
@@ -1646,7 +1643,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 					d40c->pending_tx++;
 					d40d = d40_first_queued(d40c);
 				} while (d40d);
-				tasklet_schedule(&d40c->tasklet);
+				dmaengine_schedule_bh(&d40c->chan);
 				return ERR_PTR(err);
 			}
 			d40c->busy = true;
@@ -1670,7 +1667,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 			d40c->pending_tx++;
 			d40c->busy = false;
 			pm_runtime_put_autosuspend(d40c->base->dev);
-			tasklet_schedule(&d40c->tasklet);
+			dmaengine_schedule_bh(&d40c->chan);
 			return ERR_PTR(err);
 		}
 	}
@@ -1730,13 +1727,13 @@ static void dma_tc_handle(struct d40_chan *d40c)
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
@@ -1786,7 +1783,7 @@ static void dma_tasklet(struct tasklet_struct *t)
 	d40c->pending_tx--;
 
 	if (d40c->pending_tx)
-		tasklet_schedule(&d40c->tasklet);
+		dmaengine_schedule_bh(&d40c->chan);
 
 	spin_unlock_irqrestore(&d40c->lock, flags);
 
@@ -3076,14 +3073,14 @@ static void __init d40_chan_init(struct d40_base *base, struct dma_device *dma,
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
@@ -3091,7 +3088,7 @@ static void d40_kill_tasklets(void *data)
 
 	list_for_each_entry(chan, &dma->channels, device_node) {
 		d40c = container_of(chan, struct d40_chan, chan);
-		tasklet_kill(&d40c->tasklet);
+		dmaengine_kill_bh(&d40c->chan);
 	}
 }
 
@@ -3141,7 +3138,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_slave);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_slave);
 	if (err)
 		goto exit;
@@ -3161,7 +3158,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_memcpy);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_memcpy);
 	if (err)
 		goto exit;
@@ -3184,7 +3181,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_both);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_both);
 	if (err)
 		goto exit;
-- 
2.43.0


