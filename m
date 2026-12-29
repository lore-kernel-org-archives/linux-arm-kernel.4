Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411B6606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ScScF1Sj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeqWtKE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=; b=ScScF1SjmVjBCS
	jhUc+MeRrrkhjyIYr6BpEBFg7onczEW7L7BNt3Pzhnq/z9ZCyDgn1mciHAYYDrbTvfcYSasX7Hcw9
	p4BuH3xdNGwuY/mUMXeJboR0waAN50gXKnizHjFHeYLmXcvKyG7zc03GzGh5t0aU7YjK+K+xzFiYf
	DR56kc+OZQx+RGoxnQ9Tbhl18A9IDZhD7Nj4zQxQYNYyV+jrsz4BgJRw9OC1N42g/5DdYxwLahoUU
	bwzQPWlAm8DEF892vvBHy3y4+PJEqY5GveC7Ad6zF1yRJOVLlzqTe6jlJhC3ePKZBAYl9EhV2xIyI
	aHIstx6iN4Q2T/1kQuXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmk-000000047Ir-0gp8;
	Tue, 29 Dec 2026 15:06:46 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmR-000000047Es-3UcV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:06:33 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2068924a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556787; x=1799161587; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=JeqWtKE3c7pvp76jJ4XQhohqRGVLpURxzdLRYnFI16TO+KotrYKttklX/+ctKdKVuL
         UwiUe1v2qAhX8RlDQ5fZZ+etvmeGvmfDRJrVYpCRQjjC7/im72Y02gcvB3ODgkLP8GPj
         C9fsGJF66GD4Y+n4RUR5G+jnE31/8XTXce7seZSCozKxpOdz5xuGPmR669HskbxdtNvJ
         S8p28a48O3toATErR7/MiQf8MaHFMBmm7uBylkw86+1s1b5WGTqzsr3GTGEvun5RW9q5
         N0KNx6c7/XlV+x5gXJz6lZ0VzwWNvIXDQnxy4ukjqUgjczmdmNfuw7CF/ijZjSy00HIs
         An8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556787; x=1799161587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=hd14MozOFf4rNOIyvYz3bDXXDVAhRbUeF1KkoLOZGg/kIvM94LbgO+0MhLaxeHpRv4
         vW9ZH4BS+aBCLkIMeueX+jaYzVRVwPn6c89RaTm9OtCLuERoF02VM6GXBGphYNCZGQZi
         opYQ5KxoP6nNYt0lZzEp67FoN1ziI0sRW2c9H67SegIj8emUMzbDK7dobMqVwBlevKxH
         qGFQOFM98OoqBqYnMMGjSz2pekiYoh3USB/M3MeA2U7Qdoy8i2BHVXHuzGntCNT4v9S9
         ygN/gpYFIP3e3P0YuAB1Qg9cnmQxpV829H1v7qPIhZuEgJtDuZOGL9U3VLfCI0sVv+4y
         6YVQ==
X-Forwarded-Encrypted: i=1; AL+hErGSig/Cthx1cm6Cux8gI6RmC4XOMcgRY34F0de8jxW1/0N/FVcDfPkCRWsPmxZ7y0nPPdQnB6cBH7snqLKDPP75@lists.infradead.org
X-Gm-Message-State: AB4q+uHpX/G2ZIeyryWbb87elA8dFi2Q9oszzcTDwRnieE1qE84ncTMg
	Yw265NXgxCUn02j3eFefdENB1vd8844ZUlHxxcfTChUBPMA3mYdvp+Nb
X-Gm-Gg: AZFdTZd6vQQDLZSGMbuiKSMJmAxt8sa8FX5Rp45888jEUFc1/raE1QIH9Yl3NiWeaLv
	OgACQMzaZPw2adtdLHrfpE5e4aiA2ivmJbYam0ZKJuy8raek5qOrK2iPKGqjKLvu/LO/r0JwcVx
	mSZocbyaS1okWiCAFC/njgnL/8xHHJza7TUwfLgNjZCbMx+y6VWGrgu+ulgz0mtP1leLFwoGPum
	JcAJJ4UtKu/sii1s8ex6bErI6itPw3s8zZUxoiTtKp2ozwqHat2eU9PGzIi/BzxIE68ltiP2aL7
	z3AAWmWEAmU9+Nb9SQcp1MxNcZ+xmdriuAfpxWMLvICXtKYvmPUbtxXSCK1A0DLWmhvW1ByCSqK
	3m/9WrLE58GcbWrXW2A5JsYBDf3/1W1l1D1465tuPjHVzCpLwb2DX/1DzwJZvJh3cv9dTJCc4kF
	Llnyd5A1+MWOFx3bqOOENuD+OKupGZs1WKbzzKWKaw2kK1kSmCPqC/hK1sl0rOk2rS3s0mwoVm3
	DNFXNXEHcJATRrzkR27cN2ONt6wznfwHXZ8ff7Ldt7Ob5kaw4+krlNTAzn3didC0Cf91zld5O6h
	KHocjEL24sVIBvuE71TcV6NSvZLGns58uV5CKIdv1rrBrqTRvgc=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr13496826a91.59.1798556786784;
        Tue, 29 Dec 2026 07:06:26 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:26 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Golla Nagendra <nagendra.golla@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 22/29] dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:54 -0800
Message-ID: <855ec52ed8add146264594a849a34dff74b2b7d7.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070627_896941_1FBD203A 
X-CRM114-Status: GOOD (  13.18  )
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f9725..64ccab1cc0ee6 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -205,7 +205,6 @@ struct zynqmp_dma_desc_sw {
  * @dev: The dma device
  * @irq: Linux IRQ number, or -1 when not registered
  * @is_dmacoherent: Tells whether dma operations are coherent or not
- * @tasklet: Cleanup work after irq
  * @idle: Channel status
  * @desc_size: Size of the low level descriptor
  * @err: Channel has errors
@@ -230,7 +229,6 @@ struct zynqmp_dma_chan {
 	struct device *dev;
 	int irq;
 	bool is_dmacoherent;
-	struct tasklet_struct tasklet;
 	bool idle;
 	size_t desc_size;
 	bool err;
@@ -743,7 +741,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 	writel(isr, chan->regs + ZYNQMP_DMA_ISR);
 	if (status & ZYNQMP_DMA_INT_DONE) {
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->common);
 		ret = IRQ_HANDLED;
 	}
 
@@ -752,7 +750,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 	if (status & ZYNQMP_DMA_INT_ERR) {
 		chan->err = true;
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->common);
 		dev_err(chan->dev, "Channel %p has errors\n", chan);
 		ret = IRQ_HANDLED;
 	}
@@ -768,11 +766,12 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 /**
  * zynqmp_dma_do_tasklet - Schedule completion tasklet
- * @t: Pointer to the ZynqMP DMA channel structure
+ * @c: Pointer to the ZynqMP DMA channel structure
  */
-static void zynqmp_dma_do_tasklet(struct tasklet_struct *t)
+static void zynqmp_dma_do_tasklet(struct dma_chan *c)
 {
-	struct zynqmp_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct zynqmp_dma_chan *chan = container_of(c,
+			struct zynqmp_dma_chan, common);
 	u32 count;
 	unsigned long irqflags;
 
@@ -823,7 +822,7 @@ static void zynqmp_dma_synchronize(struct dma_chan *dchan)
 {
 	struct zynqmp_dma_chan *chan = to_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -899,7 +898,7 @@ static void zynqmp_dma_chan_remove(struct zynqmp_dma_chan *chan)
 
 	if (chan->irq >= 0)
 		devm_free_irq(chan->zdev->dev, chan->irq, chan);
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	if (!list_empty(&chan->common.device_node))
 		list_del(&chan->common.device_node);
 }
@@ -951,7 +950,7 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 
 	chan->is_dmacoherent = of_dma_is_coherent(node);
 	zdev->chan = chan;
-	tasklet_setup(&chan->tasklet, zynqmp_dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, zynqmp_dma_do_tasklet);
 	spin_lock_init(&chan->lock);
 	INIT_LIST_HEAD(&chan->active_list);
 	INIT_LIST_HEAD(&chan->pending_list);
-- 
2.43.0


