Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E3B606A681
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GjTpAXBU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp2iwoWq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=; b=GjTpAXBUGj6Qvj
	JLQLYdRO9qKf8qYRY+63sCB/5GBlyw5fme1y3N4uWW1fTQIbsU217hnHysXWvj1gAmgogF8dCfqp3
	kZJh5Dsj+u1NDDjcIupxZKHHjnSLmcUOZTa52eXwdzldCZXDLJqv2LcktrLIKMRwpW8FPHxSw5gSM
	1yfaiin4jFiBaLBqt34hgl3hVJIOmh+Qw9nxS4NnokN/rPgeprFZU9kpFEX4gOwP2XODTSRuskDQ9
	anvdf+KNFzRPga8bUxxovLzaN7Z5dloZ7EQyG2CzUtoQpsGiabCerl6LIcSqe87zy5gjk0Fr/h9lm
	XeRcO/F1xqeADqnYZiSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hc-00000005XXJ-33ZL;
	Sun, 20 Dec 2026 01:27:08 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hX-00000005XSf-1fYD
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:04 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-722d0f567c5so1704827eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730022; x=1798334822; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=Gp2iwoWqvuXMzKg0C3buFuD+kkH1tBBT5ZzF7dAgl9DOWbj+UBHjy/Y3b8MoBB9Qa5
         KKhB+WFhJagPmImcqS2IOaH9SwsHEXb6EjsA88+67z7K2oQwj8lZVP6Ko1sm6eWEgzZW
         0OfN4gK9AM0elPYahC4PK7KNjxJijbPq+AYX4fvfAA+8+GB5Wege+iBEgq6Z9sp8fV+4
         flCfw4/nMAqQQeD5j5wbBeQoYVhrL1qnLOE1eOKmnwWh+XMSZ6DiapqN/ABpvUbrFqv7
         AsvcMxF1x9o4Cbk9DNz5NQ1wSA8aOaoLYxLTbchB/qAoq1h0viCmbQRqCDvUDsVnENwJ
         vieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730022; x=1798334822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=UdgcuhLLvjB3odwAqS5mLOh/jUZqk30SNtI18UQo42QN6XYJOo8rwrHkBo5HodLkkz
         3PwbaN/c2/+KqbaMqjLvj48pxLr6iDoFmBh8l2ZAFgYnF3CFkV9/BAInEtdoao5QKXSL
         Ce8rDR8Lf+WdC8aVfx8QL8pbYQaPdRpZ1T+8Yy0nZCFfn7k6XA7C2J/HiE65jOiTSzV9
         Pi6MTQzDZTyuMMB4va8EsLiescG9s9YGG/anGayggVY4fMswiTt7EMvvcgrXDQUPAvwD
         uBav+yhSxYnXsHFOp9s1WItyl4lw+sO9SaZCUwOnKPatiropoP24QsO64CRpnfqK8odS
         glgQ==
X-Forwarded-Encrypted: i=1; AL+hErFqIqjdaCzcIx+Ponlnd1Ypp1YB1jWoZ2mEgjUVPfpIgNy6pG6HPYe+dM5ZOQmUKY8lq6KpAEZ5CpyVAM0UylqG@lists.infradead.org
X-Gm-Message-State: AB4q+uGwzxNZzBRKzHb+T5BAsgIfHG6aOo4atwKEgHIlb8+AJqBqw/Wp
	9kAJSO08W0Q1xhtp8O/F0UNVHysIQP/mjZAf4Wks9//FbMRFT/K9S+Ps
X-Gm-Gg: AZFdTZfZEBXaJylRLT0GT7BN8TijneZkzPMpd46N4SGgEkHG0mOdQz7U1TCQu5sJLhq
	Nz+AS+OQB+Ga5pB+F1s4VNU9mEGzx9NV573CJyGXkcUSwnxdaC4y7qvJpt0YQ/5lv+kWg47xmh1
	qgS4PIOuwEd2JoC0bXP8kwjwK1NEeWVLfdXyANj6xXNyySQOpSG6YTj58WBUvOvbh0Ngi7bX9Vf
	//ZBzjb1N+x7TISW5DMPcvtqEoA+oMaAg5/fbBolxoH5RaBucROpuLnaC5pfNK2wWl1NOM5FBPO
	tRUUA+phaFzt87NaXBaT27SjAxAjAZzCsDdqaQaiYBIzXP4+0YrRuyrHRQurEbscBQkFjQA+PrS
	+Lc8N4j/olcWkf+NSXfHcdgaeh3eczxlQYGxzaw6yrolLOJAFy45zBpfjh1h1NahR/D4UNaAoEm
	SyDOg150xbSugIpTTUkCRlQhnXMrmoOh94nmhik0G0A6mLkUi/XRLjeK9G81lGMADZ4XKqKbrrb
	etl6qu8Ugj5V80sfB5lRuyxkarAiDia7xZcTj/W1jLufDGqC0/ty9CMLi3qHugcncWxxGLzXqWC
	RVYxeDi4XyubQtLguBYReVDTKewR1Tbg636AcR0ofsbV14lQWFRMwbNx7mwOSRQzvEJlKKO7CeE
	V6mu9YOIYLcWRKmrqO+yDJn247l5lgsD2XNU+4IKn8V7H64JizEmTbSRbzzuS3IazviHtTE4CvY
	N+bIJkiVYVGKVNRSw/WOZ3OLFYE8ReTqrWl9bu0iVz40xVzWj2CBnFv7Qh969ZhKBRZAleenbFH
	S7f
X-Received: by 2002:a05:6820:2d85:20b0:724:ade3:960d with SMTP id 006d021491bc7-72ec7f9bf87mr1674574eaf.46.1797730022300;
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:16 -0700
Subject: [PATCH v6 07/16] dmaengine: sun6i: serialize allocator shutdown
 with channel startup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-7-46216713522a@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_172703_486462_6D9C11F8 
X-CRM114-Status: GOOD (  18.13  )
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

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Mask only banks covering configured channels,
keeping the existing upper bound. For example, the eight channels on
A64 need only the first interrupt enable register.

Check the flag under that lock both when queueing the allocator and
before it starts more work. Drop the lock before waiting for the IRQ
handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cd5ab3524891..bb867ddc7175 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -223,7 +223,7 @@ struct sun6i_dma_dev {
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
-	atomic_t		tasklet_shutdown;
+	bool			tasklet_shutdown;
 	struct list_head	pending;
 	struct dma_pool		*pool;
 	struct sun6i_pchan	*pchans;
@@ -526,6 +526,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	return 0;
 }
 
+static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
+{
+	lockdep_assert_held(&sdev->lock);
+
+	if (!sdev->tasklet_shutdown)
+		tasklet_schedule(&sdev->task);
+}
+
 static void sun6i_dma_tasklet(struct tasklet_struct *t)
 {
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
@@ -534,6 +542,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -622,8 +635,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1068,7 +1080,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1117,14 +1129,17 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	u32 max_banks = DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg;
+	u32 banks = min(sun6i_dma_irq_banks(sdev), max_banks);
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
-	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
+	for (i = 0; i < banks; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0


