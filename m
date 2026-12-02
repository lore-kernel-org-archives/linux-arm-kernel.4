Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A540C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YxzUU/pW;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aW57yOgf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XTBD0f9iOC54+RJmXvMLURutRcsRQSvk2LFyT8LGOgE=; b=YxzUU/pWclRbGomjziVmcs6WTT
	Fo2fjVqSoj39zLQs7cspFhUByX2uHMZDI+SeGueLaDS23JaXmkE4I9+Jm11KWjo4AAUFJYcw0KAZg
	6BrT+6jY9Ki02h93GshzrwPLEVJPFz6oO7IYR1j6qRSAMJGbC0SRnCK73Za6xkdTbYKvxdLoq4RNf
	i1vwF8pZ1eOnN2ZJB60P/Wao7eBTxddvvfdLyEsy9mCtiFmjuJibkuXT+aHiXTMd/r0dqjYQq/1/R
	wW6zqbZoL1Nx6PJsrhN+BQ83cFYdZDU3YzIphYyot4YzKC3Z58Ji9v6LXnMrY+Y1IvvSrKFnWtMIv
	ohK+EVtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiX1-0000000BJNg-2HHd;
	Wed, 02 Dec 2026 11:29:51 +0000
Received: from [101.71.155.101] (helo=mail-m155101.qiye.163.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiWv-0000000BJKe-0D9k
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:29:49 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c0574;
	Wed, 2 Dec 2026 19:29:38 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: florian.fainelli@broadcom.com,
	tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	radu@rendec.net,
	cernekee@gmail.com,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on probe failure
Date: Wed,  2 Dec 2026 19:29:37 +0800
Message-ID: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa236846e3b03a1kunm933d63c957fb2a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSB5LVkNNGEwYSEgdTU5OGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=aW57yOgftKodcfZXfbjHh0k5eVZJpkfMTbikgCTArpC8a8VGUNkmslt8unxfF4ebjXAN79N89RUEGtWIf9Yhion1JmOEL9iHS8qKCsJ34ymqNAeV8WOeGvDu+1u5e2U6DbnKPlSI02nEzS4CSHgpTavsgsrdpt4QjePemIn7mvU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=XTBD0f9iOC54+RJmXvMLURutRcsRQSvk2LFyT8LGOgE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_032945_753563_01573A25 
X-CRM114-Status: GOOD (  10.92  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IRQ-domain creation can fail after the per-CPU parent handlers have been
installed. Freeing the controller without clearing those handlers leaves
them referencing freed storage.

Track each installed parent IRQ and detach its handler before releasing
the controller. Also unwind partially initialized CPU resources.

This issue was found by our static analysis tool under development.

Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 interrupt controllers")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/irqchip/irq-bcm7038-l1.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-bcm7038-l1.c b/drivers/irqchip/irq-bcm7038-l1.c
index 54a8557ef557..5cf1fd8e8b3b 100644
--- a/drivers/irqchip/irq-bcm7038-l1.c
+++ b/drivers/irqchip/irq-bcm7038-l1.c
@@ -48,6 +48,7 @@ struct bcm7038_l1_chip {
 };
 
 struct bcm7038_l1_cpu {
+	unsigned int		parent_irq;
 	void __iomem		*map_base;
 	u32			mask_cache[];
 };
@@ -267,6 +268,7 @@ static int bcm7038_l1_init_one(struct device_node *dn, unsigned int idx,
 	if (of_property_read_bool(dn, "brcm,irq-can-wake"))
 		enable_irq_wake(parent_irq);
 
+	cpu->parent_irq = parent_irq;
 	irq_set_chained_handler_and_data(parent_irq, bcm7038_l1_irq_handle,
 					 intc);
 
@@ -408,7 +410,7 @@ static int bcm7038_l1_probe(struct platform_device *pdev, struct device_node *pa
 			if (idx)
 				break;
 			pr_err("failed to remap intc L1 registers\n");
-			goto out_free;
+			goto out_unmap;
 		}
 	}
 
@@ -440,12 +442,18 @@ static int bcm7038_l1_probe(struct platform_device *pdev, struct device_node *pa
 		struct bcm7038_l1_cpu *cpu = intc->cpus[idx];
 
 		if (cpu) {
+			if (cpu->parent_irq) {
+				irq_set_chained_handler_and_data(cpu->parent_irq, NULL, NULL);
+				synchronize_irq(cpu->parent_irq);
+				if (of_property_read_bool(dn, "brcm,irq-can-wake"))
+					disable_irq_wake(cpu->parent_irq);
+				irq_dispose_mapping(cpu->parent_irq);
+			}
 			if (cpu->map_base)
 				iounmap(cpu->map_base);
 			kfree(cpu);
 		}
 	}
-out_free:
 	kfree(intc);
 	return ret;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

