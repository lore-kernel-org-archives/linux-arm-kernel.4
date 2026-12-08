Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9D0606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FPBS+FV2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dChLTUbg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=; b=FPBS+FV2mSF6Vy
	bftD/FW1jkTGgmya+/VFKwSLBCCugI9ZucgwWCZ35oD6iMvsh/fRjPhG1jMeTM/JolBKv4HzH3Vnx
	PA0FnRxAUHdqvns7/50qW11PpaH6oMwyfMmX5al9fPDjlE3YmV42TG1c6WrVkp9y9eE2EmDYr8V+M
	kDFvMltzynI+Xd17aD2FQ56qKd3PnKAJVFg7SsNlUZfnL4ZPQrujcNWX+vGmyCTNUNoufokhPRm01
	1WdCQkb8XmDVvNI9pRCp9l+0CF9d5q+fw3+hXVm5UaegneQ0r+UyNJA56o5bYWnqkXm8mHiiqqMck
	pCd1aRdAJWvtWFDnUT1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1m-00000009NmV-3tIH;
	Tue, 08 Dec 2026 15:22:55 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1R-00000009Naf-1L05
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:22:41 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3000487b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743348; x=1797348148; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
        b=dChLTUbgNGwzMTG8LBlxTl+vWThNps+SU2CWTH6+r6R3LYNpswnk6lEeHfBd4icai9
         XCu2ZufUeYaqbP7IcRUuR94u+Q1a+Pw7uUjfEizu43s82XPgK0GH651/NelAM6hE+KGX
         pMD4ZoV3RqlQrxiBpK7/+l2yDOsqnbasf3lm11d3hPXCZHZShxQ9ZoQQ7dTJqyP2U1NH
         DnCXcTAWVvK+oKb3MNHZV65DUMJUjxnMkhegGK9mGW/htLgauchvGnJf1qCvucsE90Mu
         /GgzVQFFk8Vcuf5pQRTF+Pb5nF3OGv4VwNAzyZLylakUN4LvNhj+qy63f+M71X/k4Qjq
         f+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743348; x=1797348148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
        b=ILqHbYyq7QYv4NZOkjw6QksqvrRsaf/SQ95tsL/4vdkiRuhXLeot+lqns+iMfHRq+X
         kKLVUHvI2+pyZbigrAiVLP+XUK5j2vgBRwJx5mph8yfuSyD8kXc4tWTNagatIfGiDdsn
         W/BBpRkV7IXa96mvMWNiZ7eRnwkdOiUdzR6CyTbWOoQBi2HhOvIJ5aPEAfGl3lAV+UYw
         b1Iebzwyo38HQkdR16KrNqc+E457APIw+daQsIOOlEUf7osBrdr9rREg7L5EiMJiDMb7
         k4pW2oj46NodaVy9LM6PToXn7pDAnmnhHPFDzv0jBsVqEX5ybc+NJSLo+xuE9Kk8rarq
         Uf2Q==
X-Forwarded-Encrypted: i=1; AL+hErFf+THCHWWH4JS1f2taTop4QB7lVqTq88j1hEXBri5Vr4w2n04K7tcpduCW64ewzeNZWCKOW9Lw/bP5MBwikXzo@lists.infradead.org
X-Gm-Message-State: AB4q+uE1xybvbrklYPzJkwV/5j3YQcruQ8aGtmvm21lnmsGV+sDClfpL
	02Hg7Bo1jYP4QrZZq7q64IrhRCJ/pn/e1dgVTFeHfcgzaHhaAm+alC3L
X-Gm-Gg: AZFdTZeLwVymzmQNaUFqyunSZwmdWynbxZSjlm/Zz3/pfCxqKegIE8LAOBWy/a8fVhY
	NurS0LR+VIY0toVPh2jz5ondsHEUFVAecqbkFg35wprkkQxdmU9sfzAqDiPamp02q8mHU3COs8Y
	sy6VMPYjpPH/P4KYQ9VAsvFcN/e5EMV8CSdUc2sYO10I++sZzjic3w0b5Q2uBx2KDXjel7MTZRJ
	UbzEgc/xAR739z3BKSvwUFd1M8hSyoqcolfuf+csKVJY2ikRJKnR72LuDkZMpUbJSw2wUvExsy7
	sOVRk058RZLEw4ePk4EMRixhAbRdCvwnvJ8BFjz9PbP35sK0QsaGaQ83lFTIokmKQ7CQ6FU/7ur
	Dih37i86JyYCIectKOnvfkIq33UG8hGpdGnPUpVnkUu1ykzZJ69cQAzk0euTmqYFk9xuYd7IMpH
	Ms0RbzjMUAGj2+uE60npAPbM/9/s0vZWxBUTzATrckPxveXDjidk12okZ0GtysqlLz5XahhLBvt
	RQGFnDOD4u6kU+gtqcTHKWm1SxTU61HocWW8BtRgvozZ/oMekyDmTwh9eNnh5lgZ+SDQYO/ZKso
	wqcBSacDvGh4LqbjPet2BGxwpmheXyA=
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr13836484a91.34.1796743348437;
        Tue, 08 Dec 2026 07:22:28 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:28 -0800 (PST)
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
Subject: [PATCH v5 20/30] dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
Date: Tue,  8 Dec 2026 07:19:37 -0800
Message-ID: <f3063f537308e316cdeace9b85f2835cc9735c53.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072233_426178_A420D4D0 
X-CRM114-Status: GOOD (  14.34  )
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

The MCDMA interrupt handler scheduled the tasklet with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). Use
dmaengine_schedule_bh_hi() there to keep that priority.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index 0336941d40958..0834a167124bf 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -414,7 +414,6 @@ struct xilinx_dma_tx_descriptor {
  * @err: Channel has errors
  * @idle: Check for channel idle
  * @terminating: Check for channel being synchronized by user
- * @tasklet: Cleanup work after irq
  * @config: Device configuration info
  * @flush_on_fsync: Flush on Frame sync
  * @desc_pendingcount: Descriptor pending count
@@ -453,7 +452,6 @@ struct xilinx_dma_chan {
 	bool err;
 	bool idle;
 	bool terminating;
-	struct tasklet_struct tasklet;
 	struct xilinx_vdma_config config;
 	bool flush_on_fsync;
 	u32 desc_pendingcount;
@@ -1173,11 +1171,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
 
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
@@ -1979,7 +1978,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_hi_schedule(&chan->tasklet);
+	dmaengine_schedule_bh_hi(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2038,7 +2037,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2740,7 +2739,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
 {
 	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -2831,7 +2830,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
 	if (chan->irq > 0)
 		free_irq(chan->irq, chan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 
 	list_del(&chan->common.device_node);
 }
@@ -3161,8 +3160,7 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 			str_enabled_disabled(chan->has_sg));
 	}
 
-	/* Initialize the tasklet */
-	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
 
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
-- 
2.43.0


