Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF3A606A698
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LU7U/Q/L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3f92la1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n+iCbFi2Q3tU0pvwM0OqKO29m5Kv17fGuO3vJdkJ89s=; b=LU7U/Q/LjWtye5
	lXlT5JliCBy5tqC1L58T3TGLlC+JUozJmHgPdduh+aKJGlcHnJuQu2GfU3/jH3hQdBwu7EbRWCE9o
	QO0s9pLYhMrKyCXnBKN+7Csn/YbYzqrz8VcET9WVbhrEm7X/YWkDuPG1HgP3Cl6E0hTGPx8ZuY5nh
	ZGbiYMEdZXsiO29Izb/ev8+ZhRB/AWonuTbjpFkSWUK44JNmioPyfi6VNcoZAc+LxjYvP3hqkWcp1
	dwsV7b6b4Ej0k2AggI0h+/DwjdRvpfwFEbhEXLfXpKj+1Lo7cJhRIRvvvioudN6lJ436VWa7ixBR9
	YEZ+gBq2g8cqmxgPEojQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc73u-00000001t7b-1PJl;
	Fri, 11 Dec 2026 20:17:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc73t-00000001t72-0OcJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:17:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30D8560098;
	Fri, 11 Dec 2026 20:17:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020267;
	b=NrtunLd3xHYb2UIJcZQV+we7akA8pAuq8sJ01Z1K+cu+42KMznN92SpjhQd28yAAE9OI
	 1MzKUTQKKRLn5ai76dU7emR8S5k4hSntsyKtHIE7jErrhJrwVly3LZuSjqsVASrSvKwv9
	 bT8aDM8bs+O8jYzB0SaPPGHGoozEzi0+IF1q17/M6HENRzcCcvey2MvwI+1P+fgfmxbeb
	 RrLMx5MWbqe7bB3kiF1yHx6Cu8mqI2euk1Fgjv3q9HDPTIIiJOGdJeI9lPbe8c/PoGNlG
	 cm7msEJjZc3mQJjI2FInZaUzaDHlBgQnFcA6dR296UaQhtYHupXZOCGR5j6pS/mdyCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=n+iCbFi2Q3tU0pvwM0OqKO29m5Kv17fGuO3vJdkJ89s=;
	b=R7gqGOzYPy+ferhJCTes6KERppFISq+lalCSu4xkDI6n5tDvvJWZQSvZYltGHa786DeS
	 2/M4urEeyS5mLtTEaf7i+gx41KQopwxVVsvHkfxQeCLmqIAHhB7eCeOLb2znWtQBgT1lW
	 37/HWXSIleLdMnPd2DgQ53xQ9+HOemOjY+6rLz/mwdG5XN+urVvhN21k5rqc15K9ytlWB
	 xyhSHF6UQ7ygAuJPs/awYUPfR+Tk9nkpkkHHvmB9L4plw3atfZ42pWII12e0zApQnmc4F
	 lOda5OasVKVtsA8b7GFuj/elD2eji+UYLADo4LpV4wMva3/J3CFptSY1KRSobmbSsrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 538D51F01563;
	Fri, 11 Dec 2026 20:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020267;
	bh=n+iCbFi2Q3tU0pvwM0OqKO29m5Kv17fGuO3vJdkJ89s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l3f92la1/Hls0cjoFB56ApQPsmlZBmOfTqDdxNTcYPo/rPJfZ8qHqD2P62Zh+xA5F
	 JsGHnsUXWCb4P1UjdOOFzuzb4Cthe//l/xrPBHXzklVyOJfXeZnhZwghdD8pLnP0CU
	 gALJOcWJzzXkYTVkwqGdGmxYA8t2hdUlUd3NHKhskDXRz2Cx3F3J4dPTdmAZzKPKCO
	 Yl3OTfLXwlqm0zXzeJuwbPcxGZmTpO4nZrrJUS5Ve04GWA6LiiJjaaM834ac3xWTcs
	 ZjysTuKXoK336U5ma3ryFD3h4Vrs7U9FFF/L/ZsibE75/wW32qMQo8S/YC4Kyy7B3A
	 2nwu5mydMBeAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D47B4529E7;
	Fri, 11 Dec 2026 20:17:46 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:34 +0530
Subject: [PATCH v14 01/20] dmaengine: ti: k3-udma: Fix sporadic crash on
 AM62x
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-dma-upstream-v13-v14-1-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=2302;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=WGaogrZ4Tqqhdmy0LWjcAOnAwUof+8RpD/H58vT1aTk=;
 b=jOT1qQwdXh/4RJt48eorSGAvPW1yr0Dhezz2vz+TtuAH8Lnzcl06vvEE5H8JxdwkWRfSHgFO0
 qKGFuC+k2FIDTGOr6iPvSqSn2rM3nL0JP8p7ebdLH/MESH/dwO0uXr8
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: s-adivi@ti.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vignesh Raghavendra <vigneshr@ti.com>

ring_init_data is declared on stack and left uninitialized, so any
field not explicitly assigned afterwards carries garbage. Every field
that exists on struct k3_ringacc_init_data today (tisci, tisci_dev_id,
num_rings) is set immediately below, so this is currently a no-op, but
a later patch in this series adds a base_rt field to the same struct
that is not set by this call site. Without this fix, that field would
carry stack garbage here, and k3_ringacc_dmarings_init() could use a
junk address for the ringrt base, causing a crash during ring pop:

[    1.998239] cadence-qspi fc40000.spi: couldn't determine phase-detect-selector
[    2.532106] Unable to handle kernel paging request at virtual address ffff800081a84b98
[    2.540051] Mem abort info:
[...]
[    2.629987] Workqueue: events_unbound deferred_probe_work_func
[    2.635832] pstate: 800000c5 (Nzcv daIF -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[    2.642787] pc : k3_ringacc_ring_pop+0x48/0x94
[    2.647234] lr : udma_pop_from_ring+0x7c/0xb4
[...]
[    2.726250] Call trace:
[    2.728691]  k3_ringacc_ring_pop+0x48/0x94
[    2.732786]  udma_ring_irq_handler+0x34/0x218
[    2.737141]  __handle_irq_event_percpu+0x60/0x14c
[    2.741846]  handle_irq_event+0x4c/0xa8

Fix this proactively by explicitly initializing the variable to 0,
before the base_rt field is introduced.

Fixes: 017794739702 ("dmaengine: ti: k3-udma: Initial support for K3 BCDMA")
Signed-off-by: Vignesh Raghavendra <vigneshr@ti.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index 75bd1977fb423..6f3f0467fd5e0 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -5467,7 +5467,7 @@ static int udma_probe(struct platform_device *pdev)
 	if (ud->match_data->type == DMA_TYPE_UDMA) {
 		ud->ringacc = of_k3_ringacc_get_by_phandle(dev->of_node, "ti,ringacc");
 	} else {
-		struct k3_ringacc_init_data ring_init_data;
+		struct k3_ringacc_init_data ring_init_data = { 0 };
 
 		ring_init_data.tisci = ud->tisci_rm.tisci;
 		ring_init_data.tisci_dev_id = ud->tisci_rm.tisci_dev_id;

-- 
2.56.1



