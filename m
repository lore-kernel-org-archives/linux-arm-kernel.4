Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1DF606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JyBIfEVv;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Rxcp1Ccg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T/PpN5rEGHCxAADAePMkqmsi3bxQKmowOGYrUYfWDws=; b=JyBIfEVvJI9lka
	Dw3rj2FRw3wVzImmh2evIQJ5Mt+yd3sbm2a1veb4x4aGBkTu+v7sixnO7Xw7p3R4RzUaI9qxP2FyN
	lL6WQovUXmsru+ln4HeM8zM8SPI4GzGG5127rWxcBkgjjPMGH2e+i83kSzPO/CNsIIlbvRRQKfdSW
	IngPqywqL0OHB7+wsN9FMNCBwfd0fOFBdBF/BIUsUoEeC+5Q1xsQ6IWfERAjCJgIo5ERN+8wv/nwc
	Pl/iwxuJx/DxClfJ9X0USi/dEbFYFuHL8hNpmL/iOPMNoR8zNxoeGMeM+GM8cESvumd3ngJOm97C4
	0gwSjmX3WfomN+dsaEMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqTh-0000000H6mN-1UYi;
	Fri, 11 Dec 2026 02:35:21 +0000
Received: from m16.mail.126.com ([220.197.31.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqTe-0000000H6ki-2CYE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:35:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=T/
	PpN5rEGHCxAADAePMkqmsi3bxQKmowOGYrUYfWDws=; b=Rxcp1Ccgj/tVgs3zRq
	1eYGNNBM6cHHykWUIGlwvNGkCc0WdCnxs+nXEw+4tbtg0lIHd1ISJqMXPP4966rG
	UnNwjK4DICM2lFboSgkz5x9d1oVYBRUVAu71rWqPVLHCbRt2ys4bqi7os0Xy16DY
	H6bjan8KVOVxnrIIOGKLg9dWw=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3n4BLYRtrmuIaFA--.53989S3;
	Fri, 11 Dec 2026 10:34:51 +0800 (CST)
From: XueBing Chen <chenxb_99091@126.com>
To: Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	XueBing Chen <chenxb_99091@126.com>
Subject: [PATCH 1/1] pinctrl: single: Allocate context at probe time
Date: Thu, 10 Dec 2026 21:34:51 -0500
Message-Id: <20261211023451.188805-2-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211023451.188805-1-chenxb_99091@126.com>
References: <20261211023451.188805-1-chenxb_99091@126.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n4BLYRtrmuIaFA--.53989S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4DtF4DGFyDKrW3XF1xuFg_yoW5Xw4Upa
	n3AFW5KrWUJ39rZr1vv3WDZFy3Cw4Iq3y8Cryvk3s5Gay5CrZ5JFZ5Aas0qrW5WrWkuFy5
	tF40q34DA3WUJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRiNVPUUUUU=
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBqAsM0WsbYUtyowAA31
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_183518_936500_2F8151FB 
X-CRM114-Status: GOOD (  13.19  )
X-Spam-Score: -1.8 (-)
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcs_save_context() is called from the noirq suspend path. In this
context, the memory allocator has already restricted I/O and filesystem
reclaim paths (see kernel/power/main.c). While GFP_KERNEL is not
strictly illegal here, allocating memory at this stage is fragile and
can abort the entire suspend process on failure.

The buffer size (pcs->size) is fixed and known at probe time. Allocate
saved_vals during pcs_probe() instead, using GFP_KERNEL. This moves
the allocation failure to device initialization, leaving the suspend
path to only save register values.

Use devm_kmalloc() instead of devm_kzalloc(), as the saved register
values are always written before being read during restore, making
zero-initialization functionally unnecessary.

Signed-off-by: XueBing Chen <chenxb_99091@126.com>
---
 drivers/pinctrl/pinctrl-single.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index 10f52a7a5..b0dcdabbf 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1631,7 +1631,7 @@ static int pcs_irq_init_chained_handler(struct pcs_device *pcs,
 	return 0;
 }
 
-static int pcs_save_context(struct pcs_device *pcs)
+static void pcs_save_context(struct pcs_device *pcs)
 {
 	int i, mux_bytes;
 	u64 *regsl;
@@ -1640,12 +1640,6 @@ static int pcs_save_context(struct pcs_device *pcs)
 
 	mux_bytes = pcs->width / BITS_PER_BYTE;
 
-	if (!pcs->saved_vals) {
-		pcs->saved_vals = devm_kzalloc(pcs->dev, pcs->size, GFP_ATOMIC);
-		if (!pcs->saved_vals)
-			return -ENOMEM;
-	}
-
 	switch (pcs->width) {
 	case 64:
 		regsl = pcs->saved_vals;
@@ -1663,8 +1657,6 @@ static int pcs_save_context(struct pcs_device *pcs)
 			*regshw++ = pcs->read(pcs->base + i);
 		break;
 	}
-
-	return 0;
 }
 
 static void pcs_restore_context(struct pcs_device *pcs)
@@ -1699,13 +1691,8 @@ static int pinctrl_single_suspend_noirq(struct device *dev)
 {
 	struct pcs_device *pcs = dev_get_drvdata(dev);
 
-	if (pcs->flags & PCS_CONTEXT_LOSS_OFF) {
-		int ret;
-
-		ret = pcs_save_context(pcs);
-		if (ret < 0)
-			return ret;
-	}
+	if (pcs->flags & PCS_CONTEXT_LOSS_OFF)
+		pcs_save_context(pcs);
 
 	return pinctrl_force_sleep(pcs->pctl);
 }
@@ -1847,6 +1834,12 @@ static int pcs_probe(struct platform_device *pdev)
 	}
 
 	pcs->size = resource_size(pcs->res);
+	if (pcs->flags & PCS_CONTEXT_LOSS_OFF) {
+		pcs->saved_vals = devm_kmalloc(pcs->dev, pcs->size, GFP_KERNEL);
+		if (!pcs->saved_vals)
+			return -ENOMEM;
+	}
+
 	pcs->base = devm_ioremap(pcs->dev, pcs->res->start, pcs->size);
 	if (!pcs->base) {
 		dev_err(pcs->dev, "could not ioremap\n");
-- 
2.34.1


