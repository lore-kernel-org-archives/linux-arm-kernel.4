Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114F9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=an/ef/Kv;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OKXii5wg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+8o05O6LhHCzazE82AN5kpExYv/7lD7/vx+3y4csg50=; b=an/ef/KvWLGGNx
	/QsWX9EMvFY2K4oiniM16oJ0f0gOlrlF/wK47xk9IN+QeUkedBwUSSWnLGeR3r89LBHVgPZsIhFGt
	H4xohtER4/VBcl/1E/qKMl1sXVZZfGHJbsvOZB5aGAk0JB2OXQrwSC4TZTpg/hJdfQ5kLR5W2VsnQ
	x+quobP5khLI+FHVR99INCjfbGRn/izY1k7E1ZUMw4x70XONs/e1wFmiUrdlTC/jh16clMSXJXskY
	1WcW2qdIQUFoWzryWLCD6cUNooJhI4wHMcYc7/Crfhc3dmoMQ80coYZwz123UbqqScz4tJa8R/voM
	CrZ45kp3fZkAZoqWpcjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjej-0000000FGSQ-1aHJ;
	Thu, 24 Dec 2026 14:18:59 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjeg-0000000FGR7-06wU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:18:55 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7224666ca;
	Thu, 24 Dec 2026 22:18:44 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org
Cc: radu@rendec.net,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 1/3] irqchip/ls-extirq: Prevent manual unbind of the platform driver
Date: Thu, 24 Dec 2026 22:18:39 +0800
Message-ID: <20261224141841.1265627-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b266603a1kunmf4c5a2541d69b3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGR9JVkpJHkIZSh4aQxgfQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=OKXii5wgcoyrcVNGXzzy1LQv2028hKM9v/UEbI6UpY6Iu1O/g+hN7T2haVAtnm5t0bRS0rgc6udjnc0nA0fqdaJCrTPx3JceGaPc28bpGHKWv6kTpR7xUYOmLx2auI8yG8NqDJNSUa4vtbCnEI+uVkH/Mhuor4DibWfwBbywkRs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+8o05O6LhHCzazE82AN5kpExYv/7lD7/vx+3y4csg50=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061854_259696_1546D178 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ls_extirq_probe() allocates its private controller state and register
mapping with devres and creates a hierarchical IRQ domain as its final
step, without providing a teardown path. Because ls_extirq_driver is a
built-in platform driver, unbinding the device via sysfs frees the
device-managed controller data while leaving the IRQ domain and any
downstream mappings active.

Set .suppress_bind_attrs = true to prevent manual unbinding from sysfs.

Fixes: 05cd654829dd ("irqchip/ls-extirq: Convert to a platform driver to make it work again")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Set .suppress_bind_attrs = true instead of calling irq_domain_remove()
  without disposing of active mappings, as suggested by Radu Rendec.

 drivers/irqchip/irq-ls-extirq.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-ls-extirq.c b/drivers/irqchip/irq-ls-extirq.c
index b791cb03a44a..1addcebad0bc 100644
--- a/drivers/irqchip/irq-ls-extirq.c
+++ b/drivers/irqchip/irq-ls-extirq.c
@@ -225,6 +225,7 @@ static struct platform_driver ls_extirq_driver = {
 	.driver = {
 		.name = "ls-extirq",
 		.of_match_table = ls_extirq_dt_ids,
+		.suppress_bind_attrs = true,
 	}
 };
 
-- 
2.43.0


