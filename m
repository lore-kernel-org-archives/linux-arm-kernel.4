Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED27606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qD2Tk46N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LE7XurKr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=; b=qD2Tk46N58Koiq
	jpKJGSy+1OGH/dSx9sFKQWVszNLHw/8M9+QwwKJizi2UDH7YelCa/MMWeVC6GH0D4mKEgDwhYdcn7
	rsZh7JVZMdkc1gncdL6akY9ebR/T0HKbA5L8jl2xoXeBzYQGD6MsZXw2isln6J9oFZSeJnh12eAGn
	PfMp8Cp45KgBkQ5j3U8fuKnjMf68xB/iwGI/5qjw6o4yOn2HTsWK0TEjLAcV8r3yazMpKoQfo9QG/
	mowjL5PF7w+y6eXE+fredVxDJZTw3c6t8751MtkeR9IjKZ1hV++d0E1brfoglB/IVTebUgqWLirpr
	WWVH+0jWPrajFiE8p8/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmT-000000047FF-3oQy;
	Tue, 29 Dec 2026 15:06:29 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYmK-000000047Cu-2Qnb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:06:25 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so2842682a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556780; x=1799161580; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
        b=LE7XurKri53hslcNjAokdF7eEpopHVfN+ACDePi3wiR9lqNnuKVoqbtWWMkSmgXIdM
         gJeuPzT73Q8F7gIJBUQluhGC8udBC1qQ2Y9/k0qCh5SSa4GJpA4KPGuKZ481uqVWM2Pq
         ECPRTP7cG+2nUNLLeZPIrxFKGZJ2IpYSbHFT9X57mPhWS4YwUD6B69y+zae2eH9VmVnS
         0CWDb4oFGsw7Yu3pK/nc5N7stLdl//3S+jJGynWi2kcPVTFNxiQlOWHPv9hYB1FVnVwC
         /Y3gnf0+X5QghOkaeYNI10DMIBoqXO7gqoFNdPAwGvi/EqnqhGQcRbtPRqMh9ilDeoB/
         WauQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556780; x=1799161580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
        b=Ce8rxEHwZ4BRHqr/2inxiIlds86CHaNUv8yoSZ4Prk9QZ2b+9A4Gc8IgZloi6GR+gm
         bnzH0GbTU3872s2kqup/z6vb/KCx4obUHV9c+pugFye0eqsdDFUHEMaToTt09Ek27lpT
         LesVMvHlBtAE31T9bsDvYd9eRUVBVNn62iKnt2dRGmyLNwkeNBUyrlmdunMbK6okad+2
         DhwSWWkZ3H4kXwamxWH4ZqGC7x1vMokPyPFvJ0bJZPelHKQ2nE0x6vsauMSWCMEImTdO
         tN9R1JrNhuwS2BKrUxxXSboGryekhc/xIfx5vf3cQ3zBEhc0ohmrKXpg/P1mf3HumKrg
         esvA==
X-Forwarded-Encrypted: i=1; AL+hErFQfnX2Q4xRvu7B1IrlsZVPcysGkqhtVbjxc2vdIkBXgiH0V+viuw51BKYBKO9Y/KdTN1Gb5CA3W0VVwxOVG9Fc@lists.infradead.org
X-Gm-Message-State: AB4q+uHtT17GpDxQ8KnFKEJT7PiIFvlK3fvF7T+GjdUfo7GNuegczinD
	e3L40Tn2W/g1RUBL6ywq482y1sokDq15LQbLFxoIpyF5FuFGJlv05A/nHSEp/A==
X-Gm-Gg: AZFdTZfFGafsDsnK8u7UXv1NiOIlZugxPUeBzmZW2stKl9KIPV6hpMs5iBsIR8dHrc1
	Z2pidZ18qVogbB73QF6KqKbGhisxsE/g7OfqRVcbsguK5MUop39J4WkKiXVrDUbXE1HYjbP6AYW
	hDW/ettF4JzDR4DQ6US6Bfe7XXM64FTQOJG6379x2Dtj6njb8yJ04UfdRZQcvbqW2b5Q9j8/p0F
	4fZsVuBHIp0FXGjCtunfVOsQ/LSBGfETDoRUgxuuJcX9+F1DSkAkjpIc5LCZveZ211U6SZQmTYc
	9qw3WmeRRMuGezFdnp4ghU3gyobtP61E4sVDBqNkZsODYD8Cj0rrDc/KXciifXZZAOBsU+Z/znh
	vRSr9A/AkbdE9TZSSv9Mlo2kOzYAlTAZZLfGZ4j3vVmvwiKrgMI4ne3P+OKkcW6qLVWwZLj8wK6
	Owj8+5QSHR0XRqeQaz/FLk3vTe+icsC+ShY9mbZCKh7VQlpRqSc+4ADmuSk9ngY8LDBIWY3yyyx
	YSpk5XK4MVHne090F6Qn2o3whheQPfurGR3P2eTaCvAiUkyKWHpLV1CEvaOxudIItU3nF1XJdeZ
	D6Xri5I5T/jEmnRJ9Rmp3J5dTU4Xbfr89byZ7mMoJNXwGeQF2qBJxTGSzFEWAnZ4NiRK8Qwh
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr16844858a91.37.1798556779741;
        Tue, 29 Dec 2026 07:06:19 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:19 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Suraj Gupta <suraj.gupta2@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 20/29] dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
Date: Tue, 29 Dec 2026 07:03:52 -0800
Message-ID: <cd1fe4ede79495a14a5612d68db150ed09ebec8d.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070620_628551_B42B29B1 
X-CRM114-Status: GOOD (  15.91  )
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

The MCDMA interrupt handler scheduled the tasklet with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). Set up the
channel BHs of MCDMA devices with dmaengine_init_bh_hi() to keep that
priority; the MCDMA handler is the only one that schedules them.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index 69f61ba1652bd..5cc15b9d06b0b 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -417,7 +417,6 @@ struct xilinx_dma_tx_descriptor {
  * @err: Channel has errors
  * @idle: Check for channel idle
  * @terminating: Check for channel being synchronized by user
- * @tasklet: Cleanup work after irq
  * @config: Device configuration info
  * @flush_on_fsync: Flush on Frame sync
  * @desc_pendingcount: Descriptor pending count
@@ -458,7 +457,6 @@ struct xilinx_dma_chan {
 	bool err;
 	bool idle;
 	bool terminating;
-	struct tasklet_struct tasklet;
 	struct xilinx_vdma_config config;
 	bool flush_on_fsync;
 	u32 desc_pendingcount;
@@ -1230,11 +1228,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
 
 /**
  * xilinx_dma_do_tasklet - Schedule completion tasklet
- * @t: Pointer to the Xilinx DMA channel structure
+ * @c: Pointer to the Xilinx DMA channel structure
  */
-static void xilinx_dma_do_tasklet(struct tasklet_struct *t)
+static void xilinx_dma_do_tasklet(struct dma_chan *c)
 {
-	struct xilinx_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct xilinx_dma_chan *chan = container_of(c,
+			struct xilinx_dma_chan, common);
 
 	xilinx_dma_chan_desc_cleanup(chan);
 }
@@ -2128,7 +2127,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_hi_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2187,7 +2186,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2919,7 +2918,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
 {
 	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -3010,7 +3009,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
 	if (chan->irq > 0)
 		free_irq(chan->irq, chan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 
 	list_del(&chan->common.device_node);
 }
@@ -3340,8 +3339,11 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 			str_enabled_disabled(chan->has_sg));
 	}
 
-	/* Initialize the tasklet */
-	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
+	/* MCDMA completions are timing critical, keep them in HI_SOFTIRQ */
+	if (xdev->dma_config->dmatype == XDMA_TYPE_AXIMCDMA)
+		dmaengine_init_bh_hi(&chan->common, xilinx_dma_do_tasklet);
+	else
+		dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
 
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
-- 
2.43.0


