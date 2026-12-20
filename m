Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A68606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3MFeeyaG;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=UTw6dAam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZPOnazBGM1moM5qRP0vWuGhs/8S0X0zCPKG/mrja5/4=; b=3MFeeyaGybekNiZBbt0cdel/Nx
	lpr4dDfSmUkxQ830qvIOf+KxjHpkqXmvgWFt0OXSbQiFyu/hLWaclfb+gMLuFjUJO++Lkv6l8B6c9
	ZwUKgjSCYNdkSqTDUA/tOHEYU4vUpZeHOsVMilYAMOQEFvFQGmMaD2HiaGqGFyy7Bvo2d3Q2q59Wo
	fp8AKr38k6wcYKuyuv6LnKJr4awdzWqtRXrXkuCyG0khtHBBroyZZIb/fhZGPGqEgEzsvlaEdesoS
	u2CzjilZFpdJoUttjxNZtdIciv23M5F/40INFCdgpokYl3k5jHdc5TPykx6q3gFHw5fPAqXQNXe4f
	c7FpTjNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHBY-00000006Glv-3plw;
	Sun, 20 Dec 2026 13:42:48 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHBW-00000006GlO-0svG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:42:47 +0000
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925bbe4;
	Sun, 20 Dec 2026 21:42:40 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Frank Li <Frank.Li@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	Robin Gong <yibin.gong@nxp.com>,
	dmaengine@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: imx-sdma: Protect sdmac->terminated with vc.lock
Date: Sun, 20 Dec 2026 22:42:40 +0900
Message-Id: <20261220134240.4173463-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa293b0b21803a1kunmb588bb82b4d85
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUsYVk1KGEgaTBgfS09IQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=UTw6dAam5prl1i+WaPTl9y9vTdIyo1d+tdtdwqYiYXAhYQCbnewH3ayK418LOWA1GuVT/0rq1eheu5Ergzn3Ekiz0R3v9MRrUMzqopB1+pounr69TNLSrEitcRXZuHgIFGITEenL+RR3CL4mGSgMnW1W3rxReALzIAf/DI/CqO8=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=ZPOnazBGM1moM5qRP0vWuGhs/8S0X0zCPKG/mrja5/4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_054246_606543_D99D4F72 
X-CRM114-Status: GOOD (  10.50  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sdma_terminate_all() holds sdmac->vc.lock while splicing descriptors
into the persistent sdmac->terminated list and scheduling
terminate_worker. However, sdma_channel_terminate_work() passes
&sdmac->terminated directly to vchan_dma_desc_free_list() without
holding sdmac->vc.lock. If another sdma_terminate_all() runs
concurrently while the worker is freeing descriptors, both paths mutate
sdmac->terminated simultaneously and can corrupt the list.

Splice sdmac->terminated onto a local list under sdmac->vc.lock before
freeing the descriptors outside the lock.

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no i.MX SDMA hardware was
available). An LLM assisted with this patch.

Compile-tested only (ARCH=arm64 defconfig W=1 build of
drivers/dma/imx-sdma.o with Clang 21.1.8, zero warnings).

Fixes: 4e2b10be1f4f ("dmaengine: imx-sdma: add terminated list for freed descriptor in worker")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/dma/imx-sdma.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 749f1fe779075..304a2a484bc16 100644
--- a/drivers/dma/imx-sdma.c
+++ b/drivers/dma/imx-sdma.c
@@ -1187,6 +1187,9 @@ static void sdma_channel_terminate_work(struct work_struct *work)
 {
 	struct sdma_channel *sdmac = container_of(work, struct sdma_channel,
 						  terminate_worker);
+	unsigned long flags;
+	LIST_HEAD(head);
+
 	/*
 	 * According to NXP R&D team a delay of one BD SDMA cost time
 	 * (maximum is 1ms) should be added after disable of the channel
@@ -1195,7 +1198,11 @@ static void sdma_channel_terminate_work(struct work_struct *work)
 	 */
 	usleep_range(1000, 2000);
 
-	vchan_dma_desc_free_list(&sdmac->vc, &sdmac->terminated);
+	spin_lock_irqsave(&sdmac->vc.lock, flags);
+	list_splice_tail_init(&sdmac->terminated, &head);
+	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
+
+	vchan_dma_desc_free_list(&sdmac->vc, &head);
 }
 
 static int sdma_terminate_all(struct dma_chan *chan)
-- 
2.34.1


