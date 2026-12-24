Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16748606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bbQl7fj4;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=a6S6dlma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/0tU8R3SFGSGruSoQMTxzPTunafQFgEU6UXPwJyO86Q=; b=bbQl7fj4RqIlG2
	Sh64WgDI9kj4H9neZNYjyQ3VfaSFmYoa5+R5mheM7s/GKZX0JHv2LUJO2r90NMrrLymTrCYf6sKWZ
	025WzvFcqwLOuSzold4xqJjmjHvGuHm0QhmRhIcQo2hmdrzNLGzJyVvfvML/cW54GaHQB0eQHcRkN
	Ml8SW+OZfyKEytGRDoYrA5xIxFt5cunmG+I9P5He5JicGHW4dzkVVABdAKIvCaHyk78GOea1UFZ42
	sRTS5cQ9r7Hrq+yeeyAr5cZA4nW+s8jgkFZxpi0rqvpyW1zGVN8mtpTOy7RvvAie78RPHvPQEgEjo
	c2b+k04lqWuRAzbydyjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjf0-0000000FGYM-30O5;
	Thu, 24 Dec 2026 14:19:14 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjeg-0000000FGRD-0otE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:18:56 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e34;
	Thu, 24 Dec 2026 22:18:47 +0800 (GMT+08:00)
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
Subject: [PATCH v2 3/3] irqchip/uniphier-aidet: Prevent manual unbind of the platform driver
Date: Thu, 24 Dec 2026 22:18:41 +0800
Message-ID: <20261224141841.1265627-4-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b31e803a1kunmf4c5a2541d69b9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQkpDVh8ZTEJDTkpNQk9MGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=a6S6dlmaDOs0d2Ohn8Bcd/9+8LvDLivAnNfkwz5Lh/0bTnFRnBzOtvw0JjgNKmFYgv5j4thSekIniW5Qm4JA3uAr0sVf6Ryw6FOoJwAIglSLiYp+9WrR3rLsGWemDaw+MOcCWbP0pV2j2vl1Qrbe+D4eJIWD05KLRkNh3qbW0a0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=/0tU8R3SFGSGruSoQMTxzPTunafQFgEU6UXPwJyO86Q=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061854_481073_758E6459 
X-CRM114-Status: UNSURE (   8.97  )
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

uniphier_aidet_probe() allocates its private state and MMIO mapping with
devres and registers a hierarchical IRQ domain as its final step. Since
uniphier_aidet_driver is a built-in platform driver with no teardown
path, unbinding the device via sysfs frees the device-managed state and
unmaps the registers while the IRQ domain and active mappings remain in
use.

Set .suppress_bind_attrs = true to prevent manual unbinding from sysfs.

Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Set .suppress_bind_attrs = true instead of calling irq_domain_remove()
  without disposing of active mappings, as suggested by Radu Rendec.

 drivers/irqchip/irq-uniphier-aidet.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-uniphier-aidet.c b/drivers/irqchip/irq-uniphier-aidet.c
index dca3c6003539..42e518ef9652 100644
--- a/drivers/irqchip/irq-uniphier-aidet.c
+++ b/drivers/irqchip/irq-uniphier-aidet.c
@@ -246,6 +246,7 @@ static struct platform_driver uniphier_aidet_driver = {
 		.name = "uniphier-aidet",
 		.of_match_table = uniphier_aidet_match,
 		.pm = &uniphier_aidet_pm_ops,
+		.suppress_bind_attrs = true,
 	},
 };
 builtin_platform_driver(uniphier_aidet_driver);
-- 
2.43.0


