Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FB760A2604
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OVIsvhm/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDQeWkGH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=; b=OVIsvhm/XPbVTQ
	Oh4IqMKxGgneZOF6MB1KQ3zU9KKBnK9aiTxalvWGqrtmuxnjrl+h1Nbg6W2OqRmX5w4RmNxrKFbWD
	JAvnDAFc1XLaqomt90kO1YlByaP9BpWVMMOdw3RDy3zjYWFU2lPdHGyKaSpquInHrspNYxYioGxS9
	NxSmNbQF0mAOqG4pAK2yOB2Ch0Wxx1JQeTa/3F/O0Qv9fHne/LFLKLBOaZfYdPqdsY7YoB+k5Agyv
	9XlMgnFw4vb2tAZJ/UwkxUqvxrJsZldJpPoi0q4RwOVJC45oa3Igs49qRcq8bsFfbryjRoxR86kSM
	2ii5rDMgPR7tIcuDJKng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1r-00000009Noa-392m;
	Tue, 08 Dec 2026 15:22:55 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1Z-00000009Ndo-0BsL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:22:41 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3000609b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743356; x=1797348156; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=mDQeWkGHzFYLoR570orXLjmMEmwJmSj7RBn9HETKZMD0daC8Y8tEZ+7JaIf3IgXvnk
         ky6KrwK8QwxGLkP2aJkWCJGyGoqyMybCNqStZSVgByimF2/RWZ4zwPTDDjniLTGCciXj
         bKGwgmvmTDFH0n5zk9mOtAkc0tWqIfCS4FQvv9gptrSVhYdjvC58++Jsg6MQ8qOeS9Pp
         b4WjnZnPO2gXPiyUFebEOF/JjZcRQvJ7rOZBsFiu7QIpPjzQSOLnc+YRQFzUWQSBSOjA
         BzQ7hw9CGmOmc0A56dszN6KULO47CiYbdXlSRBgjb2FiG5WNFPQtMODwAKbVmysXaHKK
         tFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743356; x=1797348156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=Z70aB5Y0wUbsUvUC4BBQiJDlX7rPnaViyfhEBaiyR/PoWh4hhW8m7VkoD3DYLAdA75
         z9uYiYBUWh+1LUSzuANDpIXMfIiXE/sPppg06wsq0drU0zJ9VCOLc4QnnL0hTZkxGCKD
         WOLAPMi74PsdmbW04PTm+iLh4zL5q1NPV+vHJ8oN/NtOKnDU4EYn4B7gL2ooia1t7hVW
         j6P3eEO9AfwdrdEQUuTmmEx0BoQSPNIFsfpIyGuSkvJLYhdGMQSrLuNWizsHW3FFot6K
         7DqjPBT3stbb3oibe4VgZ2zj3yVxC3eClbqM1KY6lH35pV3OJu6g5Eif18Vxw4dQtWb0
         ifZA==
X-Forwarded-Encrypted: i=1; AL+hErECgQaOs0Zp9hVA6IVCX1PqJPw1FCeH3PrVwb6JlM+b8qeGUNb0N6hRCwMKO4WmE98L7tTEhZ53QCbCjVvJ1FTn@lists.infradead.org
X-Gm-Message-State: AB4q+uGXqdGwGvJvkCyCkEEJtaMZ5wp9DoXzgs56RX9ale7ONcsl/fVl
	rMwkbyx1ta7GV4N/4zddQ18XnhZKIEZSJwmrT5Sn5AdfrnNpdlJoeBe+
X-Gm-Gg: AZFdTZcBOGmbQ1yXzRIdFHfKKQrRVglNrO/L6LKPjctspyaKorvIEH81f+9bXDTzFQD
	Fz9qK71LDxiYCwzgBtZXpGhCK54EOHEKpiLna1oGBc72EIrqa4koiesDMVlSfaBEvPhyPVwmJvA
	fOHHbZKYWYFPB0NaXwvuOdXUuNOqLJGJe9aAgl6M0l5+/f7jziA2ubn6bEFIx9rwLn9oKZ7bwOj
	bzIOzPDhb+s6sjaP3AFSGIauaRN/Zz8mmc5SS7+W7Cl1HJKbyf7+T2bmU1z7zHDhMV5d2IP2MLB
	OY9MfV+ybrO3l0I5Zv6eyM9RYG1uCg1bKF13WIiLBOpDqCcwFCjmQdHvOQkcn2AV/5GhLzLgapZ
	7qbF4FNr1MfZBJGJRdZMRkCDtbE0eJSrLtRH1Y9iQqN2aJp1/HIa8xvz+1GGuzs+WuZhQZ8rRdR
	GnzuDOegAV6v9++HBlag/yDdVHpzZNz8OU7uepov1dAX1eB/dbQpyoziHuIacSZGarLsyh3m2hs
	LBrBrDITETNL/Cr1AwMEiYPwa6NinOUujIjthg/C8rrrBgyWAGA3XaRLDzUlTwBHLrxfcVPtn6n
	F2zMi1frgEpLsHdp9ynhlKAd6K3eN7s=
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr13029281a91.39.1796743355874;
        Tue, 08 Dec 2026 07:22:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:35 -0800 (PST)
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
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 22/30] dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:39 -0800
Message-ID: <e4139d4807af2c7d81ed73794134080f6602650e.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072238_920107_0E658D50 
X-CRM114-Status: GOOD (  12.82  )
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


